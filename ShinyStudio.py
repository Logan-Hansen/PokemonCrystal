#!/usr/bin/env python3
"""Local Shiny Studio for Logan-Hansen/PokemonCrystal. Python 3.9+.
Run from the project root or pass its folder as an argument. No dependencies.
"""
import os, sys, secrets, threading, re, hashlib, struct, zlib, base64, json, tempfile, webbrowser
from datetime import datetime
from pathlib import Path
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

TABLE='data/pokemon/menu_icon_pals.asm'
RGB=re.compile(rb'(?m)^([ \t]*RGB[ \t]+)(\d+)([ \t]*,[ \t]*)(\d+)([ \t]*,[ \t]*)(\d+)(?=[ \t]*(?:;[^\r\n]*)?\r?$)')
ICON=re.compile(rb'(?m)^[ \t]*icon_pals[ \t]+(\w+),[ \t]*(\w+)[ \t]*;[ \t]*(\w+)')
LABELS={'mr__mime':'Mr. Mime','farfetch_d':'Farfetch’d','ho_oh':'Ho-Oh','nidoran_m':'Nidoran♂','nidoran_f':'Nidoran♀'}

def check(ok,message):
    if not ok: raise ValueError(message)

def colors(raw):
    c=[[int(m[j]) for j in (2,4,6)] for m in RGB.finditer(raw)]
    check(len(c)==2 and max(map(max,c))<=31,'Expected two RGB rows in range 0–31.')
    return c

def sprite(p,icon=False):
    """Decode the first indexed battle frame or both grayscale icon frames."""
    data=p.read_bytes()
    pos=8
    pal=b''
    stream=bytearray()
    while pos<len(data):
        n,t=struct.unpack_from('>I4s',data,pos)
        block=data[pos+8:pos+8+n]
        pos+=12+n
        if t==b'IHDR': w,h,depth,mode,_,_,interlace=struct.unpack('>IIBBBBB',block)
        if t==b'PLTE': pal=block
        if t==b'IDAT': stream.extend(block)
    check(depth==8 and mode==(2 if icon else 3) and not interlace and w<=56 and h>=w,'Unexpected sprite format in '+str(p))
    raw=zlib.decompress(stream)
    step=3 if icon else 1
    size=step*w
    prev=bytearray(size)
    pixels=bytearray()
    for y in range(w*2 if icon else w):
        offset=y*(size+1)
        f=raw[offset]
        row=bytearray(raw[offset+1:offset+size+1])
        check(f<=4,'Unexpected PNG filter')
        if f:
            for i,v in enumerate(row):
                a=row[i-step] if i>=step else 0
                b=prev[i]
                c=prev[i-step] if i>=step else 0
                if f==4:
                    x,y1,z=abs(b-c),abs(a-c),abs(a+b-2*c)
                    pred=a if x<=y1 and x<=z else b if y1<=z else c
                else: pred=a if f==1 else b if f==2 else (a+b)//2
                row[i]=(v+pred)&255
        prev=row
        pixels.extend((3-v//85 for v in row[::3]) if icon else row)
    check(max(pixels)<4 and (icon or len(pal)>=12),'Expected a four-color sprite.')
    return [w,base64.b64encode(pixels).decode()],[[v>>3 for v in pal[i:i+3]] for i in (3,6)]

def write(path,data):
    with tempfile.NamedTemporaryFile(dir=path.parent,delete=False) as f:
        temp=Path(f.name)
        try:
            f.write(data)
            f.flush()
            os.fsync(f.fileno())
            f.close()
            temp.chmod(path.stat().st_mode & 0o777)
            os.replace(temp,path)
        finally:
            if temp.exists(): temp.unlink()

class Project:
    def __init__(self,root):
        self.root=Path(root).resolve()
        self.names=re.findall(r'(?m)^INCLUDE "gfx/pokemon/([a-z0-9_]+)/shiny\.pal"',self.path('data/pokemon/palettes.asm').read_text(encoding='utf8'))[:251]
        check(len(set(self.names))==251,'Expected your 251-species Pokémon Crystal project.')
        self.presets={}
        for line in self.path('gfx/stats/party_menu_ob.pal').read_text().splitlines():
            if not line.strip().startswith('RGB'):continue
            body,_,name=line.partition(';')
            nums=list(map(int,re.findall(r'\d+',body)))
            check(len(nums)==12 and max(nums)<=31,'Invalid party palette.')
            self.presets[name.strip().upper()]=[nums[i:i+3] for i in range(0,12,3)]
        check(len(self.presets)==8,'Expected eight icon presets.')
        self.rows(self.path(TABLE).read_bytes())

    def path(self,name):
        p=self.root/name
        check(self.root in p.parents and p.resolve()==p,'Unexpected file link: '+name)
        return p

    def rows(self,data):
        rows=list(ICON.finditer(data))[:251]
        check([m[3].decode().lower() for m in rows]==self.names,'Party table order differs from the species table.')
        return rows

    def state(self,i):
        check(type(i)==int and 0<=i<251,'Invalid species')
        a=self.path('gfx/pokemon/'+self.names[i]+'/shiny.pal')
        b=self.path(TABLE)
        raw,table=a.read_bytes(),b.read_bytes()
        m=self.rows(table)[i]
        return a,b,raw,table,m,hashlib.sha256(raw+b'\0'+m[0]).hexdigest()

    def load(self,i,form='a'):
        a,b,raw,table,m,token=self.state(i)
        check(re.fullmatch('[a-z]',form),'Invalid form')
        name=self.names[i]
        folder=name if name!='unown' else 'unown_'+form
        icon={'farfetch_d':'farfetchd','mr__mime':'mr_mime','ho_oh':'ho-oh','unown':'unown_icons/'+folder}.get(name,name)
        front,normal=sprite(self.path('gfx/pokemon/'+folder+'/front.png'))
        back,_=sprite(self.path('gfx/pokemon/'+folder+'/back.png'))
        party,_=sprite(self.path('gfx/icons/'+icon+'.png'),True)
        if name=='unown': normal=colors(self.path('gfx/pokemon/unown/normal.pal').read_bytes())
        check(all(m[j].decode() in self.presets for j in (1,2)),'Unknown icon preset.')
        return dict(images=[front,back,party],normal=normal+[m[1].decode()],shiny=colors(raw)+[m[2].decode()],token=token)

    def save(self,i,edit,token):
        a,b,raw,table,m,current=self.state(i)
        check(token==current,'This Pokémon changed on disk. Copy your edits and reload first.')
        check(type(edit)==list and len(edit)==3 and edit[2] in self.presets and
              all(type(row)==list and len(row)==3 and all(type(c)==int and 0<=c<=31 for c in row) for row in edit[:2]),'Invalid palette.')
        colors(raw)
        rows=iter(edit[:2])
        def update(match):
            return b''.join(match[j]+(match[j+1] if int(match[j+1])==v else ('%02d'%v).encode()) for j,v in zip((1,3,5),next(rows)))
        new=RGB.sub(update,raw)
        newtable=table[:m.start(2)]+edit[2].encode()+table[m.end(2):]
        check(colors(new)==edit[:2] and self.rows(newtable)[i][2].decode()==edit[2],'Palette validation failed.')
        changes=[x for x in [(a,raw,new),(b,table,newtable)] if x[1]!=x[2]]
        check(changes,'Nothing to save.')
        folder=Path.home()/'.shiny-studio'/'backups'/(datetime.now().strftime('%Y%m%d-%H%M%S-%f')+'-'+self.names[i])
        folder.mkdir(parents=True)
        for p,old,out in changes:(folder/p.name).write_bytes(old)
        done=[]
        try:
            for p,old,out in changes:
                check(p.read_bytes()==old,'File changed while saving.')
                write(p,out)
                done.append((p,old,out))
                check(p.read_bytes()==out,'Could not verify saved file.')
            result=self.state(i)
            check(colors(result[2])+[result[4][2].decode()]==edit,'Could not verify palette.')
        except Exception as exc:
            for p,old,out in reversed(done):
                if p.read_bytes()==out: write(p,old)
            raise ValueError(str(exc)+' Backup: '+str(folder)) from exc
        return dict(token=result[-1],backup=str(folder))

def run(root):
    project=Project(root)
    key='/'+secrets.token_hex(24)+'/'
    lock=threading.Lock()
    class Handler(BaseHTTPRequestHandler):
        def log_message(self,*args): pass
        def answer(self,data,code=200):
            page=isinstance(data,str)
            payload=(data if page else json.dumps(data)).encode()
            self.send_response(code)
            self.send_header('Content-Type',('text/html' if page else 'application/json')+'; charset=utf-8')
            self.send_header('Content-Length',str(len(payload)))
            self.send_header('Cache-Control','no-store')
            self.send_header('Referrer-Policy','no-referrer')
            self.send_header('Content-Security-Policy',"default-src 'self'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; frame-ancestors 'none'")
            self.end_headers()
            self.wfile.write(payload)
        def do_GET(self):
            if self.path==key and self.headers.get('Host')==host:self.answer(PAGE)
            else:self.send_error(404)
        def do_POST(self):
            if (self.headers.get('Host')!=host or self.headers.get('Origin')!=origin or
                not self.path.startswith(key) or self.headers.get_content_type()!='application/json'):
                return self.send_error(403)
            try:
                size=int(self.headers.get('Content-Length','0'))
                check(0<size<4096,'Invalid request')
                d=json.loads(self.rfile.read(size))
                op=self.path[len(key):]
                with lock:
                    if op=='init': result=dict(root=str(project.root),names=[LABELS.get(n,n.capitalize()) for n in project.names],icons=project.presets)
                    elif op=='load': result=project.load(d['i'],d['form'])
                    elif op=='save': result=project.save(d['i'],d['edit'],d['token'])
                    else: raise ValueError('Invalid action.')
            except Exception as exc:return self.answer(dict(error=str(exc)),400)
            self.answer(result)
    with ThreadingHTTPServer(('127.0.0.1',0),Handler) as server:
        host='127.0.0.1:'+str(server.server_port)
        origin='http://'+host
        url=origin+key
        print('Shiny Studio',project.root)
        print('Open in your browser:',url,flush=True)
        print('Keep this terminal open. Press Ctrl+C to stop.',flush=True)
        if not os.environ.get('SHINY_NO_BROWSER'):
            try:webbrowser.open(url)
            except Exception:pass
        server.serve_forever()

PAGE=r"""<!doctype html>
<html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Shiny Studio</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#f4f5fa;color:#202336;font:14px system-ui,sans-serif}
button,select,input{font:inherit;color:inherit;border:1px solid #d9dce7;border-radius:8px;background:white;padding:8px 12px}
button,select{cursor:pointer}button{font-weight:600}button:hover{background:#f1edff}button:disabled{opacity:.43;cursor:default}:focus-visible{outline:3px solid #8c7eff}
header,.row,.toolbar,.heading,.info,footer{display:flex;align-items:center;gap:10px}
header{background:#191c31;color:white;padding:14px 4vw;font-weight:700;font-size:19px}header small{font-size:12px;color:#c3c6df;overflow:hidden;white-space:nowrap;text-overflow:ellipsis;max-width:50vw;font-weight:400}
.push{flex:1}main{margin:auto;max-width:1340px;padding:22px 3vw}
.toolbar{margin-bottom:18px;flex-wrap:wrap}#species{font-weight:700;font-size:18px;min-width:220px}#search{width:156px}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:18px}
section,#controls{border-radius:16px;background:white;border:1px solid #dedfeb;overflow:hidden;box-shadow:0 3px 6px #29345305}
.heading{padding:14px 18px;font-size:17px;font-weight:700}.tag{font:600 11px monospace;letter-spacing:1px;text-transform:uppercase;color:#697087}
#shiny .heading,#shiny .tag{color:#6038c4}#shiny{border-color:#bcb0ef}
.stage{display:grid;grid-template-columns:2fr 2fr 1fr;align-items:end;margin:0 12px;border-radius:11px;padding:14px 8px;background:var(--bg,#f4f6fa);color:var(--fg,#636981)}
figure{text-align:center;margin:0;min-width:0}canvas{image-rendering:pixelated;max-width:100%;vertical-align:bottom}figcaption{margin-top:10px;font:600 11px monospace;letter-spacing:1.2px;text-transform:uppercase}
.info{padding:14px 18px;font-size:12px;color:#61677e;flex-wrap:wrap}.chip{width:21px;height:21px;border:1px solid #0002;border-radius:6px;display:inline-block}
#controls{margin-top:18px;padding:17px 20px;display:grid;grid-template-columns:1fr 1fr .94fr;gap:26px}
h3{margin:0 0 11px;font-size:14px}h3 span{font-weight:400;color:#696f85;font-size:12px}
input[type=color]{width:54px;height:42px;cursor:pointer;padding:2px;border-radius:9px}input[type=color]::-webkit-color-swatch{border:0;border-radius:5px}
input[type=number]{width:58px;padding:4px 6px;text-align:center;font:14px monospace}
input[type=range]{appearance:none;min-width:40px;flex:1;padding:0;height:9px;border:1px solid #20233620;cursor:pointer}
input[type=range]::-webkit-slider-thumb{appearance:none;width:16px;height:16px;background:white;border:2px solid #36364a;border-radius:50%;box-shadow:0 1px 3px #0003}
input[type=range]::-moz-range-thumb{background:white;border:2px solid #36364a}
.channel{font:600 12px monospace;margin-top:7px}.hex{font:13px monospace;color:#535970}#swatches{display:grid;grid-template-columns:repeat(4,1fr);gap:7px}
#swatches button{padding:5px 1px;font-size:11px}#swatches i{display:block;width:24px;height:21px;border-radius:5px;margin:0 auto 4px}
.active{border-color:#6744d5;box-shadow:0 0 0 1px #6744d5;background:#f3efff}
footer{margin-top:18px;flex-wrap:wrap}#save{background:#6440cc;color:white;border-color:#6440cc;padding:10px 20px}#save:hover{background:#502db7}
#msg{color:#48506c;font-size:13px;overflow-wrap:anywhere;margin:10px 0}#msg.err{color:#a22038;font-weight:600}
#status{font-weight:600;color:#69579a}details{color:#58617a;font-size:13px;line-height:1.55;margin-top:13px}summary{cursor:pointer}
[hidden]{display:none!important}
@media(max-width:950px){#controls{grid-template-columns:1fr 1fr}#icons{grid-column:1/-1}#swatches{grid-template-columns:repeat(8,1fr)}.grid{gap:9px}.stage{margin:0 5px}.info{padding:10px;gap:6px}}
@media(max-width:680px){.grid,#controls{grid-template-columns:1fr}#swatches{grid-template-columns:repeat(4,1fr)}}
</style>
<header><svg width="29" height="32" viewBox="0 0 29 32" aria-hidden="true"><path fill="#b1a1ff" d="M3 10 13 1l10 9v11L13 31 3 21Z"/><path fill="#8063ee" d="M13 1v30L7 19v-7Z"/><path fill="#e1daff" d="M13 1v30l6-12v-7Z"/><path fill="#ffcf66" d="m23 0 2 5 4 1-4 2-2 5-2-5-5-2 5-1Z"/></svg>Shiny Studio<div class="push"></div><small id="project"></small></header>
<main>
<div class="toolbar"><button id="prev" aria-label="Previous Pokémon">←</button><select id="species" aria-label="Pokémon"></select><button id="next" aria-label="Next Pokémon">→</button>
<input id="search" placeholder="Name or #  ↵" aria-label="Find by name or number" list="dex"><datalist id="dex"></datalist>
<select id="form" aria-label="Unown form" hidden></select><div class="push"></div>
<label><input id="animate" type="checkbox"> Icon motion</label>
<select id="bg" aria-label="Preview background"><option>Soft gray</option><option>White</option><option>Dark</option></select></div>
<div id="panels" class="grid"></div>
<div id="controls"><div id="icons"><h3>Party icon <span>· Choose a preset</span></h3><div id="swatches"></div></div></div>
<footer><button id="copy">Copy palette</button><button id="paste" disabled>Paste</button><button id="swap">Swap colors</button><button id="reset">Revert</button><div class="push"></div><span id="status"></span><button id="save">Save changes</button></footer>
<div id="msg" role="status">Loading project…</div>
<details><summary>Editing and backups</summary>
<p>Front and back share the two middle colors. Click a swatch or enter RGB values from 0 to 31. The preview snaps to Game Boy Color values. Black and white stay fixed. Party icons use the game's eight presets. Unown forms share one palette.</p>
<p>Copy a palette, switch species, then paste to try it on a relative. Revert discards unsaved edits. Ctrl+S saves only the selected Pokémon. Each save backs up changed files under <code>~/.shiny-studio/backups</code>. For an icon rollback, restore just the species row if other entries have changed since then. Rebuild your ROM to play with saved changes.</p>
<button id="reload">Reload from disk</button></details>
</main>
<script>
const $=id=>document.getElementById(id), clone=x=>JSON.parse(JSON.stringify(x))
let db,mon,edit,clip,index=0,form='a',busy=false,frame=0
const dirty=()=>mon&&JSON.stringify(mon.shiny)!==JSON.stringify(edit)
function note(s='',error=false){$('msg').textContent=s;$('msg').className=error?'err':''}
async function api(op,data={}){
 const res=await fetch(op,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(data)})
 const x=await res.json()
 if(!res.ok)throw Error(x.error)
 return x
}
const rgb=c=>c.map(v=>Math.round(v*255/31))
const hex=c=>'#'+rgb(c).map(v=>v.toString(16).padStart(2,'0')).join('')
const title=s=>s[0]+s.slice(1).toLowerCase()
for(const side of ['normal','shiny']){
 $('panels').insertAdjacentHTML('beforeend','<section id="'+side+'"><div class="heading">'+(side==='normal'?'Normal':'✦ Shiny')+'<div class="push"></div><span class="tag">'+(side==='normal'?'Locked':'Live preview')+'</span></div><div class="stage">'+['Front','Back','Party'].map((k,j)=>'<figure><canvas id="'+side+j+'" aria-label="'+side+' '+k+'"></canvas><figcaption>'+k+'</figcaption></figure>').join('')+'</div><div class="info" id="'+side+'line"></div></section>')
}
function draw(side,j){
 const [w,bytes,outside]=mon.images[j],p=side==='normal'?mon.normal:edit,icon=j===2
 const palette=(icon?db.icons[p[2]]:[[31,31,31],p[0],p[1],[0,0,0]]).map(rgb)
 const cv=$(side+j), size=icon?16:56,ctx=cv.getContext('2d')
 cv.width=cv.height=size
 cv.style.width=(size*Math.max(1,Math.min(icon?6:5,Math.floor(cv.parentElement.clientWidth/size))))+'px'
 const pix=ctx.createImageData(w,w),start=icon&&$('animate').checked?frame*w*w:0
 for(let i=0;i<w*w;i++){
  const v=bytes[i+start]
  if(!v && (icon||outside[i]))continue
  pix.data.set(palette[v],4*i);pix.data[4*i+3]=255
 }
 ctx.putImageData(pix,(size-w)/2,size-w)
}
function decode([w,raw]){
 const bytes=Uint8Array.from(atob(raw),c=>c.charCodeAt(0))
 const seen=new Uint8Array(w*w),q=[]
 function add(i){if(!bytes[i]&&!seen[i]){q.push(i);seen[i]=1}}
 for(let i=0;i<w;i++){add(i);add(w*(w-1)+i);add(i*w);add(i*w+w-1)}
 while(q.length){let i=q.pop();if(i%w)add(i-1);if(i%w<w-1)add(i+1);if(i>=w)add(i-w);if(i<w*(w-1))add(i+w)}
 return [w,bytes,seen]
}
function paint(){
 if(!mon)return
 for(const side of ['normal','shiny']){
  for(let j=0;j<3;j++)draw(side,j)
  const p=side==='normal'?mon.normal:edit
  $(side+'line').innerHTML=p.slice(0,2).map(c=>'<i class="chip" style="background:'+hex(c)+'"></i><code>'+c.join(' · ')+'</code>').join('')+'<div class="push"></div><i class="chip" style="background:'+hex(db.icons[p[2]][2])+'"></i>'+title(p[2])
 }
}
function refresh(){
 if(!mon)return
 for(let i=0;i<2;i++){
  const c=edit[i]
  $('pick'+i).value=hex(c);$('hex'+i).textContent=hex(c).toUpperCase()
  for(let j=0;j<3;j++){
   const r=$('r'+i+j),n=$('n'+i+j)
   r.value=c[j];if(document.activeElement!==n)n.value=c[j]
   const a=c.slice(),b=c.slice();a[j]=0;b[j]=31
   r.style.background='linear-gradient(90deg,'+hex(a)+','+hex(b)+')'
  }
 }
 for(const b of $('swatches').children){
  b.classList.toggle('active',b.value===edit[2]);b.setAttribute('aria-pressed',b.value===edit[2])
 }
 $('status').textContent=dirty()?'Unsaved changes':'Saved'
 $('save').disabled=$('reset').disabled=!dirty()||busy
 $('prev').disabled=index===0;$('next').disabled=index===db.names.length-1
 paint()
}
function change(fn){if(!busy&&mon){fn();note();refresh()}}
for(let i=0;i<2;i++){
 let el=document.createElement('div')
 el.innerHTML='<div class="row"><input type="color" id="pick'+i+'" aria-label="Choose color '+(i+1)+'"><div><b>Color '+(i+1)+'</b><div class="hex" id="hex'+i+'"></div></div><div class="push"></div><small class="tag">0–31</small></div>'
 $('controls').insertBefore(el,$('icons'))
 $('pick'+i).oninput=e=>change(()=>edit[i]=e.target.value.slice(1).match(/../g).map(h=>parseInt(h,16)>>3))
 for(let j=0;j<3;j++){
  const name='RGB'[j],id=''+i+j
  el.insertAdjacentHTML('beforeend','<div class="row channel">'+name+['range','number'].map(t=>'<input type="'+t+'" min="0" max="31" step="1" aria-label="Color '+(i+1)+' '+name+' '+t+'" id="'+t[0]+id+'">').join('')+'</div>')
  for(const t of ['n','r']){
   const f=$(t+id)
   f.oninput=()=>{if(f.value!=='')change(()=>{edit[i][j]=Math.round(Math.min(31,Math.max(0,Number(f.value))));f.value=edit[i][j]})}
   f.onblur=()=>{if(mon)f.value=edit[i][j]}
  }
 }
}
function lock(b){busy=b;document.querySelector('main').inert=b}
async function load(i,letter='a',keep=false){
 $('species').value=index;$('form').value=form
 if(busy||(!keep&&dirty()&&!confirm('Discard unsaved changes to '+db.names[index]+'?')))return
 lock(true)
 try{
  const data=await api('load',{i,form:letter})
  data.images=data.images.map(decode)
  if(keep&&data.token!==mon.token)throw Error('Palette changed on disk. Reload before switching forms.')
  mon=data;if(!keep)edit=clone(mon.shiny)
  index=i;form=letter;$('species').value=i;$('form').hidden=db.names[i]!=='Unown';$('form').value=form
  $('search').value='';note()
 }catch(e){note(e.message,true)}
 finally{lock(false);refresh()}
}
$('species').onchange=e=>load(+e.target.value)
$('form').onchange=e=>load(index,e.target.value,true)
$('prev').onclick=()=>load(index-1);$('next').onclick=()=>load(index+1)
$('reload').onclick=()=>load(index,form)
$('search').onkeydown=e=>{
 if(e.key!=='Enter')return
 let q=e.target.value.trim().toLowerCase().replace(/^#/,'')
 if(!q)return
 let i=/^\d+$/.test(q)?Number(q)-1:db.names.findIndex(n=>n.toLowerCase().startsWith(q))
 if(i>=0&&i<db.names.length)load(i);else note('No matching Pokémon.',true)
}
$('search').oninput=e=>{let i=db.names.indexOf(e.target.value);if(i>=0)load(i)}
$('copy').onclick=()=>{clip=clone(edit);$('paste').disabled=false;note('Copied both colors and the party preset from '+db.names[index]+'.')}
$('paste').onclick=()=>change(()=>edit=clone(clip))
$('swap').onclick=()=>change(()=>[edit[0],edit[1]]=[edit[1],edit[0]])
$('reset').onclick=()=>change(()=>edit=clone(mon.shiny))
$('save').onclick=async()=>{
 if(busy||!dirty())return
 lock(true)
 try{
  const result=await api('save',{i:index,edit,token:mon.token})
  mon.shiny=clone(edit);mon.token=result.token
  note('Saved '+db.names[index]+'. Backup: '+result.backup)
 }catch(e){note(e.message,true)}
 finally{lock(false);refresh()}
}
$('bg').onchange=e=>{
 let i=e.target.selectedIndex
 document.body.style.setProperty('--bg',['#f4f6fa','#fff','#30354e'][i])
 document.body.style.setProperty('--fg',i===2?'#dae1ff':'#636981')
}
$('animate').onchange=paint
setInterval(()=>{if(mon&&$('animate').checked){frame^=1;draw('normal',2);draw('shiny',2)}},400)
window.onresize=paint
window.onbeforeunload=e=>{if(dirty()){e.preventDefault();e.returnValue=''}}
window.onkeydown=e=>{if((e.ctrlKey||e.metaKey)&&e.key.toLowerCase()==='s'){e.preventDefault();$('save').click()}}
async function init(){
 db=await api('init');$('project').textContent=db.root
 db.names.forEach((n,i)=>{$('species').add(new Option('#'+String(i+1).padStart(3,'0')+'  '+n,i));$('dex').append(new Option(n,n))})
 for(const letter of 'abcdefghijklmnopqrstuvwxyz')$('form').add(new Option('Unown '+letter.toUpperCase(),letter))
 for(const [k,v] of Object.entries(db.icons)){
  let b=document.createElement('button');b.value=k;b.innerHTML='<i style="background:'+hex(v[2])+'"></i>'+title(k)
  b.onclick=()=>change(()=>edit[2]=k);$('swatches').append(b)
 }
 await load(0)
}
init().catch(e=>note(e.message,true))
</script></html>"""

if __name__=='__main__':
    try:
        if len(sys.argv)>1: root=Path(sys.argv[1])
        else:
            here=Path(__file__).resolve().parent
            root=next((p for p in [Path.cwd(),here,here.parent] if (p/TABLE).is_file()),None)
            if not root:root=Path(input('Path to your PokemonCrystal folder: ').strip().strip('"')).expanduser()
        run(root)
    except KeyboardInterrupt:pass
    except Exception as exc:
        print('Could not open project:',exc)
        if sys.stdin.isatty():input('Press Enter to exit.')
        sys.exit(1)

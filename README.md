# Pokémon Crystal

Crystal is the first video game I ever owned, and one I have enjoyed coming back to play for years. My goal with this rom hack is to add quality of life features, increase party diversity (especially early game), and add in events from HG/SS, the manga, and little easter eggs of my own.

I also wanted more reasons to explore after the Pokémon League, as base Crystal is notorious for falling off after you beat the Elite Four. Viridian Forest, the Seafoam Islands, and Pokémon Mansion are back, and collecting all 16 badges unlocks new battles.

This is my ROM hack of [pret’s Pokémon Crystal disassembly](https://github.com/pret/pokecrystal). I’ve linked the tutorials and code I used alongside each feature. Some links show the starting point for a change I adapted further.

[Exploration](#exploration) · [Building a team](#building-a-team) · [Battles](#battles) · [Menus and graphics](#menus-and-graphics) · [Story and postgame](#story-and-postgame) · [Development](#development) · [Roadmap](#roadmap)

## Exploration

A Pokémon that can learn a [field move](https://github.com/pret/pokecrystal/wiki/Allow-Using-a-Field-Move-if-the-Pokemon-Can-Learn-It) can use it outside battle without giving up a move slot. You can also forget HM moves you’ve already taught.

- Get around faster with [Running Shoes](https://github.com/pret/pokecrystal/wiki/Running-Shoes), [repeat Repels](https://github.com/pret/pokecrystal/wiki/Automatically-reuse-Repel), and working [bicycle brakes](https://github.com/pret/pokecrystal/wiki/Tips-and-tricks) on Cycling Road.
- Night starts at 8 PM, as in HeartGold and SoulSilver. Check the [clock on the pause menu](https://github.com/pret/pokecrystal/wiki/Replace-Menu-Account-with-a-small-clock-in-the-corner-of-the-screen) before hunting for a nighttime encounter.
- Forests can have [patches of tall grass](https://github.com/pret/pokecrystal/wiki/Allow-tall-grass-in-forests). You can also [Headbutt trees in Kanto](https://github.com/pret/pokecrystal/wiki/Make-the-field-move-Headbutt-work-with-Kanto-trees).
- [Rock Smash can uncover items](https://github.com/pret/pokecrystal/wiki/Smashing-rocks-has-a-chance-to-contain-items), including fossils you can [revive into Pokémon](https://github.com/pret/pokecrystal/wiki/Reviving-Pok%C3%A9mon-from-Fossils-(Gen-I)).
- Harvest [multiple items from fruit trees](https://github.com/pret/pokecrystal/wiki/Harvest-multiple-items-from-fruit-trees), store Berries in a [separate Pack pocket](https://github.com/pret/pokecrystal/wiki/Add-a-new-Pack-pocket), and have [Kurt make Poké Balls immediately](https://github.com/pret/pokecrystal/wiki/Kurt-Makes-Pokeballs-Instantly).
- The Goldenrod [Lottery Corner draws a new number daily](https://github.com/pret/pokecrystal/wiki/Make-the-Lottery-Corner-generate-a-lucky-number-daily-instead-of-weekly).

## Building a team

The starter Poké Balls are color-coded. A [password system](https://github.com/pret/pokecrystal/wiki/Password-system) lets you change the starter choices.

- `KANTO` - switch starters to Bulbasaur, Charmander and Squirtle

Traded pokemon can be renamed now, no more forced nicknames!

### Where to look

These are selected encounters. Time of day can affect what appears. See the full [Johto](data/wild/johto_grass.asm) and [Kanto](data/wild/kanto_grass.asm) tables for levels and encounter rates.

| Location | Pokémon to look for |
| --- | --- |
| Route 31 | Misdreavus |
| Dark Cave | Larvitar at either entrance, Misdreavus on the Violet City side |
| Route 32 | Mareep in the early stretch of grass |
| Union Cave | Cubone on 1F, Marill on B1F, Kangaskhan and Rhyhorn on B2F |
| Routes 33 and 34 | Mankey |
| Goldenrod Game Corner | Heracross for 800 coins, Chansey for 1,500 |
| National Park | Scyther by morning or day, Murkrow at night |
| Routes 35–37 | Houndour at night, Vulpix on Routes 36 and 37 |
| Burned Tower | Slugma on 1F, Magmar and Houndour in the basement, Misdreavus on both floors |
| Route 39 | Ponyta |
| Mt. Mortar | Machop, Mankey, Cubone, Marill and Rhyhorn |
| Routes 42, 43 and 45 | Mankey on 42, Mareep and Girafarig on 43, Rhyhorn on 45 |
| Route 27 | Chikorita, Cyndaquil and Totodile |
| Route 26 | Bulbasaur, Charmander and Squirtle |
| Silver Cave item rooms | Omastar, Kabutops and Aerodactyl |

Wild Pokémon [vary in level](https://github.com/pret/pokecrystal/wiki/Make-wild-Pok%C3%A9mon-encounter-levels-vary), with higher levels east of Ecruteak and in Kanto. I also changed [swarms](https://github.com/pret/pokecrystal/wiki/Improving-the-Swarm-System), added [another water encounter slot](https://github.com/pret/pokecrystal/wiki/Add-a-new-wild-Pok%C3%A9mon-slot), and adjusted [fishing odds](data/wild/fish.asm) so you hook fewer Magikarp.

### Trade evolutions

Trading still works. If you’re playing solo, check these [alternative evolution methods](data/pokemon/evos_attacks.asm). For a [held-item evolution](https://github.com/pret/pokecrystal/wiki/Evolve-while-holding-an-item), the Pokémon keeps its item when it evolves by leveling up.

| Method | Evolutions |
| --- | --- |
| Reach level 36 | Kadabra → Alakazam, Machoke → Machamp, Graveler → Golem, Haunter → Gengar |
| Level up holding a King’s Rock | Poliwhirl → Politoed, Slowpoke → Slowking |
| Level up holding a Metal Coat | Onix → Steelix, Scyther → Scizor |
| Level up holding a Dragon Scale | Seadra → Kingdra |
| Level up holding an Up-Grade | Porygon → Porygon2 |

### Where to buy items

I expanded [Poké Mart inventories](https://github.com/pret/pokecrystal/wiki/Add-a-new-Mart) to make evolution items easier to find. Highlights from the [shop lists](data/items/marts.asm) include the following.

| Shop | Stock |
| --- | --- |
| Goldenrod Department Store, 3F | Leaf Stone, Moon Stone, Sun Stone, King’s Rock, Everstone |
| Olivine City | Metal Coat |
| Blackthorn City | Dragon Scale |
| Celadon Department Store, 4F | Fire, Water, Thunder, Leaf, Moon and Sun Stones, Up-Grade, Metal Coat, King’s Rock, Everstone |
| Saffron City | DV Maxer, which raises all four DVs to 15 |
| Celadon Game Corner | Shiny Coat, which changes DVs to make a Pokemon shiny |

### Moves and training

- [TMs are reusable](https://github.com/pret/pokecrystal/wiki/Infinitely-reusable-TMs). When you receive a TM or HM, the game [shows the move’s name](https://github.com/pret/pokecrystal/wiki/Show-move-names-when-you-receive-a-TM-or-HM).
- Pokémon can [learn moves when they evolve](https://github.com/pret/pokecrystal/wiki/Evolution-moves) and revisit past moves with the [Move Reminder](https://github.com/pret/pokecrystal/wiki/Add-a-Move-Relearner) found in Blackthorn City as well as one in Ecruteak City.
- After you beat the Elite Four, the Goldenrod Move Tutor is available daily. You can pay with money and buy multiple lessons.
- Eggs hatch about twice as fast, with a minimum of five cycles. The Day-Care Man stands outside the fence.
- The Odd Egg has DVs of 15/15/15/15 or a shiny spread of 15/10/10/10. The [gender calculation](https://github.com/pret/pokecrystal/wiki/Modify-existing-gender-formula) also reduces the link between gender and stats. I further modified the formula to prevent inherited DVs from guaranteeing offspring gender when breeding with Ditto. May be worth revisiting to make it so that most perfect and/or shiny pokemon are not always male.
- Walking, haircuts and grooming raise happiness faster. The younger Haircut Brother also works Mondays and has better odds of giving a good haircut.
- Show the Goldenrod Happiness Rater a Pokémon with at least 250 happiness to receive a one-time Shiny Coat.

## Battles

Moves still use their type to determine whether they’re physical or special. **Ghost is special, Dark is physical, and Fairy is special.** Charm, Sweet Kiss and Moonlight are Fairy-type moves. There are no damaging Fairy moves yet.

| Mechanic | What changed |
| --- | --- |
| Type matchups | Bug hits Fairy for neutral damage. Ghost and Dark hit Steel for neutral damage. |
| Weather | [Sandstorm raises Rock types’ Special Defense by 50%](https://github.com/pret/pokecrystal/wiki/Make-Sandstorm-raise-the-Special-Defense-of-Rock-type-Pok%C3%A9mon-by-50%25). [Hail](https://github.com/pret/pokecrystal/wiki/Add-Hail-as-a-new-weather-condition) raises Ice types’ Defense by 50%. A [weather icon](https://github.com/pret/pokecrystal/wiki/Show-an-icon-for-the-current-weather) shows the current conditions. |
| Status | [Frostbite replaces freeze](https://github.com/pret/pokecrystal/wiki/Replace-the-Freeze-status-with-Frostbite). [Grass types are immune to powder and spore moves](https://github.com/pret/pokecrystal/wiki/Grant-Grass-type-Pok%C3%A9mon-immunity-to-Powder-Spore-based-moves), [Twineedle can’t poison Steel types](https://github.com/pret/pokecrystal/wiki/Prevent-Steel%E2%80%90types-from-being-poisoned-by-Twineedle), and Electric types can’t be paralyzed. |
| New moves | I added Hail and Nasty Plot to the [move list](https://github.com/pret/pokecrystal/wiki/Add-a-new-move) and updated learnsets. |
| Experience | The game uses [Gen VI experience and Exp. Share mechanics](https://github.com/pret/pokecrystal/wiki/Generation-6-Experience-System). Pokémon [stop gaining experience at level 100](https://github.com/pret/pokecrystal/wiki/Don't-gain-experience-at-level-100). |
| Trainers | I adjusted trainer DVs, corrected the rival’s weaker later teams, removed the [extra 25% failure chance for AI status moves](https://github.com/pret/pokecrystal/wiki/Remove-the-25%25-failure-chance-for-AI-status-moves), and removed [badge boosts](https://github.com/pret/pokecrystal/wiki/Remove-the-gym-badges-boosts). |
| Losing a battle | Trainers can [speak after you lose](https://github.com/pret/pokecrystal/wiki/Print-text-when-you-lose-a-trainer-battle). The [money you lose depends on badges and level](https://github.com/pret/pokecrystal/wiki/Lose-money-proportional-to-badges-and-level). |

Outside battle, [poison leaves a Pokémon with 1 HP](https://github.com/pret/pokecrystal/wiki/Survive-poisoning-with-1-HP).

### Experience scaling

Experience is calculated individually for each Pokémon, including those benefiting from Exp. Share. Lower-level Pokémon gain additional experience to help them catch up, while overleveled Pokémon receive diminishing returns to encourage team rotation and maintain difficulty without introducing hard level caps.

| Level relative to opponent | Before first League victory | Postgame |
|---|---:|---:|
| 15+ levels below | 200% | 200% |
| 10–14 levels below | 150% | 150% |
| 5–9 levels below | 125% | 125% |
| Within 4 levels | 100% | 100% |
| 5–7 levels above | 75% | 100% |
| 8–10 levels above | 50% | 100% |
| 11–14 levels above | 25% | 100% |
| 15+ levels above | 12.5% | 100% |

These modifiers stack with existing experience bonuses. Exp. Share retains its 50% rate for nonparticipants. After entering the Hall of Fame for the first time, all experience penalties are permanently removed while catch-up bonuses remain active.

## Menus and graphics

- The [fourth stats page](https://github.com/pret/pokecrystal/wiki/Add-a-fourth-stats-page) shows where, when and at what level you met a Pokémon. [Nayru62’s expanded stats screen](https://github.com/Nayru62/pokecrystal/commit/0d7f56453df33e35d9fa84a6ae2736bdced91a23) adds DVs, Hidden Power and happiness.
- The [move screen](https://github.com/pret/pokecrystal/wiki/Display-more-information-on-the-move-screen) shows accuracy. The Pokédex can search Pokémon you’ve seen, and [overworld events can display Pokédex entries](https://github.com/pret/pokecrystal/wiki/Splash-a-Pok%C3%A9dex-Entry-from-an-Overworld-Event-(Generation-I)).
- Bill calls when a box fills up so you can switch boxes. Nurse Joy turns you toward the exit after healing.
- Choose [instant text](https://github.com/pret/pokecrystal/wiki/Add-a-new-text-scrolling-speed), save without the [artificial delay](https://github.com/pret/pokecrystal/wiki/Remove-the-artificial-save-delay), and hear a [short low-HP warning](https://github.com/pret/pokecrystal/wiki/Short-beeping-noise-for-low-HP). I also simplified the [clock reset](https://github.com/pret/pokecrystal/wiki/Simplify-the-Clock-Reset-Procedure) and changed the [default player names](https://github.com/pret/pokecrystal/wiki/Change-the-default-Player-and-Rival-names).
- Pokémon have [individual party icons](https://github.com/pret/pokecrystal/wiki/Add-a-new-party-menu-icon) with [species-specific colors](https://github.com/pret/pokecrystal/wiki/Color-party-menu-icons-by-species). [Overworld Pokémon pictures](https://github.com/pret/pokecrystal/wiki/Color-Pok%C3%A9mon-pictures-shown-in-overworld) and [thrown Poké Balls](https://github.com/pret/pokecrystal/wiki/Use-unique-colors-for-each-thrown-Pok%C3%A9-Ball) also use color.
- The Trainer Card shows [full Gym Leader portraits](https://github.com/pret/pokecrystal/wiki/Show-the-tops-of-leaders-heads-on-the-trainer-card), [colored badges](https://github.com/pret/pokecrystal/wiki/Colored-trainer-card-badges) and a [third page for Kanto badges](https://github.com/pret/pokecrystal/wiki/Add-a-third-trainer-card-page-for-Kanto-badges).
- Team Rocket has its own [battle transition](https://github.com/pret/pokecrystal/wiki/Add-a-new-battle-transition). Lance’s overworld hair color now matches his portrait.
- Kimono Girls wear colored robes matching their Pokémon in both battle and the overworld.
  - **Development note:** Maps containing `SPRITE_KIMONO_GIRL` automatically override the following overworld sprite palettes, even when the Kimono Girls are hidden by event flags:
    - `PAL_NPC_GREEN` — Lavender (Espeon)
    - `PAL_NPC_TREE` — Charcoal (Umbreon)
    - `PAL_NPC_ROCK` — Gold (Jolteon)
  - Avoid placing Kimono Girls on maps with green NPCs, fruit trees, Strength boulders, Rock Smash rocks, or animations that use these palettes (Cut, Headbutt and rustling grass). Background tiles are unaffected.

## Story and postgame

Officer Jenny appears as a [new trainer class](https://github.com/pret/pokecrystal/wiki/Add-a-new-trainer-class) on Route 34. After the League, you can explore the restored areas in Kanto and earn all 16 badges to face stronger Elite Four teams.

<details>
<summary>Story spoilers and legendary Pokémon locations</summary>

- Giovanni appears in the Radio Tower storyline. After the Elite Four, follow the [GS Ball event](https://github.com/pret/pokecrystal/wiki/Restore-the-GS-Ball-Celebi-Event) and bring Celebi to [Tohjo Falls](maps/TohjoFalls.asm) for a battle inspired by HeartGold and SoulSilver.
- Raikou and Entei start roaming after the [Suicune battle](maps/TinTower1F.asm). Both are marked as seen so you can track them in the Pokédex.
- Look for Articuno in the Seafoam Islands, Zapdos outside the Power Plant and Moltres in Silver Cave.
- Mewtwo appears in [Pokémon Mansion](maps/PokemonMansion.asm) once you have all 16 badges.
- After battling Mewtwo, look for Mew right where everyone said it was.

</details>

## Development

### Building from source

See [INSTALL.md](INSTALL.md) for tool setup. Its clone command points to the original disassembly. To build this version, use the following commands once the tools are installed.

```sh
git clone https://github.com/Logan-Hansen/PokemonCrystal.git
cd PokemonCrystal
make
```

### Implementation notes

- **Trainers** — [Expanded trainer parties](https://github.com/pret/pokecrystal/wiki/Allow-more-trainer-parties,-with-individual-DVs,-stat-experience,-nicknames,-variable-teams,-etc) support individual DVs, stat experience, nicknames and team variations. I also corrected [battle grammar for groups like Twins](https://github.com/pret/pokecrystal/wiki/Correct-grammar-for-plural-trainers-like-Twins).
- **Maps and sprites** — I raised the [object limit](https://github.com/pret/pokecrystal/wiki/Allow-more-than-15-object_events-per-map) from 15 to 17 per map, updated the [outdoor sprite system](https://github.com/pret/pokecrystal/wiki/Improve-the-outdoor-sprite-system) and increased the [space for Pokémon animations](https://github.com/pret/pokecrystal/wiki/Increase-Pok%C3%A9mon-sprite-animation-size).
- **Engine** — I [expanded the evolution and learnset data limit](https://github.com/pret/pokecrystal/wiki/Expanding-the-limit-of-evo-attacks), [simplified the command queue](https://github.com/pret/pokecrystal/wiki/Reduce-the-command-queue-system-to-just-stone-tables) and [removed a redundant move grammar table](https://github.com/pret/pokecrystal/wiki/Remove-the-redundant-move-grammar-table).
- **Fixes** — I used pret’s lists of [bugs and glitches](https://github.com/pret/pokecrystal/blob/master/docs/bugs_and_glitches.md#rival2-has-lower-dvs-than-rival1) and [design flaws](https://github.com/pret/pokecrystal/blob/master/docs/design_flaws.md#pic-banks-are-offset-by-pics_fix) to guide fixes. The Electric-type paralysis change adapts the same [status immunity check](https://github.com/pret/pokecrystal/wiki/Prevent-Steel%E2%80%90types-from-being-poisoned-by-Twineedle) used for Twineedle.

### Testing notes

- Recheck the fourth stats page for gifts and NPC trades with missing encounter data. An earlier version could crash here.
- Check accuracy in the Move Reminder after moving the calculation into the Pokémon menu.

### Credits and resources

Thanks to [pret](https://pret.github.io/) for the disassembly, [documentation][docs], [wiki][wiki] and [tutorials][tutorials], and to [Nayru62](https://github.com/Nayru62/pokecrystal) for the expanded stats screen.

[FAQ](FAQ.md) · [Upstream symbols][symbols] · [Upstream builds][ci] ([badge][ci-badge]) · [pret Discord, #pokecrystal](https://discord.gg/d5dubZ3)

## Roadmap

These are ideas and unfinished changes. The links here are references for future work.

### Pokémon and battles

- [ ] Make room for damaging Fairy moves. Review base stats, evolution moves and egg move compatibility.
- [ ] Show secondary effect chances on the move screen. Expand the [Pokédex](https://github.com/Nayru62/pokecrystal/commit/1c4befcb98d6d30306b8ba1bd81e263824ac39d3) with learnsets, evolutions, sprites and base stats.
- [ ] Add a [Kanto tutor](https://github.com/pret/pokecrystal/wiki/Move-Tutor-and-Tutor-Moves) for Generation I transfer moves.
- [ ] Improve [trainer rematches](https://github.com/pret/pokecrystal/wiki/Improve-the-trainer-rematch-system), add Gym Leader rematches after Red.
- [X] - Legendary Pokémon that were defeated or otherwise missed can be encountered again after defeating the Elite Four.
  Active roaming Pokémon retain their progress, and previously caught legendary Pokémon will not respawn.
  NOTE: If you trade a legendary to the game it will count as caught, and you will only have one attempt on that legendary now.
- [X] Recalculate stat experience at Pokémon Centers.
- [ ] Battle tower parties don't account for changes to learnsets, or stats as they are hard coded.

### Johto and Kanto

- [ ] Add more Officer Jenny encounters, Johto swarms and Team Rocket sidequests featuring Proton, Petrel, Ariana and Archer.
- [ ] Restore the Safari Zone and Cinnabar Gym. Add a Mr. Fuji sidequest and new Celadon Game Corner prizes, including a Master Ball.
- [X] Allow cross-region Fly after reaching Mt. Silver.
- [X] Let the Name Rater rename traded Pokémon.
- [X] Distinguish TM and HM item balls by color - blue overworld sprite color.

<details>
<summary>Other ideas and technical references</summary>

- **Battle options** — [Experience from catching Pokémon](https://github.com/pret/pokecrystal/wiki/Gain-experience-from-catching-Pok%C3%A9mon), [Set mode or item restrictions](https://github.com/pret/pokecrystal/wiki/Force-Set-battle-style-or-forbid-item-usage-in-battle), [badge-based level caps](https://github.com/pret/pokecrystal/wiki/Level-cap), and [map-specific weather](https://github.com/pret/pokecrystal/wiki/Automatic-battle-weather-on-certain-maps).
- **Exploration** — [Rocket Hideout spinner tiles](https://github.com/pret/pokecrystal/wiki/Add-spinner-tiles-from-Generation-I-Rocket-Hideout), [Rock Climb](https://github.com/pret/pokecrystal/wiki/Rock-Climb), [safer ledge jumps](https://github.com/pret/pokecrystal/wiki/Disable-jumping-over-ledges-onto-obstacle-tiles-or-NPCs), and better fishing success rates.
- **Presentation** — [SoupPotato’s sprites](https://github.com/SoupPotato/pokecrystal_SpriteBase/tree/master/gfx/pokemon), [custom Pokédex colors](https://github.com/pret/pokecrystal/wiki/Customizable-Pok%C3%A9dex-Color) and [more nighttime music](https://github.com/pret/pokecrystal/wiki/Add-more-music-that-changes-at-night).
- **NPCs and items** — [Item gifts](https://github.com/pret/pokecrystal/wiki/Adding-an-NPC-that-gives-you-an-item), a [tradeback NPC](https://github.com/pret/pokecrystal/wiki/adding-a-tradeback-npc), and a way to obtain Mystery Gift decorations through a vendor or Mom’s purchases.
- **Engine** — [Larger tilesets](https://github.com/pret/pokecrystal/wiki/Expand-tilesets-from-192-to-255-tiles), caught levels above 63, shared sine-wave code and a shiny calculation independent of DVs.

I tried [battle palettes based on time and environment](https://github.com/pret/pokecrystal/wiki/Create-Battle-Palettes-for-Different-Times-of-Day-and-Environments) and left them out because of a visual glitch at the start of battle and the darker colors.

</details>

[docs]: https://pret.github.io/pokecrystal/
[wiki]: https://github.com/pret/pokecrystal/wiki
[tutorials]: https://github.com/pret/pokecrystal/wiki/Tutorials
[symbols]: https://github.com/pret/pokecrystal/tree/symbols
[ci]: https://github.com/pret/pokecrystal/actions
[ci-badge]: https://github.com/pret/pokecrystal/actions/workflows/main.yml/badge.svg

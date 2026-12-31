SECTION "Evolutions and Attacks", ROMX

; Evos+attacks data structure:
; - Evolution methods:
;    * db EVOLVE_LEVEL, level, species
;    * db EVOLVE_ITEM, used item, species
;    * db EVOLVE_TRADE, held item (or -1 for none), species
;    * db EVOLVE_HAPPINESS, TR_* constant (ANYTIME, MORNDAY, NITE), species
;    * db EVOLVE_STAT, level, ATK_*_DEF constant (LT, GT, EQ), species
; - db 0 ; no more evolutions
; - Learnset (in increasing level order):
;    * db level, move
; - db 0 ; no more level-up moves

INCLUDE "data/pokemon/evolution_moves.asm"
INCLUDE "data/pokemon/evos_attacks_pointers.asm"

EvosAttacks::

; any evolution moves should be in learnset 1 level BEFORE they evolve

BulbasaurEvosAttacks:
	db EVOLVE_LEVEL, 16, IVYSAUR
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, GROWL
	db 7, LEECH_SEED
	db 10, VINE_WHIP
	db 15, POISONPOWDER
	db 15, SLEEP_POWDER
	db 20, RAZOR_LEAF
	db 23, SLUDGE ;added
	db 25, SWEET_SCENT
	db 32, GROWTH
	db 36, SLUDGE_BOMB ;added
	db 39, SYNTHESIS
	db 46, SOLARBEAM
	
	db 0 ; no more level-up moves

IvysaurEvosAttacks:
	db EVOLVE_LEVEL, 32, VENUSAUR
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, GROWL
	db 7, LEECH_SEED
	db 10, VINE_WHIP
	db 15, POISONPOWDER
	db 15, SLEEP_POWDER
	db 22, RAZOR_LEAF
	db 27, SLUDGE ;added
	db 29, SWEET_SCENT
	db 38, GROWTH
	db 42, SLUDGE_BOMB ;added
	db 47, SYNTHESIS
	db 51, SOLARBEAM
	db 0 ; no more level-up moves

VenusaurEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, GROWL
	db 7, LEECH_SEED
	db 10, VINE_WHIP
	db 15, POISONPOWDER
	db 15, SLEEP_POWDER
	db 22, RAZOR_LEAF
	db 27, SLUDGE ;added
	db 29, SWEET_SCENT
	db 41, GROWTH
	db 44, SLUDGE_BOMB ;added
	db 53, SYNTHESIS
	db 55, SOLARBEAM
	db 58, ANCIENTPOWER ;added
	db 0 ; no more level-up moves

CharmanderEvosAttacks:
	db EVOLVE_LEVEL, 16, CHARMELEON
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, GROWL
	db 7, EMBER
	db 13, METAL_CLAW ;added
	db 14, SMOKESCREEN
	db 15, RAGE
	db 19, FLAME_WHEEL ;added
	db 24, FIRE_SPIN ;added
	db 25, SCARY_FACE
	db 31, FLAMETHROWER
	db 36, SLASH
	db 41, DRAGON_RAGE
	db 0 ; no more level-up moves

CharmeleonEvosAttacks:
	db EVOLVE_LEVEL, 36, CHARIZARD
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, GROWL
	db 7, EMBER
	db 13, METAL_CLAW ;added
	db 14, SMOKESCREEN
	db 15, RAGE
	db 20, FLAME_WHEEL ;added
	db 25, FIRE_SPIN ;added
	db 27, SCARY_FACE
	db 34, FLAMETHROWER
	db 41, SLASH
	db 47, DRAGON_RAGE
	db 0 ; no more level-up moves

CharizardEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, GROWL
	db 7, EMBER
	db 13, METAL_CLAW ;added
	db 14, SMOKESCREEN
	db 15, RAGE
	db 20, FLAME_WHEEL ;added
	db 25, FIRE_SPIN ;added
	db 27, SCARY_FACE
	db 34, FLAMETHROWER
	db 36, WING_ATTACK
	db 44, SLASH
	db 49, DRAGON_RAGE
	db 54, OUTRAGE ;added
	db 0 ; no more level-up moves

SquirtleEvosAttacks:
	db EVOLVE_LEVEL, 16, WARTORTLE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, TAIL_WHIP
	db 7, BUBBLE
	db 10, WITHDRAW
	db 13, WATER_GUN
	db 18, BITE
	db 21, BUBBLEBEAM ;added
	db 23, RAPID_SPIN
	db 28, PROTECT
	db 33, RAIN_DANCE
	db 40, SKULL_BASH
	db 47, HYDRO_PUMP
	db 0 ; no more level-up moves

WartortleEvosAttacks:
	db EVOLVE_LEVEL, 36, BLASTOISE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, TAIL_WHIP
	db 7, BUBBLE
	db 10, WITHDRAW
	db 13, WATER_GUN
	db 19, BITE
	db 22, BUBBLEBEAM ;added
	db 25, RAPID_SPIN
	db 31, PROTECT
	db 37, RAIN_DANCE
	db 41, SKULL_BASH
	db 44, HYDRO_PUMP
	db 0 ; no more level-up moves

BlastoiseEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, TAIL_WHIP
	db 7, BUBBLE
	db 10, WITHDRAW
	db 13, WATER_GUN
	db 19, BITE
	db 22, BUBBLEBEAM ;added
	db 25, RAPID_SPIN
	db 31, PROTECT
	db 42, RAIN_DANCE
	db 44, SKULL_BASH
	db 49, HYDRO_PUMP
	db 54, ICE_BEAM ;added
	db 0 ; no more level-up moves

CaterpieEvosAttacks:
	db EVOLVE_LEVEL, 7, METAPOD
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, STRING_SHOT
	db 0 ; no more level-up moves

MetapodEvosAttacks:
	db EVOLVE_LEVEL, 10, BUTTERFREE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, STRING_SHOT
	db 1, HARDEN ;evolution move
	db 0 ; no more level-up moves

ButterfreeEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, STRING_SHOT
	db 1, CONFUSION ;evolution move
	db 13, POISONPOWDER
	db 14, STUN_SPORE
	db 15, SLEEP_POWDER
	db 18, SUPERSONIC
	db 23, WHIRLWIND
	db 25, GUST
	db 28, PSYBEAM
	db 32, LEECH_LIFE ;added
	db 35, SAFEGUARD
	db 40, RAZOR_WIND ;added
	db 42, GIGA_DRAIN ;added
	db 46, PSYCHIC_M ;added
	db 0 ; no more level-up moves

WeedleEvosAttacks:
	db EVOLVE_LEVEL, 7, KAKUNA
	db 0 ; no more evolutions
	db 1, POISON_STING
	db 1, STRING_SHOT
	db 0 ; no more level-up moves

KakunaEvosAttacks:
	db EVOLVE_LEVEL, 10, BEEDRILL
	db 0 ; no more evolutions
	db 1, POISON_STING
	db 1, STRING_SHOT
	db 1, HARDEN ;evolution move
	db 0 ; no more level-up moves

BeedrillEvosAttacks:
	db 0 ; no more evolutions
	db 1, POISON_STING
	db 1, STRING_SHOT
	db 1, HARDEN 
	db 1, FURY_ATTACK ;evolution move
	db 12, RAGE
	db 15, FOCUS_ENERGY
	db 20, TWINEEDLE
	db 25, PURSUIT
	db 30, PIN_MISSILE
	db 35, SWORDS_DANCE ;added
	db 40, AGILITY
	db 0 ; no more level-up moves

PidgeyEvosAttacks:
	db EVOLVE_LEVEL, 18, PIDGEOTTO
	db 0 ; no more evolutions
	db 1, TACKLE
	db 5, SAND_ATTACK
	db 9, GUST
	db 15, QUICK_ATTACK
	db 21, WHIRLWIND
	db 29, WING_ATTACK
	db 37, AGILITY
	db 42, DOUBLE_EDGE ;added
	db 47, MIRROR_MOVE
	db 52, REFLECT ;added
	db 0 ; no more level-up moves

PidgeottoEvosAttacks:
	db EVOLVE_LEVEL, 36, PIDGEOT
	db 0 ; no more evolutions
	db 1, TACKLE
	db 5, SAND_ATTACK
	db 9, GUST
	db 15, QUICK_ATTACK
	db 23, WHIRLWIND
	db 33, WING_ATTACK
	db 43, AGILITY
	db 47, DOUBLE_EDGE ;added
	db 55, MIRROR_MOVE
	db 60, REFLECT ;added
	db 0 ; no more level-up moves

PidgeotEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 5, SAND_ATTACK
	db 9, GUST
	db 15, QUICK_ATTACK
	db 23, WHIRLWIND
	db 33, WING_ATTACK
	db 46, AGILITY
	db 55, DOUBLE_EDGE ;added
	db 61, MIRROR_MOVE
	db 63, REFLECT ;added
	db 0 ; no more level-up moves

RattataEvosAttacks:
	db EVOLVE_LEVEL, 20, RATICATE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 7, QUICK_ATTACK
	db 13, HYPER_FANG
	db 19, FOCUS_ENERGY
	db 27, PURSUIT
	db 34, SUPER_FANG
	db 36, CRUNCH ;added
	db 0 ; no more level-up moves

RaticateEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 7, QUICK_ATTACK
	db 13, HYPER_FANG
	db 19, FOCUS_ENERGY
	db 20, SCARY_FACE
	db 28, PURSUIT
	db 35, SUPER_FANG
	db 37, CRUNCH ;added
	db 0 ; no more level-up moves

SpearowEvosAttacks:
	db EVOLVE_LEVEL, 20, FEAROW
	db 0 ; no more evolutions
	db 1, PECK
	db 1, GROWL
	db 7, LEER
	db 13, FURY_ATTACK
	db 25, PURSUIT
	db 31, MIRROR_MOVE
	db 37, DRILL_PECK
	db 43, AGILITY
	db 0 ; no more level-up moves

FearowEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 1, GROWL
	db 1, LEER
	db 13, FURY_ATTACK
	db 22, WING_ATTACK ;added
	db 26, PURSUIT
	db 32, MIRROR_MOVE
	db 36, FAINT_ATTACK ;added
	db 40, DRILL_PECK
	db 44, STEEL_WING ;added
	db 47, AGILITY
	db 51, DOUBLE_EDGE ;added
	db 0 ; no more level-up moves

EkansEvosAttacks:
	db EVOLVE_LEVEL, 22, ARBOK
	db 0 ; no more evolutions
	db 1, WRAP
	db 1, LEER
	db 9, POISON_STING
	db 15, BITE
	db 18, ACID
	db 23, GLARE
	db 25, BIND ;added
	db 29, SCREECH
	db 37, SLUDGE_BOMB ;added
	db 43, HAZE
	db 45, CRUNCH ;added
	db 0 ; no more level-up moves

ArbokEvosAttacks:
	db 0 ; no more evolutions
	db 1, WRAP
	db 1, LEER
	db 9, POISON_STING
	db 15, BITE
	db 18, ACID
	db 25, GLARE
	db 29, BIND ;added
	db 33, SCREECH
	db 38, SLUDGE_BOMB ;added
	db 43, ACID
	db 47, HAZE
	db 49, CRUNCH ;added
	db 0 ; no more level-up moves

PikachuEvosAttacks:
	db EVOLVE_ITEM, THUNDERSTONE, RAICHU
	db 0 ; no more evolutions
	db 1, THUNDERSHOCK
	db 1, GROWL
	db 6, TAIL_WHIP
	db 8, THUNDER_WAVE
	db 11, QUICK_ATTACK
	db 15, DOUBLE_TEAM
	db 20, SLAM
	db 26, THUNDERBOLT
	db 33, AGILITY
	db 39, NASTY_PLOT ;added
	db 41, THUNDER
	db 50, LIGHT_SCREEN
	db 0 ; no more level-up moves

RaichuEvosAttacks:
	db 0 ; no more evolutions
	db 1, THUNDERSHOCK
	db 1, GROWL
	db 1, TAIL_WHIP
	db 1, QUICK_ATTACK
	db 1, THUNDERBOLT
	db 1, SUBMISSION
	db 8, THUNDER_WAVE
	db 11, QUICK_ATTACK
	db 15, DOUBLE_TEAM
	db 20, SLAM
	db 26, THUNDERBOLT
	db 33, BODY_SLAM ;alternative to agility
	db 39, NASTY_PLOT
	db 41, THUNDER
	db 50, LIGHT_SCREEN
	db 0 ; no more level-up moves

SandshrewEvosAttacks:
	db EVOLVE_LEVEL, 22, SANDSLASH
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 6, DEFENSE_CURL
	db 11, SAND_ATTACK
	db 15, MAGNITUDE ;added
	db 17, POISON_STING
	db 23, SLASH
	db 27, EARTHQUAKE ;added
	db 30, SWIFT
	db 37, FURY_SWIPES
	db 45, SANDSTORM
	db 0 ; no more level-up moves

SandslashEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, DEFENSE_CURL
	db 1, SAND_ATTACK
	db 6, DEFENSE_CURL
	db 11, SAND_ATTACK
	db 15, MAGNITUDE ;added
	db 17, POISON_STING
	db 24, SLASH
	db 30, EARTHQUAKE ;added
	db 33, SWIFT
	db 37, SUBMISSION ;added
	db 42, FURY_SWIPES
	db 52, SANDSTORM
	db 0 ; no more level-up moves

NidoranFEvosAttacks:
	db EVOLVE_LEVEL, 16, NIDORINA
	db 0 ; no more evolutions
	db 1, GROWL
	db 1, TACKLE
	db 8, SCRATCH
	db 12, DOUBLE_KICK
	db 14, SWEET_KISS ;added
	db 17, POISON_STING
	db 23, TAIL_WHIP
	db 25, LOVELY_KISS ;added
	db 30, BITE
	db 38, FURY_SWIPES
	db 0 ; no more level-up moves

NidorinaEvosAttacks:
	db EVOLVE_ITEM, MOON_STONE, NIDOQUEEN
	db 0 ; no more evolutions
	db 1, GROWL
	db 1, TACKLE
	db 8, SCRATCH
	db 12, DOUBLE_KICK
	db 14, SWEET_KISS ;added
	db 19, POISON_STING
	db 27, TAIL_WHIP
	db 29, LOVELY_KISS ;added
	db 30, MOONLIGHT ;added
	db 36, BITE
	db 46, FURY_SWIPES
	db 0 ; no more level-up moves

NidoqueenEvosAttacks:
	db 0 ; no more evolutions
	db 1, GROWL
	db 1, TACKLE
	db 1, SCRATCH
	db 1, DOUBLE_KICK
	db 1, TAIL_WHIP
	db 1, DIG ;added
	db 14, SWEET_KISS ;added
	db 19, POISON_STING
	db 23, BODY_SLAM
	db 29, LOVELY_KISS ;added
	db 30, MOONLIGHT ;added
	db 36, BITE
	db 42, SLUDGE_BOMB ;added
	db 46, CRUNCH ;replacing FURY_SWIPES
	db 48, FURY_SWIPES
	db 50, EARTHQUAKE ;added
	db 0 ; no more level-up moves

NidoranMEvosAttacks:
	db EVOLVE_LEVEL, 16, NIDORINO
	db 0 ; no more evolutions
	db 1, LEER
	db 1, TACKLE
	db 8, HORN_ATTACK
	db 12, DOUBLE_KICK
	db 14, SWEET_KISS ;added
	db 17, POISON_STING
	db 23, FOCUS_ENERGY
	db 25, LOVELY_KISS ;added
	db 30, FURY_ATTACK
	db 38, HORN_DRILL
	db 0 ; no more level-up moves

NidorinoEvosAttacks:
	db EVOLVE_ITEM, MOON_STONE, NIDOKING
	db 0 ; no more evolutions
	db 1, LEER
	db 1, TACKLE
	db 8, HORN_ATTACK
	db 12, DOUBLE_KICK
	db 14, SWEET_KISS ;added
	db 19, POISON_STING
	db 27, FOCUS_ENERGY
	db 29, LOVELY_KISS ;added
	db 30, MORNING_SUN ;added
	db 36, FURY_ATTACK
	db 46, HORN_DRILL
	db 0 ; no more level-up moves

NidokingEvosAttacks:
	db 0 ; no more evolutions
	db 1, LEER
	db 1, TACKLE
	db 1, HORN_ATTACK
	db 1, DOUBLE_KICK
	db 1, POISON_STING
	db 1, DIG ;added
	db 14, SWEET_KISS
	db 19, POISON_STING
	db 23, THRASH
	db 27, FOCUS_ENERGY
	db 29, LOVELY_KISS
	db 30, MORNING_SUN
	db 36, HORN_DRILL
	db 38, FURY_ATTACK
	db 42, SLUDGE_BOMB
	db 46, MEGAHORN ;added
	db 50, EARTHQUAKE ;added
	db 0 ; no more level-up moves

ClefairyEvosAttacks:
	db EVOLVE_ITEM, MOON_STONE, CLEFABLE
	db 0 ; no more evolutions
	db 1, POUND
	db 1, GROWL
	db 4, ENCORE
	db 8, SING
	db 13, DOUBLESLAP
	db 19, MINIMIZE
	db 26, DEFENSE_CURL
	db 34, METRONOME
	db 39, PSYWAVE ;added
	db 43, MOONLIGHT
	db 53, LIGHT_SCREEN
	db 0 ; no more level-up moves

ClefableEvosAttacks:
	db 0 ; no more evolutions
	db 1, POUND
	db 1, GROWL
	db 1, SWIFT ;added
	db 4, ENCORE
	db 8, SING
	db 13, DOUBLESLAP
	db 19, MINIMIZE
	db 26, DEFENSE_CURL
	db 34, METRONOME
	db 39, PSYWAVE ;added
	db 43, MOONLIGHT
	db 53, LIGHT_SCREEN
	db 0 ; no more level-up moves

VulpixEvosAttacks:
	db EVOLVE_ITEM, FIRE_STONE, NINETALES
	db 0 ; no more evolutions
	db 1, EMBER
	db 1, TAIL_WHIP
	db 7, QUICK_ATTACK
	db 13, ROAR
	db 19, CONFUSE_RAY
	db 25, SAFEGUARD
	db 31, FLAMETHROWER
	db 35, NASTY_PLOT ;added
	db 37, FIRE_SPIN
	db 0 ; no more level-up moves

NinetalesEvosAttacks:
	db 0 ; no more evolutions
	db 1, EMBER
	db 1, TAIL_WHIP
	db 1, CURSE  ;evolution move
	db 7, QUICK_ATTACK
	db 13, ROAR
	db 19, CONFUSE_RAY
	db 25, SAFEGUARD
	db 31, FLAMETHROWER
	db 35, NASTY_PLOT ;added
	db 37, FIRE_SPIN
	db 45, FIRE_BLAST ;added
	db 0 ; no more level-up moves

JigglypuffEvosAttacks:
	db EVOLVE_ITEM, MOON_STONE, WIGGLYTUFF
	db 0 ; no more evolutions
	db 1, SING
	db 4, DEFENSE_CURL
	db 9, POUND
	db 14, DISABLE
	db 19, ROLLOUT
	db 24, DOUBLESLAP
	db 29, REST
	db 34, BODY_SLAM
	db 39, DOUBLE_EDGE
	db 0 ; no more level-up moves

WigglytuffEvosAttacks:
	db 0 ; no more evolutions
	db 1, SING
	db 1, HEADBUTT ;evolution move
	db 4, DEFENSE_CURL
	db 9, POUND
	db 14, DISABLE
	db 19, ROLLOUT
	db 24, DOUBLESLAP
	db 29, REST
	db 34, BODY_SLAM
	db 39, DOUBLE_EDGE
	db 44, DREAM_EATER ;added
	db 49, PERISH_SONG ;added
	db 0 ; no more level-up moves

ZubatEvosAttacks:
	db EVOLVE_LEVEL, 22, GOLBAT
	db 0 ; no more evolutions
	db 1, ABSORB ;added
	db 6, SUPERSONIC
	db 12, BITE
	db 14, LEECH_LIFE
	db 19, CONFUSE_RAY
	db 27, WING_ATTACK
	db 32, SLUDGE ;added
	db 36, MEAN_LOOK
	db 46, HAZE
	db 0 ; no more level-up moves

GolbatEvosAttacks:
	db EVOLVE_HAPPINESS, TR_ANYTIME, CROBAT
	db 0 ; no more evolutions
	db 1, ABSORB ;added
	db 6, SUPERSONIC
	db 12, BITE
	db 14, LEECH_LIFE
	db 19, CONFUSE_RAY
	db 21, SCREECH ;evolution move
	db 30, WING_ATTACK
	db 39, SLUDGE ;added
	db 42, MEAN_LOOK
	db 55, HAZE
	db 0 ; no more level-up moves

OddishEvosAttacks:
	db EVOLVE_LEVEL, 21, GLOOM
	db 0 ; no more evolutions
	db 1, ABSORB
	db 7, SWEET_SCENT
	db 14, POISONPOWDER
	db 16, STUN_SPORE
	db 18, SLEEP_POWDER
	db 19, MEGA_DRAIN ;added
	db 23, ACID
	db 32, MOONLIGHT
	db 39, PETAL_DANCE
	db 0 ; no more level-up moves

GloomEvosAttacks:
	db EVOLVE_ITEM, LEAF_STONE, VILEPLUME
	db EVOLVE_ITEM, SUN_STONE, BELLOSSOM
	db 0 ; no more evolutions
	db 1, ABSORB
	db 1, SWEET_SCENT
	db 1, POISONPOWDER
	db 7, SWEET_SCENT
	db 14, POISONPOWDER
	db 16, STUN_SPORE
	db 18, SLEEP_POWDER
	db 19, MEGA_DRAIN ;added
	db 24, ACID
	db 35, MOONLIGHT
	db 44, PETAL_DANCE
	db 0 ; no more level-up moves

VileplumeEvosAttacks:
	db 0 ; no more evolutions
	db 1, ABSORB
	db 1, TOXIC ;evolution move
	db 7, SWEET_SCENT
	db 14, POISONPOWDER
	db 16, STUN_SPORE
	db 18, SLEEP_POWDER
	db 19, MEGA_DRAIN ;added
	db 24, ACID
	db 30, SLUDGE
	db 35, MOONLIGHT
	db 44, PETAL_DANCE
	db 55, SLUDGE_BOMB
	db 0 ; no more level-up moves

ParasEvosAttacks:
	db EVOLVE_LEVEL, 24, PARASECT
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 7, STUN_SPORE
	db 13, POISONPOWDER
	db 19, LEECH_LIFE
	db 25, SPORE
	db 31, SLASH
	db 37, GROWTH
	db 43, GIGA_DRAIN
	db 0 ; no more level-up moves

ParasectEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, STUN_SPORE
	db 1, POISONPOWDER
	db 1, FALSE_SWIPE ;evolution
	db 7, STUN_SPORE
	db 13, POISONPOWDER
	db 19, LEECH_LIFE
	db 28, SPORE
	db 37, SLASH
	db 46, GROWTH
	db 50, SWORDS_DANCE ;added
	db 55, GIGA_DRAIN
	db 0 ; no more level-up moves

VenonatEvosAttacks:
	db EVOLVE_LEVEL, 31, VENOMOTH
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, DISABLE
	db 1, FORESIGHT
	db 9, SUPERSONIC
	db 17, CONFUSION
	db 20, POISONPOWDER
	db 25, LEECH_LIFE
	db 28, STUN_SPORE
	db 33, PSYBEAM
	db 36, SLEEP_POWDER
	db 41, PSYCHIC_M
	db 0 ; no more level-up moves

VenomothEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, DISABLE
	db 1, FORESIGHT
	db 1, SUPERSONIC
	db 9, SUPERSONIC
	db 17, CONFUSION
	db 20, POISONPOWDER
	db 25, LEECH_LIFE
	db 28, STUN_SPORE
	db 31, GUST
	db 36, PSYBEAM
	db 39, GIGA_DRAIN ;added
	db 42, SLEEP_POWDER
	db 47, NASTY_PLOT ;added
	db 52, PSYCHIC_M
	db 0 ; no more level-up moves

DiglettEvosAttacks:
	db EVOLVE_LEVEL, 26, DUGTRIO
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 5, GROWL
	db 9, MAGNITUDE
	db 17, DIG
	db 25, SAND_ATTACK
	db 33, SLASH
	db 41, EARTHQUAKE
	db 49, FISSURE
	db 0 ; no more level-up moves

DugtrioEvosAttacks:
	db 0 ; no more evolutions
	db 1, TRI_ATTACK ;evolution
	db 1, SCRATCH
	db 1, GROWL
	db 1, MAGNITUDE
	db 5, GROWL
	db 9, MAGNITUDE
	db 17, DIG
	db 25, SAND_ATTACK
	db 31, ANCIENTPOWER ;added
	db 37, SLASH
	db 43, EARTHQUAKE
	db 48, ROCK_SLIDE ;added
	db 55, FISSURE
	db 0 ; no more level-up moves

MeowthEvosAttacks:
	db EVOLVE_LEVEL, 28, PERSIAN
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, GROWL
	db 11, BITE
	db 20, PAY_DAY
	db 28, FAINT_ATTACK
	db 35, SCREECH
	db 39, NASTY_PLOT ;added
	db 41, FURY_SWIPES
	db 44, SWORDS_DANCE ;added
	db 46, SLASH
	db 0 ; no more level-up moves

PersianEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, GROWL
	db 1, BITE
	db 11, BITE
	db 20, PAY_DAY
	db 29, FAINT_ATTACK
	db 38, SCREECH
	db 40, NASTY_PLOT ;added
	db 46, FURY_SWIPES
	db 50, SWORDS_DANCE ;added
	db 53, SLASH
	db 0 ; no more level-up moves

PsyduckEvosAttacks:
	db EVOLVE_LEVEL, 33, GOLDUCK
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 5, TAIL_WHIP
	db 9, WATER_GUN ;added
	db 10, DISABLE
	db 16, CONFUSION
	db 23, SCREECH
	db 27, PETAL_DANCE ;added
	db 31, PSYCH_UP
	db 40, FURY_SWIPES
	db 50, HYDRO_PUMP
	db 55, AMNESIA ;added
	db 0 ; no more level-up moves

GolduckEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, TAIL_WHIP
	db 1, DISABLE
	db 1, CONFUSION
	db 5, TAIL_WHIP
	db 9,  WATER_GUN ;added
	db 10, DISABLE
	db 16, CONFUSION
	db 23, SCREECH
	db 27, PETAL_DANCE ;added
	db 31, PSYCH_UP
	db 37, SURF ;added
	db 44, FURY_SWIPES
	db 58, HYDRO_PUMP
	db 60, AMNESIA ;added
	db 0 ; no more level-up moves

MankeyEvosAttacks:
	db EVOLVE_LEVEL, 28, PRIMEAPE
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, LEER
	db 9, LOW_KICK
	db 15, KARATE_CHOP
	db 21, FURY_SWIPES
	db 27, FOCUS_ENERGY
	db 33, SEISMIC_TOSS
	db 39, CROSS_CHOP
	db 45, SCREECH
	db 51, THRASH
	db 0 ; no more level-up moves

PrimeapeEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, LEER
	db 1, LOW_KICK
	db 1, RAGE
	db 9, LOW_KICK
	db 15, KARATE_CHOP
	db 21, FURY_SWIPES
	db 27, FOCUS_ENERGY
	db 28, RAGE
	db 32, ROCK_SLIDE ;added
	db 36, SEISMIC_TOSS
	db 42, CROSS_CHOP
	db 46, SCREECH
	db 50, THRASH
	db 55, REVERSAL ;added
	db 0 ; no more level-up moves

GrowlitheEvosAttacks:
	db EVOLVE_ITEM, FIRE_STONE, ARCANINE
	db 0 ; no more evolutions
	db 1, BITE
	db 9, EMBER
	db 14, ROAR
	db 16, DOUBLE_KICK ;added, normally later gen egg move
	db 18, LEER
	db 26, TAKE_DOWN
	db 34, FLAME_WHEEL
	db 42, AGILITY
	db 45, FLAMETHROWER
	db 0 ; no more level-up moves

ArcanineEvosAttacks:
	db 0 ; no more evolutions
	db 1, BITE
	db 1, DRAGONBREATH ;evolution move
	db 9, EMBER
	db 14, ROAR
	db 16, DOUBLE_KICK ;added, normally later gen egg move
	db 18, LEER
	db 26, TAKE_DOWN
	db 34, FLAME_WHEEL
	db 42, AGILITY
	db 45, FLAMETHROWER
	db 50, EXTREMESPEED
	db 0 ; no more level-up moves

PoliwagEvosAttacks:
	db EVOLVE_LEVEL, 25, POLIWHIRL
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 7, HYPNOSIS
	db 13, WATER_GUN
	db 19, DOUBLESLAP
	db 22, GROWTH ;added
	db 25, RAIN_DANCE
	db 27, LOVELY_KISS ;added
	db 28, SWEET_KISS ;added
	db 29, BODY_SLAM
	db 37, BELLY_DRUM
	db 43, HYDRO_PUMP
	db 0 ; no more level-up moves

PoliwhirlEvosAttacks:
	db EVOLVE_ITEM, WATER_STONE, POLIWRATH
	db EVOLVE_TRADE, KINGS_ROCK, POLITOED
	db EVOLVE_HELD, KINGS_ROCK, POLITOED
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, HYPNOSIS
	db 1, WATER_GUN
	db 7, HYPNOSIS
	db 13, WATER_GUN
	db 19, DOUBLESLAP
	db 22, GROWTH ;added
	db 27, RAIN_DANCE
	db 28, LOVELY_KISS ;added
	db 29, SWEET_KISS ;added
	db 30, BODY_SLAM
	db 38, ICE_PUNCH ;added
	db 43, BELLY_DRUM
	db 51, HYDRO_PUMP
	db 0 ; no more level-up moves

PoliwrathEvosAttacks:
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, DYNAMICPUNCH ;evolution move
	db 7, HYPNOSIS
	db 13, WATER_GUN
	db 19, DOUBLESLAP
	db 22, GROWTH
	db 27, RAIN_DANCE
	db 29, LOVELY_KISS
	db 29, SWEET_KISS
	db 30, BODY_SLAM
	db 35, SUBMISSION
	db 38, ICE_PUNCH
	db 43, BELLY_DRUM
	db 51, HYDRO_PUMP
	db 54, MIND_READER
	db 0 ; no more level-up moves

AbraEvosAttacks:
	db EVOLVE_LEVEL, 16, KADABRA
	db 0 ; no more evolutions
	db 1, TELEPORT
	db 0 ; no more level-up moves

KadabraEvosAttacks:
	db EVOLVE_TRADE, -1, ALAKAZAM
	db EVOLVE_LEVEL, 36, ALAKAZAM
	db 0 ; no more evolutions
	db 1, TELEPORT
	db 1, KINESIS
	db 1, CONFUSION
	db 16, CONFUSION
	db 18, DISABLE
	db 21, PSYBEAM
	db 26, RECOVER
	db 31, FUTURE_SIGHT
	db 38, PSYCHIC_M
	db 45, REFLECT
	db 0 ; no more level-up moves

AlakazamEvosAttacks:
	db 0 ; no more evolutions
	db 1, TELEPORT
	db 1, KINESIS
	db 1, CONFUSION
	db 16, CONFUSION
	db 18, DISABLE
	db 21, PSYBEAM
	db 26, RECOVER
	db 31, FUTURE_SIGHT
	db 38, PSYCHIC_M
	db 45, REFLECT
	db 0 ; no more level-up moves

MachopEvosAttacks:
	db EVOLVE_LEVEL, 28, MACHOKE
	db 0 ; no more evolutions
	db 1, LOW_KICK
	db 1, LEER
	db 7, FOCUS_ENERGY
	db 13, KARATE_CHOP
	db 19, SEISMIC_TOSS
	db 25, FORESIGHT
	db 31, VITAL_THROW
	db 37, CROSS_CHOP
	db 43, SCARY_FACE
	db 49, SUBMISSION
	db 0 ; no more level-up moves

MachokeEvosAttacks:
	db EVOLVE_TRADE, -1, MACHAMP
	db EVOLVE_LEVEL, 36, MACHAMP
	db 0 ; no more evolutions
	db 1, LOW_KICK
	db 1, LEER
	db 1, FOCUS_ENERGY
	db 8, FOCUS_ENERGY
	db 15, KARATE_CHOP
	db 19, SEISMIC_TOSS
	db 25, FORESIGHT
	db 34, VITAL_THROW
	db 43, CROSS_CHOP
	db 52, SCARY_FACE
	db 61, SUBMISSION
	db 0 ; no more level-up moves

MachampEvosAttacks:
	db 0 ; no more evolutions
	db 1, LOW_KICK
	db 1, LEER
	db 1, FOCUS_ENERGY
	db 8, FOCUS_ENERGY
	db 15, KARATE_CHOP
	db 19, SEISMIC_TOSS
	db 25, FORESIGHT
	db 34, VITAL_THROW
	db 43, CROSS_CHOP
	db 52, SCARY_FACE
	db 61, SUBMISSION
	db 0 ; no more level-up moves

BellsproutEvosAttacks:
	db EVOLVE_LEVEL, 21, WEEPINBELL
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 6, GROWTH
	db 11, WRAP
	db 15, SLEEP_POWDER
	db 17, POISONPOWDER
	db 19, STUN_SPORE
	db 22, RAZOR_LEAF
	db 23, ACID
	db 27, LOVELY_KISS ;added
	db 27, SWEET_KISS ;added
	db 30, SWEET_SCENT
	db 37, MEGA_DRAIN ;added
	db 45, SLAM
	db 0 ; no more level-up moves

WeepinbellEvosAttacks:
	db EVOLVE_ITEM, LEAF_STONE, VICTREEBEL
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 1, GROWTH
	db 1, WRAP
	db 6, GROWTH
	db 11, WRAP
	db 15, SLEEP_POWDER
	db 17, POISONPOWDER
	db 19, STUN_SPORE
	db 23, RAZOR_LEAF
	db 24, ACID
	db 29, LOVELY_KISS ;added
	db 29, SWEET_KISS ;added
	db 33, SWEET_SCENT
	db 42, MEGA_DRAIN ;added
	db 54, SLAM
	db 0 ; no more level-up moves

VictreebelEvosAttacks:
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 1, SLUDGE_BOMB ;evolution move
	db 6, GROWTH
	db 11, WRAP
	db 15, SLEEP_POWDER
	db 17, POISONPOWDER
	db 19, STUN_SPORE
	db 23, RAZOR_LEAF
	db 24, ACID
	db 29, LOVELY_KISS
	db 29, SWEET_KISS
	db 33, SWEET_SCENT
	db 42, MEGA_DRAIN
	db 54, NASTY_PLOT
	db 58, SLAM
	db 0 ; no more level-up moves

TentacoolEvosAttacks:
	db EVOLVE_LEVEL, 30, TENTACRUEL
	db 0 ; no more evolutions
	db 1, POISON_STING
	db 6, SUPERSONIC
	db 12, CONSTRICT
	db 19, ACID
	db 25, BUBBLEBEAM
	db 27, SLUDGE ;added
	db 30, WRAP
	db 36, BARRIER
	db 38, REFLECT ;added
	db 43, SCREECH
	db 49, HYDRO_PUMP
	db 51, SLUDGE_BOMB ;added
	db 53, SWORDS_DANCE ;added
	db 55, SUBSTITUTE ;added
	db 0 ; no more level-up moves

TentacruelEvosAttacks:
	db 0 ; no more evolutions
	db 1, POISON_STING
	db 1, SUPERSONIC
	db 1, CONSTRICT
	db 6, SUPERSONIC
	db 12, CONSTRICT
	db 19, ACID
	db 25, BUBBLEBEAM
	db 27, SLUDGE ;added
	db 30, WRAP
	db 38, BARRIER
	db 40, REFLECT ;added
	db 47, SCREECH
	db 53, HYDRO_PUMP
	db 55, SLUDGE_BOMB ;added
	db 57, SWORDS_DANCE ;added
	db 59, SUBSTITUTE ;added
	db 0 ; no more level-up moves

GeodudeEvosAttacks:
	db EVOLVE_LEVEL, 25, GRAVELER
	db 0 ; no more evolutions
	db 1, TACKLE
	db 6, DEFENSE_CURL
	db 11, ROCK_THROW
	db 16, MAGNITUDE
	db 21, SELFDESTRUCT
	db 24, RAPID_SPIN ;added
	db 26, HARDEN
	db 31, ROLLOUT
	db 36, EARTHQUAKE
	db 41, EXPLOSION
	db 0 ; no more level-up moves

GravelerEvosAttacks:
	db EVOLVE_TRADE, -1, GOLEM
	db EVOLVE_LEVEL, 36, GOLEM
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, DEFENSE_CURL
	db 1, ROCK_THROW
	db 6, DEFENSE_CURL
	db 11, ROCK_THROW
	db 16, MAGNITUDE
	db 21, SELFDESTRUCT
	db 24, RAPID_SPIN ;added
	db 27, HARDEN
	db 34, ROLLOUT
	db 41, EARTHQUAKE
	db 48, EXPLOSION
	db 0 ; no more level-up moves

GolemEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, DEFENSE_CURL
	db 1, ROCK_THROW
	db 1, MAGNITUDE
	db 6, DEFENSE_CURL
	db 11, ROCK_THROW
	db 16, MAGNITUDE
	db 21, SELFDESTRUCT
	db 24, RAPID_SPIN ;added
	db 27, HARDEN
	db 34, ROLLOUT
	db 41, EARTHQUAKE
	db 48, EXPLOSION
	db 0 ; no more level-up moves

PonytaEvosAttacks:
	db EVOLVE_LEVEL, 40, RAPIDASH
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, GROWL
	db 8, TAIL_WHIP
	db 13, EMBER
	db 19, STOMP
	db 24, LOW_KICK ;added
	db 26, FIRE_SPIN
	db 29, FLAME_WHEEL ;added
	db 34, TAKE_DOWN
	db 43, AGILITY
	db 53, FIRE_BLAST
	db 0 ; no more level-up moves

RapidashEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, GROWL
	db 1, TAIL_WHIP
	db 1, EMBER
	db 4, GROWL
	db 8, TAIL_WHIP
	db 13, EMBER
	db 19, STOMP
	db 24, LOW_KICK ;added
	db 26, FIRE_SPIN
	db 29, FLAME_WHEEL ;added
	db 34, TAKE_DOWN
	db 40, FURY_ATTACK
	db 47, AGILITY
	db 61, FIRE_BLAST
	db 0 ; no more level-up moves

SlowpokeEvosAttacks:
	db EVOLVE_TRADE, KINGS_ROCK, SLOWKING
	db EVOLVE_HELD, KINGS_ROCK, SLOWKING
	db EVOLVE_LEVEL, 37, SLOWBRO
	db 0 ; no more evolutions
	db 1, CURSE
	db 1, TACKLE
	db 6, GROWL
	db 15, WATER_GUN
	db 20, CONFUSION
	db 24, REFLECT ;added
	db 29, DISABLE
	db 34, HEADBUTT
	db 43, AMNESIA
	db 48, PSYCHIC_M
	db 0 ; no more level-up moves

SlowbroEvosAttacks:
	db 0 ; no more evolutions
	db 1, CURSE
	db 1, TACKLE
	db 1, GROWL
	db 1, WATER_GUN
	db 6, GROWL
	db 15, WATER_GUN
	db 20, CONFUSION
	db 24, REFLECT ;added
	db 29, DISABLE
	db 34, HEADBUTT
	db 37, WITHDRAW
	db 46, AMNESIA
	db 54, PSYCHIC_M
	db 0 ; no more level-up moves

MagnemiteEvosAttacks:
	db EVOLVE_LEVEL, 30, MAGNETON
	db 0 ; no more evolutions
	db 1, TACKLE
	db 6, THUNDERSHOCK
	db 11, SUPERSONIC
	db 16, SONICBOOM
	db 21, THUNDER_WAVE
	db 27, LOCK_ON
	db 29, THUNDERBOLT ;added
	db 33, SWIFT
	db 37, EXPLOSION ;added
	db 39, SCREECH
	db 43, SPIKE_CANNON ;added
	db 45, ZAP_CANNON
	db 0 ; no more level-up moves

MagnetonEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, THUNDERSHOCK
	db 1, SUPERSONIC
	db 1, SONICBOOM
	db 6, THUNDERSHOCK
	db 11, SUPERSONIC
	db 16, SONICBOOM
	db 21, THUNDER_WAVE
	db 27, LOCK_ON
	db 29, THUNDERBOLT ;added
	db 33, SWIFT
	db 35, TRI_ATTACK
	db 39, EXPLOSION ;added
	db 43, SCREECH
	db 47, SPIKE_CANNON ;added
	db 53, ZAP_CANNON
	db 0 ; no more level-up moves

FarfetchDEvosAttacks:
	db 0 ; no more evolutions
	db 1, LEER	
	db 1, PECK
	db 7, SAND_ATTACK
	db 15, CUT
	db 19, FURY_ATTACK
	db 25, SWORDS_DANCE
	db 29, FALSE_SWIPE
	db 31, AGILITY
	db 33, WING_ATTACK ;added
	db 37, SLASH
	db 42, WHIRLWIND ;added
	db 0 ; no more level-up moves

DoduoEvosAttacks:
	db EVOLVE_LEVEL, 31, DODRIO
	db 0 ; no more evolutions
	db 1, PECK
	db 1, GROWL
	db 9, PURSUIT
	db 13, FURY_ATTACK
	db 18, LOW_KICK ;added
	db 21, TRI_ATTACK
	db 25, RAGE
	db 33, DRILL_PECK
	db 37, AGILITY
	db 0 ; no more level-up moves

DodrioEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 1, GROWL
	db 1, PURSUIT
	db 1, FURY_ATTACK
	db 9, PURSUIT
	db 13, FURY_ATTACK
	db 18, LOW_KICK ;added
	db 21, TRI_ATTACK
	db 25, RAGE
	db 38, DRILL_PECK
	db 47, AGILITY
	db 0 ; no more level-up moves

SeelEvosAttacks:
	db EVOLVE_LEVEL, 34, DEWGONG
	db 0 ; no more evolutions
	db 1, HEADBUTT
	db 5, GROWL
	db 16, AURORA_BEAM
	db 21, REST
	db 32, TAKE_DOWN
	db 37, ICE_BEAM
	db 48, SAFEGUARD
	db 0 ; no more level-up moves

DewgongEvosAttacks:
	db 0 ; no more evolutions
	db 1, HEADBUTT
	db 1, GROWL
	db 1, AURORA_BEAM
	db 5, GROWL
	db 16, AURORA_BEAM
	db 21, REST
	db 32, TAKE_DOWN
	db 33, HAIL ;evolution move
	db 38, ENCORE ;added
	db 43, ICE_BEAM
	db 48, SAFEGUARD
	db 53, BLIZZARD ;added
	db 0 ; no more level-up moves

GrimerEvosAttacks:
	db EVOLVE_LEVEL, 38, MUK
	db 0 ; no more evolutions
	db 1, POISON_GAS
	db 1, POUND
	db 5, HARDEN
	db 10, DISABLE
	db 16, SLUDGE
	db 23, MINIMIZE
	db 31, SCREECH
	db 40, ACID_ARMOR
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

MukEvosAttacks:
	db 0 ; no more evolutions
	; moves are not sorted by level
	db 1, POISON_GAS
	db 1, POUND
	db 5, HARDEN
	db 10, DISABLE
	db 16, SLUDGE
	db 23, MINIMIZE
	db 31, SCREECH
	db 42, ACID_ARMOR
	db 54, SLUDGE_BOMB
	db 0 ; no more level-up moves

ShellderEvosAttacks:
	db EVOLVE_ITEM, WATER_STONE, CLOYSTER
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, WITHDRAW
	db 9, SUPERSONIC
	db 17, AURORA_BEAM
	db 25, PROTECT
	db 33, LEER
	db 41, CLAMP
	db 49, ICE_BEAM
	db 0 ; no more level-up moves

CloysterEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, WITHDRAW
	db 1, EXPLOSION ;evolution move
	db 9, SUPERSONIC
	db 17, AURORA_BEAM
	db 25, PROTECT
	db 29, CLAMP
	db 33, SPIKES
	db 39, HAIL
	db 41, SPIKE_CANNON
	db 49, ICE_BEAM
	db 0 ; no more level-up moves

GastlyEvosAttacks:
	db EVOLVE_LEVEL, 25, HAUNTER
	db 0 ; no more evolutions
	db 1, HYPNOSIS
	db 1, LICK
	db 8, SPITE
	db 13, MEAN_LOOK
	db 16, CURSE
	db 21, NIGHT_SHADE
	db 28, CONFUSE_RAY
	db 33, DREAM_EATER
	db 36, DESTINY_BOND
	db 0 ; no more level-up moves

HaunterEvosAttacks:
	db EVOLVE_TRADE, -1, GENGAR
	db EVOLVE_LEVEL, 36, GENGAR
	db 0 ; no more evolutions
	db 1, HYPNOSIS
	db 1, LICK
	db 1, SPITE
	db 8, SPITE
	db 13, MEAN_LOOK
	db 16, CURSE
	db 21, NIGHT_SHADE
	db 31, CONFUSE_RAY
	db 39, DREAM_EATER
	db 48, DESTINY_BOND
	db 0 ; no more level-up moves

GengarEvosAttacks:
	db 0 ; no more evolutions
	db 1, HYPNOSIS
	db 1, LICK
	db 1, SPITE
	db 1, SHADOW_BALL ;evolution
	db 8, SPITE
	db 13, MEAN_LOOK
	db 16, CURSE
	db 21, NIGHT_SHADE
	db 31, CONFUSE_RAY
	db 39, DREAM_EATER
	db 48, DESTINY_BOND
	db 0 ; no more level-up moves

OnixEvosAttacks:
	db EVOLVE_TRADE, METAL_COAT, STEELIX
	db EVOLVE_HELD, METAL_COAT, STEELIX
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCREECH
	db 10, BIND
	db 14, ROCK_THROW
	db 23, HARDEN
	db 25, MAGNITUDE ;added
	db 27, RAGE
	db 33, SHARPEN ;added
	db 36, SANDSTORM
	db 40, SLAM
	db 45, EARTHQUAKE ;added
	db 54, ROCK_SLIDE ;added
	db 0 ; no more level-up moves

DrowzeeEvosAttacks:
	db EVOLVE_LEVEL, 26, HYPNO
	db 0 ; no more evolutions
	db 1, POUND
	db 1, HYPNOSIS
	db 10, DISABLE
	db 18, CONFUSION
	db 25, HEADBUTT
	db 31, POISON_GAS
	db 33, AMNESIA ;added
	db 36, MEDITATE
	db 38, PSYCHIC_M
	db 40, NASTY_PLOT ;added
	db 43, PSYCH_UP
	db 45, FUTURE_SIGHT
	db 0 ; no more level-up moves

HypnoEvosAttacks:
	db 0 ; no more evolutions
	db 1, POUND
	db 1, HYPNOSIS
	db 1, DISABLE
	db 1, CONFUSION
	db 10, DISABLE
	db 18, CONFUSION
	db 25, HEADBUTT
	db 33, POISON_GAS
	db 35, AMNESIA ;added
	db 40, MEDITATE
	db 44, PSYCHIC_M
	db 47, NASTY_PLOT ;added
	db 55, PSYCH_UP
	db 60, FUTURE_SIGHT
	db 0 ; no more level-up moves

KrabbyEvosAttacks:
	db EVOLVE_LEVEL, 28, KINGLER
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 5, LEER
	db 12, VICEGRIP
	db 16, HARDEN
	db 18, METAL_CLAW ;added
	db 23, STOMP
	db 27, GUILLOTINE
	db 34, PROTECT
	db 41, CRABHAMMER
	db 0 ; no more level-up moves

KinglerEvosAttacks:
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, LEER
	db 1, VICEGRIP
	db 5, LEER
	db 12, VICEGRIP
	db 16, HARDEN
	db 18, METAL_CLAW ;added
	db 23, STOMP
	db 27, GUILLOTINE
	db 32, ROCK_SLIDE ;added
	db 38, PROTECT
	db 49, CRABHAMMER
	db 0 ; no more level-up moves

VoltorbEvosAttacks:
	db EVOLVE_LEVEL, 30, ELECTRODE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 9, SCREECH
	db 11, THUNDERSHOCK ;added
	db 17, SONICBOOM
	db 20, SPARK ;added
	db 23, SELFDESTRUCT
	db 29, ROLLOUT
	db 31, THUNDERBOLT ;added
	db 33, LIGHT_SCREEN
	db 37, SWIFT
	db 39, EXPLOSION
	db 41, MIRROR_COAT
	db 50, THUNDER ;added
	db 0 ; no more level-up moves

ElectrodeEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCREECH
	db 1, SONICBOOM
	db 1, SELFDESTRUCT
	db 9, SCREECH
	db 11, THUNDERSHOCK ;added
	db 17, SONICBOOM
	db 20, SPARK ;added
	db 23, SELFDESTRUCT
	db 29, ROLLOUT
	db 32, THUNDERBOLT ;added
	db 34, LIGHT_SCREEN
	db 40, SWIFT
	db 44, EXPLOSION
	db 48, MIRROR_COAT
	db 52, THUNDER ;added
	db 0 ; no more level-up moves

ExeggcuteEvosAttacks:
	db EVOLVE_ITEM, LEAF_STONE, EXEGGUTOR
	db 0 ; no more evolutions
	db 1, BARRAGE
	db 1, HYPNOSIS
	db 7, REFLECT
	db 13, LEECH_SEED
	db 19, CONFUSION
	db 25, STUN_SPORE
	db 31, POISONPOWDER
	db 37, SLEEP_POWDER
	db 43, SOLARBEAM
	db 0 ; no more level-up moves

ExeggutorEvosAttacks:
	db 0 ; no more evolutions
	db 1, BARRAGE
	db 1, HYPNOSIS
	db 1, EXPLOSION ;evolution move
	db 7, REFLECT
	db 13, LEECH_SEED
	db 19, CONFUSION
	db 22, STOMP
	db 25, STUN_SPORE
	db 31, EGG_BOMB
	db 33, POISONPOWDER
	db 37, SLEEP_POWDER
	db 43, SOLARBEAM
	db 0 ; no more level-up moves

CuboneEvosAttacks:
	db EVOLVE_LEVEL, 28, MAROWAK
	db 0 ; no more evolutions
	db 1, GROWL
	db 5, TAIL_WHIP
	db 7, BONE_CLUB
	db 13, HEADBUTT
	db 17, LEER
	db 21, FOCUS_ENERGY
	db 25, BONEMERANG
	db 29, RAGE
	db 33, FALSE_SWIPE
	db 37, THRASH
	db 41, BONE_RUSH
	db 0 ; no more level-up moves

MarowakEvosAttacks:
	db 0 ; no more evolutions
	db 1, GROWL
	db 1, TAIL_WHIP
	db 1, BONE_CLUB
	db 1, HEADBUTT
	db 5, TAIL_WHIP
	db 7, BONE_CLUB
	db 13, HEADBUTT
	db 17, LEER
	db 21, FOCUS_ENERGY
	db 25, BONEMERANG
	db 32, RAGE
	db 39, FALSE_SWIPE
	db 46, THRASH
	db 53, BONE_RUSH
	db 0 ; no more level-up moves

HitmonleeEvosAttacks:
	db 0 ; no more evolutions
	db 1, DOUBLE_KICK
	db 6, MEDITATE
	db 10, RAGE ;added
	db 11, ROLLING_KICK
	db 16, JUMP_KICK
	db 21, FOCUS_ENERGY
	db 26, HI_JUMP_KICK
	db 31, MIND_READER
	db 36, FORESIGHT
	db 41, ENDURE
	db 46, MEGA_KICK
	db 51, REVERSAL
	db 0 ; no more level-up moves

HitmonchanEvosAttacks:
	db 0 ; no more evolutions
	db 1, COMET_PUNCH
	db 7, AGILITY
	db 10, RAGE ;added
	db 13, PURSUIT
	db 19, MACH_PUNCH
	db 26, ICE_PUNCH
	db 28, THUNDERPUNCH
	db 30, FIRE_PUNCH
	db 38, MEGA_PUNCH
	db 44, DETECT
	db 50, COUNTER
	db 0 ; no more level-up moves

LickitungEvosAttacks:
	db 0 ; no more evolutions
	db 1, LICK
	db 7, SUPERSONIC
	db 13, DEFENSE_CURL
	db 17, DOUBLESLAP ;added
	db 19, STOMP
	db 25, WRAP
	db 29, DISABLE
	db 31, SLAM
	db 37, BODY_SLAM ;added
	db 43, SCREECH
	db 49, CURSE ;added
	db 0 ; no more level-up moves

KoffingEvosAttacks:
	db EVOLVE_LEVEL, 35, WEEZING
	db 0 ; no more evolutions
	db 1, POISON_GAS
	db 1, TACKLE
	db 9, SMOG
	db 17, SELFDESTRUCT
	db 21, SLUDGE
	db 25, SMOKESCREEN
	db 33, HAZE
	db 41, EXPLOSION
	db 45, DESTINY_BOND
	db 0 ; no more level-up moves

WeezingEvosAttacks:
	db 0 ; no more evolutions
	db 1, POISON_GAS
	db 1, TACKLE
	db 1, SMOG
	db 1, SELFDESTRUCT
	db 9, SMOG
	db 17, SELFDESTRUCT
	db 21, SLUDGE
	db 25, SMOKESCREEN
	db 33, HAZE
	db 44, EXPLOSION
	db 51, DESTINY_BOND
	db 0 ; no more level-up moves

RhyhornEvosAttacks:
	db EVOLVE_LEVEL, 42, RHYDON
	db 0 ; no more evolutions
	db 1, HORN_ATTACK
	db 1, TAIL_WHIP
	db 13, STOMP
	db 15, ROCK_THROW ;added
	db 19, FURY_ATTACK
	db 24, ANCIENTPOWER ;added
	db 31, SCARY_FACE
	db 35, MAGNITUDE ;added
	db 37, HORN_DRILL
	db 44, ROCK_SLIDE ;added
	db 49, TAKE_DOWN
	db 55, EARTHQUAKE
	db 59, FISSURE ;added
	db 0 ; no more level-up moves

RhydonEvosAttacks:
	db 0 ; no more evolutions
	db 1, HORN_ATTACK
	db 1, TAIL_WHIP
	db 1, STOMP
	db 1, FURY_ATTACK
	db 13, STOMP
	db 15, ROCK_THROW ;added
	db 19, FURY_ATTACK
	db 24, ANCIENTPOWER ;added
	db 31, SCARY_FACE
	db 35, MAGNITUDE ;added
	db 37, HORN_DRILL
	db 41, EARTHQUAKE ;evolution move
	db 46, ROCK_SLIDE ;added
	db 54, TAKE_DOWN
	db 65, FISSURE ;added
	db 0 ; no more level-up moves

ChanseyEvosAttacks:
	db EVOLVE_HAPPINESS, TR_ANYTIME, BLISSEY
	db 0 ; no more evolutions
	db 1, POUND
	db 5, GROWL
	db 9, TAIL_WHIP
	db 13, SOFTBOILED
	db 17, DOUBLESLAP
	db 23, MINIMIZE
	db 29, SING
	db 35, EGG_BOMB
	db 41, DEFENSE_CURL
	db 49, LIGHT_SCREEN
	db 57, DOUBLE_EDGE
	db 0 ; no more level-up moves

TangelaEvosAttacks:
	db 0 ; no more evolutions
	db 1, CONSTRICT
	db 4, SLEEP_POWDER
	db 10, ABSORB
	db 13, POISONPOWDER
	db 19, VINE_WHIP
	db 25, BIND
	db 27, SYNTHESIS ;added
	db 31, MEGA_DRAIN
	db 34, STUN_SPORE
	db 40, SLAM
	db 46, GROWTH
	db 52, GIGA_DRAIN ;added
	db 0 ; no more level-up moves

KangaskhanEvosAttacks:
	db 0 ; no more evolutions
	db 1, COMET_PUNCH
	db 7, LEER
	db 13, BITE
	db 19, TAIL_WHIP
	db 25, MEGA_PUNCH
	db 31, RAGE
	db 34, BODY_SLAM ; added
	db 37, ENDURE
	db 40, FAINT_ATTACK ;added
	db 43, DIZZY_PUNCH
	db 49, REVERSAL
	db 0 ; no more level-up moves

HorseaEvosAttacks:
	db EVOLVE_LEVEL, 32, SEADRA
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 8, SMOKESCREEN
	db 15, LEER
	db 22, WATER_GUN
	db 29, TWISTER
	db 36, AGILITY
	db 43, HYDRO_PUMP
	db 0 ; no more level-up moves

SeadraEvosAttacks:
	db EVOLVE_TRADE, DRAGON_SCALE, KINGDRA
	db EVOLVE_HELD, DRAGON_SCALE, KINGDRA
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, SMOKESCREEN
	db 1, LEER
	db 1, WATER_GUN
	db 8, SMOKESCREEN
	db 15, LEER
	db 22, WATER_GUN
	db 29, TWISTER
	db 40, AGILITY
	db 51, HYDRO_PUMP
	db 0 ; no more level-up moves

GoldeenEvosAttacks:
	db EVOLVE_LEVEL, 33, SEAKING
	db 0 ; no more evolutions
	db 1, PECK
	db 1, TAIL_WHIP
	db 10, SUPERSONIC
	db 15, HORN_ATTACK
	db 19, BUBBLEBEAM ;added
	db 24, FLAIL
	db 29, FURY_ATTACK
	db 32, SWORDS_DANCE ;added
	db 38, WATERFALL
	db 43, HORN_DRILL
	db 48, AGILITY
	db 0 ; no more level-up moves

SeakingEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 1, TAIL_WHIP
	db 10, SUPERSONIC
	db 15, HORN_ATTACK
	db 19, BUBBLEBEAM ;added
	db 24, FLAIL
	db 29, FURY_ATTACK
	db 32, SWORDS_DANCE ;added
	db 32, DOUBLE_EDGE ;added
	db 41, WATERFALL
	db 49, HORN_DRILL
	db 51, AGILITY
	db 0 ; no more level-up moves

StaryuEvosAttacks:
	db EVOLVE_ITEM, WATER_STONE, STARMIE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, HARDEN
	db 7, WATER_GUN
	db 13, RAPID_SPIN
	db 19, RECOVER
	db 25, SWIFT
	db 31, BUBBLEBEAM
	db 35, TWISTER ;added
	db 37, MINIMIZE
	db 43, LIGHT_SCREEN
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

StarmieEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, HARDEN
	db 1, ICY_WIND ;evolution move
	db 7, WATER_GUN
	db 13, RAPID_SPIN
	db 19, RECOVER
	db 25, SWIFT
	db 31, BUBBLEBEAM
	db 35, TWISTER
	db 37, CONFUSE_RAY
	db 40, MINIMIZE
	db 43, LIGHT_SCREEN
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

MrMimeEvosAttacks:
	db 0 ; no more evolutions
	db 1, BARRIER
	db 6, CONFUSION
	db 11, SUBSTITUTE
	db 16, MEDITATE
	db 21, DOUBLESLAP
	db 26, LIGHT_SCREEN
	db 26, REFLECT
	db 31, ENCORE
	db 36, PSYBEAM
	db 41, BATON_PASS
	db 46, SAFEGUARD
	db 0 ; no more level-up moves

ScytherEvosAttacks:
	db EVOLVE_TRADE, METAL_COAT, SCIZOR
	db EVOLVE_HELD, METAL_COAT, SCIZOR
	db 0 ; no more evolutions
	db 1, QUICK_ATTACK
	db 1, LEER
	db 6, FOCUS_ENERGY
	db 12, PURSUIT
	db 16, CUT ;added
	db 18, FALSE_SWIPE
	db 24, AGILITY
	db 30, WING_ATTACK
	db 36, SLASH
	db 40, TWINEEDLE ;added
	db 42, SWORDS_DANCE
	db 48, DOUBLE_TEAM
	db 0 ; no more level-up moves

JynxEvosAttacks:
	db 0 ; no more evolutions
	db 1, POUND
	db 1, LICK
	db 1, LOVELY_KISS
	db 1, POWDER_SNOW
	db 9, LOVELY_KISS
	db 13, POWDER_SNOW
	db 17, HAIL ;added
	db 19, CONFUSION
	db 21, DOUBLESLAP
	db 25, ICE_PUNCH
	db 32, LOVELY_KISS
	db 35, MEAN_LOOK
	db 41, BODY_SLAM
	db 45, PSYCHIC_M
	db 51, PERISH_SONG
	db 57, BLIZZARD
	db 0 ; no more level-up moves

ElectabuzzEvosAttacks:
	db 0 ; no more evolutions
	db 1, QUICK_ATTACK
	db 1, LEER
	db 1, THUNDERPUNCH
	db 9, THUNDERPUNCH
	db 17, LIGHT_SCREEN
	db 25, SWIFT
	db 34, THRASH ;added
	db 36, SCREECH
	db 42, THUNDERBOLT
	db 47, CROSS_CHOP ;added
	db 54, THUNDER
	db 0 ; no more level-up moves

MagmarEvosAttacks:
	db 0 ; no more evolutions
	db 1, EMBER
	db 1, LEER
	db 1, SMOG
	db 1, FIRE_PUNCH
	db 7, LEER
	db 13, SMOG
	db 19, FIRE_PUNCH
	db 25, SMOKESCREEN
	db 33, SUNNY_DAY
	db 34, THRASH ;added
	db 39, CONFUSE_RAY
	db 42, FLAMETHROWER
	db 47, CROSS_CHOP ;added
	db 54, FIRE_BLAST
	db 0 ; no more level-up moves

PinsirEvosAttacks:
	db 0 ; no more evolutions
	db 1, VICEGRIP
	db 7, FOCUS_ENERGY
	db 13, BIND
	db 16, CUT ;added
	db 19, SEISMIC_TOSS
	db 22, HARDEN
	db 25, SLASH ;added
	db 27, ROCK_THROW ;added
	db 31, GUILLOTINE
	db 35, DOUBLE_EDGE ;added
	db 37, SUBMISSION
	db 43, SWORDS_DANCE
	db 0 ; no more level-up moves

TaurosEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, TAIL_WHIP
	db 6, STOMP ;added
	db 8, RAGE
	db 13, HORN_ATTACK
	db 19, SCARY_FACE
	db 26, PURSUIT
	db 31, QUICK_ATTACK ;added
	db 34, REST
	db 43, THRASH
	db 53, TAKE_DOWN
	db 63, HORN_DRILL ;added
	db 0 ; no more level-up moves

MagikarpEvosAttacks:
	db EVOLVE_LEVEL, 20, GYARADOS
	db 0 ; no more evolutions
	db 1, SPLASH
	db 1, BUBBLE ;added
	db 15, TACKLE
	db 30, FLAIL
	db 40, HYDRO_PUMP ;added
	db 0 ; no more level-up moves

GyaradosEvosAttacks:
	db 0 ; no more evolutions
	db 1, THRASH
	db 1, BUBBLE ;added
	db 19, GUST ;added
	db 21, BITE
	db 23, LEER
	db 25, DRAGON_RAGE
	db 30, THRASH ;added
	db 33, FLAIL
	db 35, TWISTER
	db 40, HYDRO_PUMP
	db 45, RAIN_DANCE
	db 50, HYPER_BEAM
	db 0 ; no more level-up moves

LaprasEvosAttacks:
	db 0 ; no more evolutions
	db 1, WATER_GUN
	db 1, GROWL
	db 1, SING
	db 8, MIST
	db 15, BODY_SLAM
	db 20, ICY_WIND ;added
	db 22, CONFUSE_RAY
	db 29, PERISH_SONG
	db 36, ICE_BEAM
	db 42, HAIL ;added
	db 43, RAIN_DANCE
	db 50, SAFEGUARD
	db 57, HYDRO_PUMP
	db 60, BLIZZARD ;added
	db 0 ; no more level-up moves

DittoEvosAttacks:
	db 0 ; no more evolutions
	db 1, TRANSFORM
	db 0 ; no more level-up moves

EeveeEvosAttacks:
	db EVOLVE_ITEM, THUNDERSTONE, JOLTEON
	db EVOLVE_ITEM, WATER_STONE, VAPOREON
	db EVOLVE_ITEM, FIRE_STONE, FLAREON
	db EVOLVE_HAPPINESS, TR_MORNDAY, ESPEON
	db EVOLVE_HAPPINESS, TR_NITE, UMBREON
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 8, SAND_ATTACK
	db 10, HEADBUTT
	db 16, GROWL
	db 18, GROWTH ;added
	db 20, BATON_PASS ; was 36
	db 23, QUICK_ATTACK
	db 25, BITE	; was 30
	db 32, TAKE_DOWN ; was 42
	db 0 ; no more level-up moves

VaporeonEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 1, WATER_GUN ;evolution move
	db 8, SAND_ATTACK
	db 10, HEADBUTT
	db 16, GROWL
	db 18, GROWTH
	db 20, BATON_PASS
	db 23, QUICK_ATTACK
	db 27, BUBBLEBEAM
	db 30, BITE
	db 32, TAKE_DOWN
	db 36, AURORA_BEAM
	db 42, HAZE
	db 44, MIST
	db 47, ACID_ARMOR
	db 52, HYDRO_PUMP
	db 0 ; no more level-up moves

JolteonEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 1, THUNDERSHOCK ;evolution move
	db 8, SAND_ATTACK
	db 10, HEADBUTT
	db 16, GROWL
	db 18, GROWTH
	db 20, BATON_PASS
	db 23, QUICK_ATTACK
	db 25, BITE
	db 27, SPARK
	db 30, DOUBLE_KICK
	db 32, TAKE_DOWN
	db 36, PIN_MISSILE
	db 42, THUNDER_WAVE
	db 47, AGILITY
	db 52, THUNDER
	db 0 ; no more level-up moves

FlareonEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 1, EMBER ;evolution move
	db 8, SAND_ATTACK
	db 10, HEADBUTT
	db 16, GROWL
	db 18, GROWTH
	db 20, BATON_PASS
	db 23, QUICK_ATTACK
	db 27, FLAME_WHEEL
	db 30, BITE
	db 32, TAKE_DOWN
	db 36, FIRE_SPIN
	db 42, SMOG
	db 47, SUNNY_DAY ;replacing LEER
	db 52, FLAMETHROWER
	db 0 ; no more level-up moves

PorygonEvosAttacks:
	db EVOLVE_TRADE, UP_GRADE, PORYGON2
	db EVOLVE_HELD, UP_GRADE, PORYGON2
	db 0 ; no more evolutions
	db 1, CONVERSION2
	db 1, TACKLE
	db 1, CONVERSION
	db 9, AGILITY
	db 12, PSYBEAM
	db 20, RECOVER
	db 24, SHARPEN
	db 27, BARRIER
	db 32, LOCK_ON
	db 36, TRI_ATTACK
	db 44, ZAP_CANNON
	db 0 ; no more level-up moves

OmanyteEvosAttacks:
	db EVOLVE_LEVEL, 40, OMASTAR
	db 0 ; no more evolutions
	db 1, CONSTRICT
	db 1, WITHDRAW
	db 13, BITE
	db 19, WATER_GUN
	db 26, ROCK_THROW ;added
	db 31, LEER
	db 37, PROTECT
	db 49, ANCIENTPOWER
	db 55, HYDRO_PUMP
	db 0 ; no more level-up moves

OmastarEvosAttacks:
	db 0 ; no more evolutions
	db 1, CONSTRICT
	db 1, WITHDRAW
	db 1, BITE
	db 13, BITE
	db 19, WATER_GUN
	db 26, ROCK_THROW ;added
	db 31, LEER
	db 37, PROTECT
	db 40, SPIKE_CANNON
	db 54, ANCIENTPOWER
	db 65, HYDRO_PUMP
	db 0 ; no more level-up moves

KabutoEvosAttacks:
	db EVOLVE_LEVEL, 40, KABUTOPS
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, HARDEN
	db 10, ABSORB
	db 19, LEER
	db 26, ROCK_THROW ;added
	db 28, SAND_ATTACK
	db 37, ENDURE
	db 46, MEGA_DRAIN
	db 55, ANCIENTPOWER
	db 0 ; no more level-up moves

KabutopsEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, HARDEN
	db 1, ABSORB
	db 10, ABSORB
	db 19, LEER
	db 26, ROCK_THROW ;added
	db 28, SAND_ATTACK
	db 37, ENDURE
	db 39, SLASH ;evolution move
	db 51, MEGA_DRAIN
	db 65, ANCIENTPOWER
	db 0 ; no more level-up moves

AerodactylEvosAttacks:
	db 0 ; no more evolutions
	db 1, WING_ATTACK
	db 8, AGILITY
	db 15, BITE
	db 22, SUPERSONIC
	db 26, ROCK_THROW ;added
	db 29, ANCIENTPOWER
	db 36, SCARY_FACE
	db 43, TAKE_DOWN
	db 50, HYPER_BEAM
	db 0 ; no more level-up moves

SnorlaxEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 8, AMNESIA
	db 15, DEFENSE_CURL
	db 22, BELLY_DRUM
	db 29, HEADBUTT
	db 36, SNORE
	db 36, REST
	db 43, BODY_SLAM
	db 50, ROLLOUT
	db 57, HYPER_BEAM
	db 63, SUBMISSION ;added
	db 0 ; no more level-up moves

ArticunoEvosAttacks:
	db 0 ; no more evolutions
	db 1, GUST
	db 1, POWDER_SNOW
	db 13, AGILITY
	db 25, MIST
	db 37, MIND_READER
	db 49, ICE_BEAM
	db 61, REFLECT
	db 68, HAIL ;added
	db 73, BLIZZARD
	db 79, RAZOR_WIND ;added
	db 84, WHIRLWIND ;added
	db 0 ; no more level-up moves

ZapdosEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 1, THUNDERSHOCK
	db 13, AGILITY
	db 25, THUNDER_WAVE
	db 37, DETECT
	db 42, DRILL_PECK
	db 49, THUNDERBOLT ;added
	db 61, LIGHT_SCREEN
	db 68, RAIN_DANCE ;added
	db 73, THUNDER
	db 79, RAZOR_WIND ;added
	db 84, WHIRLWIND ;added
	db 0 ; no more level-up moves

MoltresEvosAttacks:
	db 0 ; no more evolutions
	db 1, WING_ATTACK
	db 1, EMBER
	db 13, AGILITY
	db 25, FIRE_SPIN
	db 37, ENDURE
	db 49, FLAMETHROWER
	db 61, SAFEGUARD
	db 68, SUNNY_DAY ;added
	db 73, SKY_ATTACK
	db 79, RAZOR_WIND ;added
	db 84, WHIRLWIND ;added
	db 0 ; no more level-up moves

DratiniEvosAttacks:
	db EVOLVE_LEVEL, 30, DRAGONAIR
	db 0 ; no more evolutions
	db 1, WRAP
	db 1, LEER
	db 8, THUNDER_WAVE
	db 15, TWISTER
	db 22, DRAGON_RAGE
	db 29, SLAM
	db 36, AGILITY
	db 43, SAFEGUARD
	db 47, EXTREMESPEED ;added
	db 50, OUTRAGE
	db 57, HYPER_BEAM
	db 0 ; no more level-up moves

DragonairEvosAttacks:
	db EVOLVE_LEVEL, 55, DRAGONITE
	db 0 ; no more evolutions
	db 1, WRAP
	db 1, LEER
	db 1, THUNDER_WAVE
	db 1, TWISTER
	db 8, THUNDER_WAVE
	db 15, TWISTER
	db 22, DRAGON_RAGE
	db 29, SLAM
	db 38, AGILITY
	db 47, SAFEGUARD
	db 50, EXTREMESPEED ;added
	db 56, OUTRAGE
	db 65, HYPER_BEAM
	db 0 ; no more level-up moves

DragoniteEvosAttacks:
	db 0 ; no more evolutions
	db 1, WRAP
	db 1, LEER
	db 1, THUNDER_WAVE
	db 1, TWISTER
	db 8, THUNDER_WAVE
	db 15, TWISTER
	db 22, DRAGON_RAGE
	db 29, SLAM
	db 38, AGILITY
	db 47, SAFEGUARD
	db 50, EXTREMESPEED ;added
	db 54, WING_ATTACK ;evolution move
	db 61, OUTRAGE
	db 75, HYPER_BEAM
	db 0 ; no more level-up moves

MewtwoEvosAttacks:
	db 0 ; no more evolutions
	db 1, CONFUSION
	db 1, DISABLE
	db 11, MIST
	db 22, SWIFT
	db 33, PSYCH_UP
	db 44, FUTURE_SIGHT
	db 55, BARRIER
	db 66, PSYCHIC_M
	db 77, AMNESIA
	db 80, SELFDESTRUCT ;added
	db 88, RECOVER
	db 90, SUBMISSION ;added
	db 99, SAFEGUARD
	db 0 ; no more level-up moves

MewEvosAttacks:
	db 0 ; no more evolutions
	db 1, POUND
	db 10, TRANSFORM
	db 20, MEGA_PUNCH
	db 30, METRONOME
	db 35, THUNDER_WAVE ;added
	db 40, PSYCHIC_M
	db 50, ANCIENTPOWER
	db 60, SWORDS_DANCE ;added
	db 60, NASTY_PLOT ;added
	db 65, EXPLOSION ;added
	db 70, SOFTBOILED ;added
	db 75, SUBMISSION ;added
	db 0 ; no more level-up moves

ChikoritaEvosAttacks:
	db EVOLVE_LEVEL, 16, BAYLEEF
	db 0 ; no more evolutions
	db 1,  TACKLE
	db 1,  GROWL
	db 6,  REFLECT   ;earlier instead of 12
	db 8,  RAZOR_LEAF
	db 10, LEECH_SEED ;added
	db 13, SLEEP_POWDER ;added
	db 15, POISONPOWDER
	db 21, MEGA_DRAIN ;added
	db 22, SYNTHESIS
	db 25, SAFEGUARD ;earlier
	db 27, BODY_SLAM
	db 35, LIGHT_SCREEN
	db 41, SOLARBEAM
	db 43, SUNNY_DAY ;added
	db 0 ; no more level-up moves

BayleefEvosAttacks:
	db EVOLVE_LEVEL, 32, MEGANIUM
	db 0 ; no more evolutions
	db 1,  TACKLE
	db 1,  GROWL
	db 1,  ANCIENTPOWER ;evolution move
	db 6,  REFLECT   ;earlier instead of 12
	db 8,  RAZOR_LEAF
	db 10, LEECH_SEED ;added
	db 13, SLEEP_POWDER ;added
	db 15, POISONPOWDER
	db 21, MEGA_DRAIN ;added
	db 23, SYNTHESIS
	db 27, SAFEGUARD ;earlier
	db 29, BODY_SLAM
	db 36, LIGHT_SCREEN
	db 43, SOLARBEAM
	db 45, SUNNY_DAY ;added
	db 0 ; no more level-up moves

MeganiumEvosAttacks:
	db 0 ; no more evolutions
	db 1,  TACKLE
	db 1,  GROWL
	db 1,  ANCIENTPOWER ;evolution move
	db 6,  REFLECT   ;earlier instead of 12
	db 8,  RAZOR_LEAF
	db 10, LEECH_SEED ;added
	db 13, SLEEP_POWDER ;added
	db 15, POISONPOWDER
	db 21, MEGA_DRAIN ;added
	db 23, SYNTHESIS
	db 27, SAFEGUARD ;earlier
	db 29, BODY_SLAM
	db 31, GIGA_DRAIN ;evolution move
	db 38, LIGHT_SCREEN
	db 45, SOLARBEAM
	db 46, SUNNY_DAY ;added
	db 50, HEAL_BELL ;added
	db 0 ; no more level-up moves

CyndaquilEvosAttacks:
	db EVOLVE_LEVEL, 14, QUILAVA
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, LEER
	db 6, SMOKESCREEN
	db 12, EMBER
	db 19, QUICK_ATTACK
	db 27, FLAME_WHEEL
	db 36, SWIFT
	db 38, FLAMETHROWER
	db 42, ROLLOUT ;added
	db 47, FIRE_BLAST ;added
	db 0 ; no more level-up moves

QuilavaEvosAttacks:
	db EVOLVE_LEVEL, 36, TYPHLOSION
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, LEER
	db 6, SMOKESCREEN
	db 12, EMBER
	db 21, QUICK_ATTACK
	db 31, FLAME_WHEEL
	db 37, SWIFT
	db 39, FLAMETHROWER
	db 44, ROLLOUT ;added
	db 50, FIRE_BLAST ;added
	db 0 ; no more level-up moves

TyphlosionEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, LEER
	db 1, SUNNY_DAY ;evolution move
	db 6, SMOKESCREEN
	db 12, EMBER
	db 21, QUICK_ATTACK
	db 31, FLAME_WHEEL
	db 37, SWIFT
	db 39, FLAMETHROWER
	db 45, ROLLOUT ;added
	db 50, FIRE_BLAST ;added
	db 0 ; no more level-up moves

TotodileEvosAttacks:
	db EVOLVE_LEVEL, 18, CROCONAW
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, LEER
	db 7, RAGE
	db 9, WATER_GUN
	db 17, BITE
	db 25, SLASH
	db 27, SCARY_FACE
	db 37, SCREECH
	db 45, HYDRO_PUMP
	db 50, CRUNCH ;added
	db 0 ; no more level-up moves

CroconawEvosAttacks:
	db EVOLVE_LEVEL, 30, FERALIGATR
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, LEER
	db 1, RAGE
	db 7, RAGE
	db 9, WATER_GUN
	db 17, BITE
	db 26, SLASH
	db 28, SCARY_FACE
	db 37, SCREECH
	db 45, HYDRO_PUMP
	db 50, CRUNCH ;added
	db 0 ; no more level-up moves

FeraligatrEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, LEER
	db 1, RAGE
	db 1, WATER_GUN
	db 1, THRASH ;evolution move
	db 7, RAGE
	db 9, WATER_GUN
	db 17, BITE
	db 26, SLASH
	db 28, SCARY_FACE
	db 37, SCREECH
	db 39, ROCK_SLIDE ;added
	db 45, HYDRO_PUMP
	db 50, CRUNCH ;added
	db 0 ; no more level-up moves

SentretEvosAttacks:
	db EVOLVE_LEVEL, 15, FURRET
	db 0 ; no more evolutions
	db 1, TACKLE
	db 5, DEFENSE_CURL
	db 11, QUICK_ATTACK
	db 17, FURY_SWIPES
	db 22, DIZZY_PUNCH ;added
	db 25, SLAM
	db 31, BATON_PASS ;added
	db 33, REST
	db 37, EXTREMESPEED ;added
	db 41, AMNESIA
	db 0 ; no more level-up moves

FurretEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, TACKLE
	db 1, DEFENSE_CURL
	db 1, QUICK_ATTACK
	db 5, DEFENSE_CURL
	db 11, QUICK_ATTACK
	db 18, FURY_SWIPES
	db 25, DIZZY_PUNCH ;added
	db 28, SLAM
	db 33, BATON_PASS ;added
	db 38, REST
	db 43, EXTREMESPEED ;added
	db 48, AMNESIA
	db 0 ; no more level-up moves

HoothootEvosAttacks:
	db EVOLVE_LEVEL, 20, NOCTOWL
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, GROWL
	db 6, FORESIGHT
	db 11, PECK
	db 16, HYPNOSIS
	db 18, CONFUSION ;was 34
	db 22, REFLECT
	db 26, WING_ATTACK ;added
	db 28, TAKE_DOWN
	db 34, PSYBEAM ;added
	db 42, DREAM_EATER
	db 47, PSYCHIC_M ;added
	db 0 ; no more level-up moves

NoctowlEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, GROWL
	db 1, FORESIGHT
	db 1, PECK
	db 6, FORESIGHT
	db 11, PECK
	db 16, HYPNOSIS
	db 18, CONFUSION ; was 41
	db 25, REFLECT
	db 31, WING_ATTACK ;added
	db 33, PSYBEAM ;added
	db 36, TAKE_DOWN
	db 41, DREAM_EATER
	db 47, PSYCHIC_M ;added
	db 0 ; no more level-up moves

LedybaEvosAttacks:
	db EVOLVE_LEVEL, 18, LEDIAN
	db 0 ; no more evolutions
	db 1, TACKLE
	db 6, LEECH_LIFE ;added
	db 8, SUPERSONIC
	db 15, COMET_PUNCH
	db 20, LIGHT_SCREEN
	db 20, REFLECT
	db 22, BARRIER ;added
	db 23, SAFEGUARD
	db 24, BATON_PASS
	db 27, WING_ATTACK ;added
	db 31, AGILITY
	db 34, ENCORE ;added
	db 36, SWIFT
	db 40, DOUBLE_EDGE
	db 0 ; no more level-up moves

LedianEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 6, LEECH_LIFE ;added
	db 8, SUPERSONIC
	db 15, COMET_PUNCH
	db 20, LIGHT_SCREEN
	db 20, REFLECT
	db 22, BARRIER ;added
	db 24, SAFEGUARD
	db 26, BATON_PASS
	db 27, WING_ATTACK ;added
	db 31, AGILITY
	db 36, ENCORE ;added
	db 42, SWIFT
	db 50, DOUBLE_EDGE
	db 0 ; no more level-up moves

SpinarakEvosAttacks:
	db EVOLVE_LEVEL, 18, ARIADOS	;was 22
	db 0 ; no more evolutions
	db 1,  POISON_STING
	db 1,  STRING_SHOT
	db 6,  SCARY_FACE
	db 9,  LEECH_LIFE
	db 11, CONSTRICT
	db 17, NIGHT_SHADE
	db 21, GROWTH ;added
	db 27, SPIDER_WEB
	db 30, FURY_SWIPES
	db 37, PSYCHIC_M
	db 45, AGILITY
	db 0 ; no more level-up moves

AriadosEvosAttacks:
	db 0 ; no more evolutions
	db 1,  POISON_STING
	db 1,  STRING_SHOT
	db 1,  SCARY_FACE
	db 1,  CONSTRICT
	db 6,  SCARY_FACE
	db 9,  LEECH_LIFE
	db 11, CONSTRICT
	db 17, NIGHT_SHADE
	db 17, TWINEEDLE ;evolution move
	db 21, GROWTH ;added
	db 33, SPIDER_WEB
	db 36, FURY_SWIPES
	db 39, SLUDGE_BOMB ;added
	db 43, PSYCHIC_M
	db 53, AGILITY
	db 0 ; no more level-up moves

CrobatEvosAttacks:
	db 0 ; no more evolutions
	db 1, ABSORB ;added
	db 6, SUPERSONIC
	db 12, BITE
	db 14, LEECH_LIFE
	db 19, CONFUSE_RAY
	db 21, SCREECH ;evolution move
	db 30, WING_ATTACK
	db 39, SLUDGE ;added
	db 42, MEAN_LOOK
	db 51, SLUDGE_BOMB ;added
	db 55, HAZE
	db 0 ; no more level-up moves


ChinchouEvosAttacks:
	db EVOLVE_LEVEL, 27, LANTURN
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, THUNDER_WAVE
	db 5, SUPERSONIC
	db 10, THUNDERSHOCK ;added
	db 13, FLAIL
	db 17, WATER_GUN
	db 25, SPARK
	db 28, BUBBLEBEAM ;added
	db 29, CONFUSE_RAY
	db 31, LIGHT_SCREEN ;added
	db 34, THUNDERBOLT ;added
	db 37, TAKE_DOWN
	db 41, HYDRO_PUMP
	db 48, THUNDER ;added
	db 0 ; no more level-up moves

LanturnEvosAttacks:
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, THUNDER_WAVE
	db 5, SUPERSONIC
	db 10, THUNDERSHOCK ;added
	db 13, FLAIL
	db 17, WATER_GUN
	db 25, SPARK
	db 30, BUBBLEBEAM ;added
	db 33, CONFUSE_RAY
	db 37, LIGHT_SCREEN ;added
	db 41, THUNDERBOLT ;added
	db 45, TAKE_DOWN
	db 53, HYDRO_PUMP
	db 58, THUNDER ;added
	db 0 ; no more level-up moves

PichuEvosAttacks:
	db EVOLVE_HAPPINESS, TR_ANYTIME, PIKACHU
	db 0 ; no more evolutions
	db 1, THUNDERSHOCK
	db 1, CHARM
	db 6, TAIL_WHIP
	db 8, THUNDER_WAVE
	db 11, SWEET_KISS
	db 14, SPARK 
	db 15, DOUBLE_TEAM
	db 0 ; no more level-up moves

CleffaEvosAttacks:
	db EVOLVE_HAPPINESS, TR_ANYTIME, CLEFAIRY
	db 0 ; no more evolutions
	db 1, CHARM
	db 1, POUND
	db 4, ENCORE
	db 8, SING
	db 13, SWEET_KISS
	db 0 ; no more level-up moves

IgglybuffEvosAttacks:
	db EVOLVE_HAPPINESS, TR_ANYTIME, JIGGLYPUFF
	db 0 ; no more evolutions
	db 1, SING
	db 1, CHARM
	db 4, DEFENSE_CURL
	db 9, POUND
	db 14, SWEET_KISS
	db 0 ; no more level-up moves

TogepiEvosAttacks:
	db EVOLVE_HAPPINESS, TR_ANYTIME, TOGETIC
	db 0 ; no more evolutions
	db 1, GROWL
	db 1, CHARM
	db 7, METRONOME
	db 11, RETURN ;added
	db 18, SWEET_KISS
	db 25, ENCORE
	db 29, SOFTBOILED ;added
	db 31, SAFEGUARD
	db 34, SWIFT ;added
	db 38, DOUBLE_EDGE
	db 0 ; no more level-up moves

TogeticEvosAttacks:
	db 0 ; no more evolutions
	db 1, GROWL
	db 1, CHARM
	db 7, METRONOME
	db 11, RETURN ;added
	db 18, SWEET_KISS
	db 25, ENCORE
	db 27, WING_ATTACK ;added
	db 29, SOFTBOILED ;added
	db 31, SAFEGUARD
	db 34, SWIFT ;added
	db 38, DOUBLE_EDGE
	db 0 ; no more level-up moves

NatuEvosAttacks:
	db EVOLVE_LEVEL, 25, XATU
	db 0 ; no more evolutions
	db 1, PECK
	db 1, LEER
	db 10, NIGHT_SHADE
	db 12, CONFUSION ;added
	db 20, TELEPORT
	db 22, SAFEGUARD ;added
	db 30, FUTURE_SIGHT
	db 40, CONFUSE_RAY
	db 50, PSYCHIC_M
	db 0 ; no more level-up moves

XatuEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 1, LEER
	db 10, NIGHT_SHADE
	db 12, CONFUSION ;added
	db 20, TELEPORT
	db 22, SAFEGUARD ;added
	db 24, PSYBEAM ;evolution move
	db 35, FUTURE_SIGHT
	db 50, CONFUSE_RAY
	db 65, PSYCHIC_M
	db 0 ; no more level-up moves

MareepEvosAttacks:
	db EVOLVE_LEVEL, 15, FLAAFFY
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, GROWL
	db 9, THUNDERSHOCK
	db 16, THUNDER_WAVE
	db 23, COTTON_SPORE
	db 30, LIGHT_SCREEN
	db 34, REFLECT ;added
	db 37, THUNDER
	db 0 ; no more level-up moves

FlaaffyEvosAttacks:
	db EVOLVE_LEVEL, 30, AMPHAROS
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, GROWL
	db 1, THUNDERSHOCK
	db 9, THUNDERSHOCK
	db 18, THUNDER_WAVE
	db 27, COTTON_SPORE
	db 36, LIGHT_SCREEN
	db 39, REFLECT ;added
	db 45, THUNDER
	db 0 ; no more level-up moves

AmpharosEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, GROWL
	db 1, THUNDERSHOCK
	db 1, THUNDER_WAVE
	db 9, THUNDERSHOCK
	db 18, THUNDER_WAVE
	db 27, COTTON_SPORE
	db 30, THUNDERPUNCH
	db 42, LIGHT_SCREEN
	db 48, REFLECT ;added
	db 57, THUNDER
	db 0 ; no more level-up moves

BellossomEvosAttacks:
	db 0 ; no more evolutions
	db 1, ABSORB
	db 1, SUNNY_DAY ;evolution move
	db 7, SWEET_SCENT
	db 14, POISONPOWDER
	db 16, STUN_SPORE
	db 18, SLEEP_POWDER
	db 19, MEGA_DRAIN
	db 24, ACID
	db 30, LEECH_SEED ;added
	db 35, SYNTHESIS
	db 39, GIGA_DRAIN ;added
	db 44, PETAL_DANCE
	db 55, SOLARBEAM
	db 0 ; no more level-up moves

MarillEvosAttacks:
	db EVOLVE_LEVEL, 18, AZUMARILL
	db 0 ; no more evolutions
	db 1, TACKLE
	db 3, DEFENSE_CURL
	db 6, TAIL_WHIP
	db 10, WATER_GUN
	db 15, ROLLOUT
	db 21, BUBBLEBEAM
	db 28, DOUBLE_EDGE
	db 36, RAIN_DANCE
	db 40, HYDRO_PUMP ;added
	db 0 ; no more level-up moves

AzumarillEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, DEFENSE_CURL
	db 1, TAIL_WHIP
	db 1, WATER_GUN
	db 3, DEFENSE_CURL
	db 6, TAIL_WHIP
	db 10, WATER_GUN
	db 15, ROLLOUT
	db 25, BUBBLEBEAM
	db 36, DOUBLE_EDGE
	db 48, RAIN_DANCE
	db 50, HYDRO_PUMP ;added
	db 0 ; no more level-up moves

SudowoodoEvosAttacks:
	db 0 ; no more evolutions
	db 1, ROCK_THROW
	db 1, MIMIC
	db 10, FLAIL
	db 19, LOW_KICK
	db 28, ROCK_SLIDE
	db 32, SUBSTITUTE ;added
	db 37, FAINT_ATTACK
	db 46, SLAM
	db 0 ; no more level-up moves

PolitoedEvosAttacks:
	db 0 ; no more evolutions
	db 1, WATER_GUN
	db 1, BUBBLE
	db 1, HYPNOSIS
	db 1, DOUBLESLAP
	db 1, BUBBLEBEAM ;added
	db 22, GROWTH ;added
	db 29, LOVELY_KISS ;added
	db 29, SWEET_KISS ;added
	db 35, PERISH_SONG
	db 37, ICE_PUNCH ;added
	db 40, BODY_SLAM
	db 43, BELLY_DRUM
	db 47, NASTY_PLOT ;added
	db 51, HYDRO_PUMP
	db 54, SWAGGER
	db 0 ; no more level-up moves

HoppipEvosAttacks:
	db EVOLVE_LEVEL, 18, SKIPLOOM
	db 0 ; no more evolutions
	db 1, SPLASH
	db 1, TACKLE
	db 5, TAIL_WHIP
	db 7, SYNTHESIS
	db 13, POISONPOWDER
	db 15, STUN_SPORE
	db 17, SLEEP_POWDER
	db 20, LEECH_SEED
	db 25, COTTON_SPORE
	db 30, MEGA_DRAIN
	db 35, AGILITY ;added
	db 45, SPORE ;added
	db 0 ; no more level-up moves

SkiploomEvosAttacks:
	db EVOLVE_LEVEL, 27, JUMPLUFF
	db 0 ; no more evolutions
	db 1, SPLASH
	db 1, SYNTHESIS
	db 1, TAIL_WHIP
	db 1, TACKLE
	db 5, SYNTHESIS
	db 5, TAIL_WHIP
	db 10, TACKLE
	db 13, POISONPOWDER
	db 15, STUN_SPORE
	db 17, SLEEP_POWDER
	db 22, LEECH_SEED
	db 26, GUST ;added
	db 29, COTTON_SPORE
	db 36, MEGA_DRAIN
	db 40, AGILITY ;added
	db 48, SPORE ;added
	db 0 ; no more level-up moves

JumpluffEvosAttacks:
	db 0 ; no more evolutions
	db 1, SPLASH
	db 1, SYNTHESIS
	db 1, TAIL_WHIP
	db 1, TACKLE
	db 5, SYNTHESIS
	db 5, TAIL_WHIP
	db 10, TACKLE
	db 13, POISONPOWDER
	db 15, STUN_SPORE
	db 17, SLEEP_POWDER
	db 22, LEECH_SEED
	db 26, GUST ;added
	db 33, COTTON_SPORE
	db 37, MEGA_DRAIN
	db 42, AGILITY ;added
	db 50, SPORE ;added
	db 0 ; no more level-up moves

AipomEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, TAIL_WHIP
	db 6, SAND_ATTACK
	db 12, BATON_PASS
	db 19, FURY_SWIPES
	db 23, NASTY_PLOT ;added
	db 27, SWIFT
	db 30, MIMIC ;added
	db 36, SCREECH
	db 46, AGILITY
	db 0 ; no more level-up moves

SunkernEvosAttacks:
	db EVOLVE_ITEM, SUN_STONE, SUNFLORA
	db 0 ; no more evolutions
	db 1, ABSORB
	db 4, GROWTH
	db 10, MEGA_DRAIN
	db 15, RAZOR_LEAF
	db 19, SUNNY_DAY
	db 21, SYNTHESIS
	db 29, PETAL_DANCE
	db 31, SOLARBEAM
	db 36, GIGA_DRAIN
	db 0 ; no more level-up moves

SunfloraEvosAttacks:
	db 0 ; no more evolutions
	db 1, ABSORB
	db 1, HIDDEN_POWER ;evolution move
	db 4, GROWTH
	db 10, MEGA_DRAIN
	db 15, RAZOR_LEAF
	db 19, SUNNY_DAY
	db 21, SYNTHESIS
	db 31, PETAL_DANCE
	db 36, SOLARBEAM
	db 42, GIGA_DRAIN
	db 0 ; no more level-up moves

YanmaEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, FORESIGHT
	db 7, QUICK_ATTACK
	db 13, DOUBLE_TEAM
	db 17, WING_ATTACK
	db 19, SONICBOOM
	db 23, TWINEEDLE ;added
	db 25, DETECT
	db 31, SUPERSONIC
	db 33, TWISTER ;added
	db 37, SWEET_KISS ;added
	db 43, SCREECH
	db 0 ; no more level-up moves

WooperEvosAttacks:
	db EVOLVE_LEVEL, 20, QUAGSIRE
	db 0 ; no more evolutions
	db 1, WATER_GUN
	db 1, TAIL_WHIP
	db 11, SLAM
	db 17, SCARY_FACE ;added
	db 21, AMNESIA
	db 27, MIST
	db 30, SURF
	db 31, EARTHQUAKE
	db 41, RAIN_DANCE
	db 47, BELLY_DRUM ;added
	db 51, HAZE
	db 0 ; no more level-up moves

QuagsireEvosAttacks:
	db 0 ; no more evolutions
	db 1, WATER_GUN
	db 1, TAIL_WHIP
	db 11, SLAM
	db 17, SCARY_FACE ;added
	db 23, AMNESIA
	db 29, MIST
	db 32, SURF
	db 35, EARTHQUAKE
	db 47, RAIN_DANCE
	db 52, BELLY_DRUM ;added
	db 62, HAZE
	db 0 ; no more level-up moves

EspeonEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 1, CONFUSION ;evolution move
	db 8, SAND_ATTACK
	db 10, HEADBUTT
	db 16, GROWL
	db 18, GROWTH
	db 20, BATON_PASS
	db 23, QUICK_ATTACK
	db 27, PSYBEAM ;added
	db 30, SWIFT
	db 31, BITE
	db 32, TAKE_DOWN
	db 36, FUTURE_SIGHT ;added
	db 42, PSYCH_UP
	db 47, PSYCHIC_M
	db 52, MORNING_SUN
	db 0 ; no more level-up moves

UmbreonEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 1, BITE ;evolution move
	db 8, SAND_ATTACK
	db 10, HEADBUTT
	db 16, GROWL
	db 18, GROWTH
	db 20, BATON_PASS
	db 23, QUICK_ATTACK
	db 27, PURSUIT
	db 30, CONFUSE_RAY
	db 32, TAKE_DOWN
	db 36, FAINT_ATTACK
	db 42, MEAN_LOOK
	db 43, SCREECH
	db 47, CRUNCH
	db 52, MOONLIGHT
	db 0 ; no more level-up moves

MurkrowEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 11, PURSUIT
	db 16, HAZE
	db 26, NIGHT_SHADE
	db 28, HYPNOSIS ;added
	db 31, FAINT_ATTACK
	db 33, BEAT_UP ;added
	db 36, DRILL_PECK ;added
	db 41, MEAN_LOOK
	db 44, NASTY_PLOT ;added
	db 0 ; no more level-up moves

SlowkingEvosAttacks:
	db 0 ; no more evolutions
	db 1, CURSE
	db 1, TACKLE
	db 6, GROWL
	db 15, WATER_GUN
	db 20, CONFUSION
	db 24, REFLECT ;added
	db 29, DISABLE
	db 34, HEADBUTT
	db 43, SWAGGER
	db 46, AMNESIA
	db 48, PSYCHIC_M
	db 50, NASTY_PLOT ;added
	db 0 ; no more level-up moves

MisdreavusEvosAttacks:
	db 0 ; no more evolutions
	db 1, GROWL
	db 1, SPITE ;lowered from 6
	db 1, NIGHT_SHADE ;added
	db 10, PSYWAVE
	db 12, CONFUSE_RAY
	db 19, MEAN_LOOK
	db 26, HYPNOSIS ;added
	db 27, SHADOW_BALL ;added
	db 32, PSYBEAM
	db 34, NASTY_PLOT ;added
	db 36, PAIN_SPLIT
	db 46, PERISH_SONG
	db 0 ; no more level-up moves

UnownEvosAttacks:
	db 0 ; no more evolutions
	db 1, HIDDEN_POWER
	db 13, ANCIENTPOWER ;added
	db 26, PSYCHIC_M ;added
	db 39, FUTURE_SIGHT ;added
	db 0 ; no more level-up moves

WobbuffetEvosAttacks:
	db 0 ; no more evolutions
	db 1, COUNTER
	db 1, MIRROR_COAT
	db 1, SAFEGUARD
	db 1, DESTINY_BOND
	db 30, MIMIC ;added
	db 0 ; no more level-up moves

GirafarigEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, GROWL
	db 1, CONFUSION
	db 1, STOMP
	db 7, CONFUSION
	db 13, STOMP
	db 20, AGILITY
	db 27, PSYBEAM ;lowered from 41
	db 30, BATON_PASS
	db 35, NASTY_PLOT ;added
	db 41, CRUNCH ;lowered from 54
	db 49, PSYCHIC_M ;added
	db 0 ; no more level-up moves

PinecoEvosAttacks:
	db EVOLVE_LEVEL, 31, FORRETRESS
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PROTECT
	db 8, SELFDESTRUCT
	db 15, TAKE_DOWN
	db 19, PIN_MISSILE ;added
	db 22, RAPID_SPIN
	db 29, BIDE
	db 31, SPIKES
	db 34, SUBSTITUTE ;added
	db 36, EXPLOSION
	db 43, DOUBLE_EDGE
	db 0 ; no more level-up moves

ForretressEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PROTECT
	db 1, SELFDESTRUCT
	db 1, SPIKE_CANNON ;evolution move
	db 8, SELFDESTRUCT
	db 15, TAKE_DOWN
	db 19, PIN_MISSILE ;added
	db 22, RAPID_SPIN
	db 29, BIDE
	db 33, SPIKES
	db 36, SUBSTITUTE ;added
	db 39, EXPLOSION
	db 49, DOUBLE_EDGE
	db 0 ; no more level-up moves

DunsparceEvosAttacks:
	db 0 ; no more evolutions
	db 1, RAGE
	db 5, DEFENSE_CURL
	db 9, ROLLOUT ;added
	db 13, GLARE
	db 16, HEADBUTT ;added
	db 18, SPITE
	db 22, FURY_ATTACK ;added
	db 26, PURSUIT
	db 30, SCREECH
	db 34, ROCK_SLIDE ;added
	db 38, TAKE_DOWN
	db 42, HORN_DRILL ;added
	db 0 ; no more level-up moves

GligarEvosAttacks:
	db 0 ; no more evolutions
	db 1, POISON_STING
	db 6, SAND_ATTACK
	db 10, GUST ;added
	db 13, HARDEN
	db 20, QUICK_ATTACK
	db 24, MAGNITUDE ;added
	db 28, FAINT_ATTACK
	db 32, WING_ATTACK ;added
	db 36, SLASH
	db 38, EARTHQUAKE ;added
	db 44, SCREECH
	db 52, GUILLOTINE
	db 0 ; no more level-up moves

SteelixEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCREECH
	db 1, IRON_TAIL ;evolution move
	db 10, BIND
	db 14, ROCK_THROW
	db 23, HARDEN
	db 25, MAGNITUDE ;added
	db 27, RAGE
	db 33, SHARPEN ;added
	db 36, SANDSTORM
	db 40, SLAM
	db 45, EARTHQUAKE ;added
	db 49, CRUNCH
	db 54, ROCK_SLIDE ;added
	db 0 ; no more level-up moves

SnubbullEvosAttacks:
	db EVOLVE_LEVEL, 23, GRANBULL
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCARY_FACE
	db 4, TAIL_WHIP
	db 8, CHARM
	db 13, BITE
	db 19, LICK
	db 26, ROAR
	db 30, BODY_SLAM
	db 32, RAGE
	db 43, TAKE_DOWN
	db 0 ; no more level-up moves

GranbullEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCARY_FACE
	db 4, TAIL_WHIP
	db 8, CHARM
	db 13, BITE
	db 19, LICK
	db 28, ROAR
	db 32, BODY_SLAM
	db 34, RAGE
	db 38, CRUNCH ;added
	db 44, SUBMISSION ;added
	db 49, TAKE_DOWN
	db 0 ; no more level-up moves

QwilfishEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, POISON_STING
	db 10, HARDEN
	db 12, MINIMIZE
	db 19, WATER_GUN
	db 22, SLUDGE
	db 28, PIN_MISSILE
	db 30, SPIKES
	db 32, PROTECT
	db 36, TOXIC
	db 37, TAKE_DOWN
	db 40, SLUDGE_BOMB ;added
	db 42, DOUBLE_EDGE ;added
	db 46, HYDRO_PUMP
	db 50, EXPLOSION ;added
	db 0 ; no more level-up moves

ScizorEvosAttacks:
	db 0 ; no more evolutions
	db 1, QUICK_ATTACK
	db 1, LEER
	db 1, METAL_CLAW ;evolution move
	db 6, FOCUS_ENERGY
	db 12, PURSUIT
	db 16, CUT ;added
	db 18, FALSE_SWIPE
	db 24, AGILITY
	db 30, WING_ATTACK ;added
	db 36, SLASH
	db 40, TWINEEDLE ;added
	db 42, SWORDS_DANCE
	db 48, DOUBLE_TEAM
	db 0 ; no more level-up moves

ShuckleEvosAttacks:
	db 0 ; no more evolutions
	db 1, CONSTRICT
	db 1, WITHDRAW
	db 9, WRAP
	db 14, ENCORE
	db 20, TOXIC ;added
	db 23, SAFEGUARD
	db 28, BIDE
	db 32, SANDSTORM ;added
	db 37, REST
	db 42, PROTECT ;added
	db 0 ; no more level-up moves

HeracrossEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, LEER
	db 6, HORN_ATTACK
	db 12, ENDURE
	db 19, FURY_ATTACK
	db 22, TWINEEDLE ;added
	db 26, SEISMIC_TOSS ;added
	db 27, COUNTER
	db 32, TAKE_DOWN
	db 35, SUBMISSION ;added
	db 37, MEGAHORN
	db 44, REVERSAL
	db 0 ; no more level-up moves

SneaselEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, LEER
	db 9, QUICK_ATTACK
	db 17, SCREECH
	db 22, ICY_WIND ;added
	db 25, FAINT_ATTACK
	db 29, METAL_CLAW ;lowered from 65
	db 33, FURY_SWIPES
	db 35, SLASH ;lowered from 49
	db 37, ICE_PUNCH ;added
	db 39, PURSUIT ;added
	db 41, AGILITY
	db 45, HAIL ;added
	db 53, MOONLIGHT ;added
	db 57, BEAT_UP
	db 0 ; no more level-up moves

TeddiursaEvosAttacks:
	db EVOLVE_LEVEL, 30, URSARING
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, LEER
	db 8, LICK
	db 15, FURY_SWIPES
	db 18, SWEET_SCENT ;added
	db 22, FAINT_ATTACK
	db 29, REST
	db 33, SNORE
	db 36, SLASH
	db 38, CRUNCH ;added
	db 45, THRASH
	db 50, DOUBLE_EDGE ;added
	db 0 ; no more level-up moves

UrsaringEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, LEER
	db 1, LICK
	db 1, FURY_SWIPES
	db 1, SLASH ;evolution
	db 8, LICK
	db 15, FURY_SWIPES
	db 22, FAINT_ATTACK
	db 29, REST
	db 34, SNORE
	db 39, CRUNCH ;added
	db 46, THRASH
	db 52, DOUBLE_EDGE ;added
	db 0 ; no more level-up moves

SlugmaEvosAttacks:
	db EVOLVE_LEVEL, 32, MAGCARGO   ;reduced evolution from 38
	db 0 ; no more evolutions
	db 1, SMOG
	db 8, EMBER
	db 15, ROCK_THROW
	db 22, HARDEN
	db 29, AMNESIA
	db 36, FLAMETHROWER
	db 43, ROCK_SLIDE
	db 50, BODY_SLAM
	db 0 ; no more level-up moves

MagcargoEvosAttacks:
	db 0 ; no more evolutions
	db 1, SMOG
	db 1, EMBER
	db 1, ROCK_THROW
	db 1, RECOVER ;added
	db 8, EMBER
	db 15, ROCK_THROW
	db 22, HARDEN
	db 29, AMNESIA
	db 36, FLAMETHROWER
	db 41, ROCK_SLIDE
	db 60, BODY_SLAM
	db 0 ; no more level-up moves

SwinubEvosAttacks:
	db EVOLVE_LEVEL, 33, PILOSWINE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 10, POWDER_SNOW
	db 19, ENDURE
	db 28, TAKE_DOWN
	db 31, MAGNITUDE ;added
	db 35, FURY_ATTACK
	db 38, EARTHQUAKE ;added
	db 41, MIST
	db 44, HAIL ;added
	db 45, BLIZZARD
	db 48, ROAR ;added
	db 55, AMNESIA
	db 0 ; no more level-up moves

PiloswineEvosAttacks:
	db 0 ; no more evolutions
	db 1, HORN_ATTACK
	db 1, POWDER_SNOW
	db 1, ENDURE
	db 1, ICY_WIND ;evolution
	db 10, POWDER_SNOW
	db 19, ENDURE
	db 28, TAKE_DOWN
	db 31, MAGNITUDE ;added
	db 35, FURY_ATTACK
	db 39, EARTHQUAKE ;added
	db 42, MIST
	db 44, HAIL ;added
	db 46, BLIZZARD
	db 49, ROAR ;added
	db 56, AMNESIA
	db 0 ; no more level-up moves

CorsolaEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 7, HARDEN
	db 13, BUBBLE
	db 19, RECOVER
	db 25, BUBBLEBEAM
	db 28, ANCIENTPOWER
	db 31, SPIKE_CANNON
	db 37, MIRROR_COAT
	db 43, AMNESIA ;added
	db 50, EXPLOSION ;added
	db 60, HYDRO_PUMP ;added
	db 0 ; no more level-up moves

RemoraidEvosAttacks:
	db EVOLVE_LEVEL, 25, OCTILLERY
	db 0 ; no more evolutions
	db 1, WATER_GUN
	db 11, LOCK_ON
	db 22, PSYBEAM
	db 22, AURORA_BEAM
	db 22, BUBBLEBEAM
	db 33, FOCUS_ENERGY
	db 37, AMNESIA ;added
	db 44, ICE_BEAM
	db 47, MIST ;added
	db 50, HYPER_BEAM
	db 0 ; no more level-up moves

OctilleryEvosAttacks:
	db 0 ; no more evolutions
	db 1, WATER_GUN
	db 1, OCTAZOOKA ;evolution
	db 1, LOCK_ON
	db 11, CONSTRICT
	db 22, PSYBEAM
	db 22, AURORA_BEAM
	db 22, BUBBLEBEAM
	db 30, SPIKE_CANNON ;added
	db 38, FOCUS_ENERGY
	db 39, SLUDGE_BOMB ;added
	db 43, AMNESIA ;added
	db 47, ICE_BEAM
	db 50, MIST ;added
	db 55, HYPER_BEAM
	db 0 ; no more level-up moves

DelibirdEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK ;added
	db 1, ICY_WIND ;added - tm
	db 1, PRESENT
	db 20, PAY_DAY ;added
	db 25, RAPID_SPIN ;egg move
	db 30, AURORA_BEAM ;added from egg moves
	db 35, WING_ATTACK ;added
	db 37, HAIL ;added
	db 40, SPIKES ;added
	db 45, FUTURE_SIGHT ;added from egg moves
	db 50, BLIZZARD ;added
	db 0 ; no more level-up moves

MantineEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, BUBBLE
	db 1, GUST ;added
	db 10, SUPERSONIC
	db 18, BUBBLEBEAM
	db 25, TAKE_DOWN
	db 28, HAZE ;added
	db 32, AGILITY
	db 36, CONFUSE_RAY
	db 40, WING_ATTACK
	db 45, LIGHT_SCREEN ;added
	db 50, HYDRO_PUMP ;added
	db 0 ; no more level-up moves

SkarmoryEvosAttacks:
	db 0 ; no more evolutions
	db 1, LEER
	db 1, PECK
	db 13, SAND_ATTACK
	db 16, FURY_ATTACK
	db 19, SWIFT
	db 22, METAL_CLAW ;added
	db 25, AGILITY
	db 26, WING_ATTACK ;added
	db 32, STEEL_WING
	db 37, SPIKES ;added
	db 41, WHIRLWIND ;added
	db 45, REFLECT ;added
	db 50, DRILL_PECK ;added
	db 0 ; no more level-up moves

HoundourEvosAttacks:
	db EVOLVE_LEVEL, 24, HOUNDOOM
	db 0 ; no more evolutions
	db 1, LEER
	db 1, EMBER
	db 7, ROAR
	db 13, SMOG
	db 20, BITE
	db 23, FLAME_WHEEL ;added
	db 27, FAINT_ATTACK
	db 35, FLAMETHROWER
	db 43, CRUNCH
	db 45, NASTY_PLOT ;added
	db 0 ; no more level-up moves

HoundoomEvosAttacks:
	db 0 ; no more evolutions
	db 1, LEER
	db 1, EMBER
	db 1, PURSUIT ;evolution
	db 7, ROAR
	db 13, SMOG
	db 20, BITE
	db 23, FLAME_WHEEL ;added
	db 30, FAINT_ATTACK
	db 37, FLAMETHROWER
	db 45, CRUNCH
	db 47, NASTY_PLOT ;added
	db 0 ; no more level-up moves

KingdraEvosAttacks:
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, SMOKESCREEN
	db 1, LEER
	db 1, WATER_GUN
	db 1, DRAGONBREATH ;evolution
	db 8, SMOKESCREEN
	db 15, LEER
	db 22, WATER_GUN
	db 29, TWISTER
	db 36, RAIN_DANCE ;added
	db 40, AGILITY
	db 45, OCTAZOOKA ;egg move
	db 51, HYDRO_PUMP
	db 58, OUTRAGE ;added
	db 0 ; no more level-up moves

PhanpyEvosAttacks:
	db EVOLVE_LEVEL, 25, DONPHAN
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, GROWL
	db 7, ENCORE ;event
	db 9, DEFENSE_CURL
	db 12, ABSORB ;added
	db 15, MAGNITUDE ;added
	db 17, FLAIL
	db 24, TAKE_DOWN
	db 33, ROLLOUT
	db 41, ENDURE
	db 49, DOUBLE_EDGE
	db 0 ; no more level-up moves

DonphanEvosAttacks:
	db 0 ; no more evolutions
	db 1, HORN_ATTACK
	db 1, GROWL
	db 1, ROLLOUT ;evolution
	db 7, ENCORE ;event
	db 9, DEFENSE_CURL
	db 12, ABSORB ;added
	db 15, MAGNITUDE ;added
	db 17, FLAIL
	db 24, TAKE_DOWN
	db 28, FURY_ATTACK
	db 41, RAPID_SPIN
	db 43, EARTHQUAKE
	db 45, ROCK_SLIDE ;added
	db 49, DOUBLE_EDGE
	db 0 ; no more level-up moves

Porygon2EvosAttacks:
	db 0 ; no more evolutions
	db 1, CONVERSION2
	db 1, TACKLE
	db 1, CONVERSION
	db 1, BARRIER ;evolution
	db 9, AGILITY
	db 12, PSYBEAM
	db 20, RECOVER
	db 24, DEFENSE_CURL
	db 32, LOCK_ON
	db 36, TRI_ATTACK
	db 44, ZAP_CANNON
	db 50, PSYCHIC_M ;added
	db 0 ; no more level-up moves

StantlerEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 8, LEER
	db 15, HYPNOSIS
	db 20, PSYBEAM ;added
	db 23, STOMP
	db 27, SAFEGUARD ;added
	db 31, SAND_ATTACK
	db 35, DREAM_EATER ;added
	db 37, TAKE_DOWN
	db 40, CONFUSE_RAY
	db 45, LIGHT_SCREEN ;added
	db 49, PSYCHIC_M ;added
	db 0 ; no more level-up moves

SmeargleEvosAttacks:
	db 0 ; no more evolutions
	db 1, SKETCH
	db 6, SKETCH
	db 11, SKETCH
	db 16, SKETCH
	db 21, SKETCH
	db 26, SKETCH
	db 31, SKETCH
	db 36, SKETCH
	db 41, SKETCH
	db 46, SKETCH
	db 51, SKETCH
	db 56, SKETCH
	db 61, SKETCH
	db 66, SKETCH
	db 71, SKETCH
	db 76, SKETCH
	db 81, SKETCH
	db 86, SKETCH
	db 91, SKETCH
	db 96, SKETCH
	db 0 ; no more level-up moves

TyrogueEvosAttacks:
	db EVOLVE_STAT, 20, ATK_LT_DEF, HITMONCHAN
	db EVOLVE_STAT, 20, ATK_GT_DEF, HITMONLEE
	db EVOLVE_STAT, 20, ATK_EQ_DEF, HITMONTOP
	db 0 ; no more evolutions
	db 1, TACKLE
	db 10, RAGE ;added
	db 0 ; no more level-up moves

HitmontopEvosAttacks:
	db 0 ; no more evolutions
	db 1, ROLLING_KICK
	db 7, FOCUS_ENERGY
	db 10, RAGE ;added
	db 13, PURSUIT
	db 19, QUICK_ATTACK
	db 25, RAPID_SPIN
	db 31, COUNTER
	db 37, FAINT_ATTACK ;added
	db 37, AGILITY
	db 43, DETECT
	db 49, TRIPLE_KICK
	db 0 ; no more level-up moves

SmoochumEvosAttacks:
	db EVOLVE_LEVEL, 30, JYNX
	db 0 ; no more evolutions
	db 1, POUND
	db 1, LICK
	db 9, SWEET_KISS
	db 13, POWDER_SNOW
	db 17, HAIL ;added
	db 21, CONFUSION
	db 25, SING
	db 33, MEAN_LOOK
	db 37, PSYCHIC_M
	db 45, PERISH_SONG
	db 49, BLIZZARD
	db 0 ; no more level-up moves

ElekidEvosAttacks:
	db EVOLVE_LEVEL, 30, ELECTABUZZ
	db 0 ; no more evolutions
	db 1, QUICK_ATTACK
	db 1, LEER
	db 9, THUNDERPUNCH
	db 17, LIGHT_SCREEN
	db 25, SWIFT
	db 33, SCREECH
	db 34, THRASH ;added
	db 41, THUNDERBOLT
	db 49, THUNDER
	db 0 ; no more level-up moves

MagbyEvosAttacks:
	db EVOLVE_LEVEL, 30, MAGMAR
	db 0 ; no more evolutions
	db 1, EMBER
	db 7, LEER
	db 13, SMOG
	db 19, FIRE_PUNCH
	db 25, SMOKESCREEN
	db 31, SUNNY_DAY
	db 34, THRASH ;added
	db 37, FLAMETHROWER
	db 43, CONFUSE_RAY
	db 49, FIRE_BLAST
	db 0 ; no more level-up moves

MiltankEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 4, GROWL
	db 8, DEFENSE_CURL
	db 13, STOMP
	db 19, MILK_DRINK
	db 26, BIDE
	db 28, MEGA_KICK ;added
	db 34, ROLLOUT
	db 38, HEAL_BELL
	db 43, BODY_SLAM
	db 50, DOUBLE_EDGE ;added
	db 0 ; no more level-up moves

BlisseyEvosAttacks:
	db 0 ; no more evolutions
	db 1, POUND
	db 4, GROWL
	db 7, TAIL_WHIP
	db 10, SOFTBOILED
	db 13, DOUBLESLAP
	db 18, MINIMIZE
	db 23, SING
	db 28, EGG_BOMB
	db 33, DEFENSE_CURL
	db 40, LIGHT_SCREEN
	db 47, DOUBLE_EDGE
	db 51, HEAL_BELL ;added
	db 0 ; no more level-up moves

RaikouEvosAttacks:
	db 0 ; no more evolutions
	db 1, LEER
	db 1, BITE
	db 11, SPARK
	db 21, REFLECT
	db 31, QUICK_ATTACK
	db 41, ROAR
	db 51, THUNDERBOLT ;added
	db 55, RAIN_DANCE ;added
	db 61, CRUNCH
	db 71, THUNDER
	db 0 ; no more level-up moves

EnteiEvosAttacks:
	db 0 ; no more evolutions
	db 1, LEER
	db 1, BITE
	db 11, FLAME_WHEEL ;added
	db 21, STOMP
	db 31, FIRE_SPIN
	db 41, ROAR
	db 51, FLAMETHROWER
	db 55, SUNNY_DAY ;added
	db 57, SWAGGER
	db 61, SOLARBEAM ;added
	db 71, FIRE_BLAST
	db 0 ; no more level-up moves

SuicuneEvosAttacks:
	db 0 ; no more evolutions
	db 1, LEER
	db 1, BITE
	db 11, BUBBLEBEAM
	db 21, RAIN_DANCE
	db 31, GUST
	db 41, AURORA_BEAM
	db 44, MIST
	db 51, ICE_BEAM ;added
	db 55, ROAR ;added
	db 61, MIRROR_COAT
	db 71, HYDRO_PUMP
	db 0 ; no more level-up moves

LarvitarEvosAttacks:
	db EVOLVE_LEVEL, 30, PUPITAR
	db 0 ; no more evolutions
	db 1, LEER
	db 1, BITE
	db 8, SANDSTORM
	db 12, RAGE ;added
	db 15, SCREECH
	db 22, ROCK_SLIDE
	db 29, THRASH
	db 36, SCARY_FACE
	db 43, CRUNCH
	db 50, EARTHQUAKE
	db 57, HYPER_BEAM
	db 0 ; no more level-up moves

PupitarEvosAttacks:
	db EVOLVE_LEVEL, 55, TYRANITAR
	db 0 ; no more evolutions
	db 1, LEER
	db 1, BITE
	db 1, SANDSTORM
	db 1, SCREECH
	db 1, MAGNITUDE ;evolution
	db 8, SANDSTORM
	db 12, RAGE ;added
	db 15, SCREECH
	db 22, ROCK_SLIDE
	db 29, THRASH
	db 38, SCARY_FACE
	db 47, CRUNCH
	db 56, EARTHQUAKE
	db 65, HYPER_BEAM
	db 0 ; no more level-up moves

TyranitarEvosAttacks:
	db 0 ; no more evolutions
	db 1, LEER
	db 1, BITE
	db 1, SANDSTORM
	db 1, SCREECH
	db 1, MAGNITUDE
	db 8, SANDSTORM
	db 12, RAGE ;added
	db 15, SCREECH
	db 22, ROCK_SLIDE
	db 29, THRASH
	db 38, SCARY_FACE
	db 47, CRUNCH
	db 54, EARTHQUAKE
	db 75, HYPER_BEAM
	db 0 ; no more level-up moves

LugiaEvosAttacks:
	db 0 ; no more evolutions
	db 1,  GUST ;switched with aeroblast
	db 11, SAFEGUARD
	db 22, AEROBLAST ;switched with gust
	db 33, RECOVER
	db 44, HYDRO_PUMP
	db 55, RAIN_DANCE
	db 66, SWIFT
	db 77, WHIRLWIND
	db 88, ANCIENTPOWER
	db 99, FUTURE_SIGHT
	db 0 ; no more level-up moves

HoOhEvosAttacks:
	db 0 ; no more evolutions
	db 1,  FIRE_BLAST ; switched with sacred fire
	db 11, SAFEGUARD
	db 22, GUST
	db 33, RECOVER
	db 44, SACRED_FIRE
	db 55, SUNNY_DAY
	db 66, SWIFT
	db 77, WHIRLWIND
	db 88, ANCIENTPOWER
	db 99, FUTURE_SIGHT
	db 0 ; no more level-up moves

CelebiEvosAttacks:
	db 0 ; no more evolutions
	db 1,  LEECH_SEED
	db 1,  CONFUSION
	db 1,  RECOVER
	db 1,  HEAL_BELL
	db 10, SAFEGUARD
	db 15, MEGA_DRAIN ;added
	db 20, ANCIENTPOWER
	db 25, PSYBEAM ;added
	db 30, FUTURE_SIGHT
	db 35, GIGA_DRAIN ;added
	db 40, BATON_PASS
	db 50, PERISH_SONG
	db 0 ; no more level-up moves

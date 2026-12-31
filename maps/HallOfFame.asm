	object_const_def
	const HALLOFFAME_LANCE

HallOfFame_MapScripts:
	def_scene_scripts
	scene_script HallOfFameEnterScene, SCENE_HALLOFFAME_ENTER
	scene_script HallOfFameNoopScene,  SCENE_HALLOFFAME_NOOP

	def_callbacks

HallOfFameEnterScene:
	sdefer HallOfFameEnterScript
	end

HallOfFameNoopScene:
	end

HallOfFameEnterScript:
	follow HALLOFFAME_LANCE, PLAYER
	applymovement HALLOFFAME_LANCE, HallOfFame_WalkUpWithLance
	stopfollow
	turnobject PLAYER, RIGHT
	opentext
	writetext HallOfFame_LanceText
	waitbutton

	; Award the Silver Trophy for the first League victory.
	checkevent EVENT_GOT_NORMAL_BOX
	iftrue .CheckGold
	writetext HallOfFame_SilverText
	promptbutton
	verbosegiveitem NORMAL_BOX
	iffalse .BagFull
	setevent EVENT_GOT_NORMAL_BOX

.CheckGold:
	; Award the Gold Trophy for defeating the stronger teams.
	checkevent EVENT_OBTAINED_ALL_BADGES
	iffalse .Continue
	checkevent EVENT_GOT_GORGEOUS_BOX
	iftrue .Continue
	writetext HallOfFame_GoldText
	promptbutton
	verbosegiveitem GORGEOUS_BOX
	iffalse .BagFull
	setevent EVENT_GOT_GORGEOUS_BOX
	sjump .Continue

.BagFull:
	writetext HallOfFame_BagFullText
	waitbutton

.Continue:
	closetext
	turnobject HALLOFFAME_LANCE, UP
	applymovement PLAYER, HallOfFame_SlowlyApproachMachine
	setscene SCENE_HALLOFFAME_NOOP
	pause 15
	setval HEALMACHINE_HALL_OF_FAME
	special HealMachineAnim
	setevent EVENT_BEAT_ELITE_FOUR
	setevent EVENT_TELEPORT_GUY
	setevent EVENT_RIVAL_SPROUT_TOWER
	clearevent EVENT_RED_IN_MT_SILVER
	setevent EVENT_OLIVINE_PORT_SPRITES_BEFORE_HALL_OF_FAME
	clearevent EVENT_OLIVINE_PORT_SPRITES_AFTER_HALL_OF_FAME
	setmapscene SPROUT_TOWER_3F, SCENE_SPROUTTOWER3F_NOOP
	; Respawn legendary Pokémon that have not been caught.
	setval ARTICUNO
	callasm CheckLegendaryCaught
	iftrue .CheckZapdos
	clearevent EVENT_FOUGHT_ARTICUNO

.CheckZapdos:
	setval ZAPDOS
	callasm CheckLegendaryCaught
	iftrue .CheckMoltres
	clearevent EVENT_FOUGHT_ZAPDOS
	clearevent EVENT_POWER_PLANT_ZAPDOS

.CheckMoltres:
	setval MOLTRES
	callasm CheckLegendaryCaught
	iftrue .CheckLugia
	clearevent EVENT_FOUGHT_MOLTRES

.CheckLugia:
	setval LUGIA
	callasm CheckLegendaryCaught
	iftrue .CheckMew
	clearevent EVENT_FOUGHT_LUGIA

.CheckMew:
	setval MEW
	callasm CheckLegendaryCaught
	iftrue .CheckMewtwo
	clearevent EVENT_FOUGHT_MEW

.CheckMewtwo:
	setval MEWTWO
	callasm CheckLegendaryCaught
	iftrue .CheckHoOh
	clearevent EVENT_POKEMON_MANSION_MEWTWO

.CheckHoOh:
	setval HO_OH
	callasm CheckLegendaryCaught
	iftrue .CheckSuicune
	clearevent EVENT_TIN_TOWER_ROOF_HO_OH

.CheckSuicune:
	checkevent EVENT_FOUGHT_SUICUNE
	iffalse .CheckCelebi
	setval SUICUNE
	callasm CheckLegendaryCaught
	iftrue .CheckRaikou
	clearevent EVENT_TIN_TOWER_1F_SUICUNE

.CheckRaikou:
	; Skip if still roaming or already caught.
	readmem wRoamMon1Species
	iftrue .CheckEntei
	setval RAIKOU
	callasm CheckLegendaryCaught
	iftrue .CheckEntei

	; Restore Raikou on Route 42.
	loadmem wRoamMon1Species, RAIKOU
	loadmem wRoamMon1Level, 40
	loadmem wRoamMon1MapGroup, GROUP_ROUTE_42
	loadmem wRoamMon1MapNumber, MAP_ROUTE_42
	loadmem wRoamMon1HP, 0

.CheckEntei:
	; Skip if still roaming or already caught.
	readmem wRoamMon2Species
	iftrue .CheckCelebi
	setval ENTEI
	callasm CheckLegendaryCaught
	iftrue .CheckCelebi

	; Restore Entei on Route 37.
	loadmem wRoamMon2Species, ENTEI
	loadmem wRoamMon2Level, 40
	loadmem wRoamMon2MapGroup, GROUP_ROUTE_37
	loadmem wRoamMon2MapNumber, MAP_ROUTE_37
	loadmem wRoamMon2HP, 0

.CheckCelebi:
	checkevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	iffalse .DoneRespawns
	checkevent EVENT_CAN_GIVE_GS_BALL_TO_KURT
	iftrue .DoneRespawns
	checkevent EVENT_FOREST_IS_RESTLESS
	iftrue .DoneRespawns
	setval CELEBI
	callasm CheckLegendaryCaught
	iftrue .DoneRespawns
	setevent EVENT_CELEBI_REMATCH_AVAILABLE

.DoneRespawns:
	special HealParty
	checkevent EVENT_GOT_SS_TICKET_FROM_ELM
	iftrue .SkipPhoneCall
	specialphonecall SPECIALCALL_SSTICKET
.SkipPhoneCall:
	halloffame
	end

CheckLegendaryCaught:
; Return nonzero in wScriptVar if the species has been caught.
	ld a, [wScriptVar]
	dec a
	call CheckCaughtMon
	ld [wScriptVar], a
	ret

HallOfFame_WalkUpWithLance:
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step RIGHT
	turn_head LEFT
	step_end

HallOfFame_SlowlyApproachMachine:
	slow_step UP
	step_end

HallOfFame_LanceText:
	text "LANCE: It's been a"
	line "long time since I"
	cont "last came here."

	para "This is where we"
	line "honor the LEAGUE"

	para "CHAMPIONS for all"
	line "eternity."

	para "Their courageous"
	line "#MON are also"
	cont "inducted."

	para "Here today, we"
	line "witnessed the rise"

	para "of a new LEAGUE"
	line "CHAMPION--a"

	para "trainer who feels"
	line "compassion for,"

	para "and trust toward,"
	line "all #MON."

	para "A trainer who"
	line "succeeded through"

	para "perseverance and"
	line "determination."

	para "The new LEAGUE"
	line "CHAMPION who has"

	para "all the makings"
	line "of greatness!"

	para "<PLAY_G>, allow me"
	line "to register you"

	para "and your partners"
	line "as CHAMPIONS!"
	done

HallOfFame_SilverText:
	text "LANCE: To mark"
	line "your first LEAGUE"
	cont "victory, I'd like"

	para "you to have this"
	line "SILVER TROPHY!"
	done

HallOfFame_GoldText:
	text "LANCE: This time,"
	line "we gave you all"
	cont "we had."

	para "You and your"
	line "#MON earned"
	cont "this GOLD TROPHY!"
	done

HallOfFame_BagFullText:
	text "LANCE: I'll keep"
	line "it safe for you."

	para "Leave room in your"
	line "PACK next time you"
	cont "beat the LEAGUE!"
	done

HallOfFame_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 13, LANCES_ROOM, 3
	warp_event  5, 13, LANCES_ROOM, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4, 12, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1

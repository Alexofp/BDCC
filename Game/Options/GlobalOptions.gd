extends Node

const TAB_GAMEPLAY = 0
const TAB_GAME = 1
const TAB_DISPLAY = 2
const TAB_INTERFACE = 3

const LAYOUT_AUTO = 0
const LAYOUT_NORMAL = 1
const LAYOUT_TOUCH_HORIZONTAL = 2
const LAYOUT_TOUCH_VERTICAL = 3

const SCREEN_HORIZONTAL = 0
const SCREEN_VERTICAL = 1

const ANDROID_SAVE_FOLDER_DOCUMENTS := 0
const ANDROID_SAVE_FOLDER_GAME_DATA := 1
const ANDROID_SAVE_FOLDER_DOWNLOADS := 2
var androidSaveFolder:int = ANDROID_SAVE_FOLDER_DOWNLOADS

var currentSupportsVertical:bool = false
var currentScreenOrientation:int = SCREEN_HORIZONTAL # not saved
signal onScreenOrientationChange
signal onLayoutChange

var myProjectSettings

var enabledContent = {}
const optionsFilepath = "user://options.json"
var fetchNewRelease = true
var fullscreen:bool = false
var fpsLimit:int = 0
var profilerEnabled:bool = false
var webTextInputFallback:bool = false
# Pregnancy options
var menstrualCycleLengthDays: int
var eggCellLifespanHours: int
var playerPregnancyTimeDays: int
var npcPregnancyTimeDays: int
var impregnationChanceModifier: int
var bellySizeDependsOnLitterSize: bool = false
var bellyMaxSizeModifier: float = 1.0
var optimizeChilds:bool = true
var maxKeepPCKids:int = 50
var maxKeepNPCKids:int = 30
var bigEggsGrowthMult:float = 2.0

# Sandbox options
var sandboxPawnCount:int = 30
var sandboxBreeding:String = "rare" # normal reduced rare veryrare never
var sandboxNpcLeveling:float = 1.0
var sandboxSeeChances:bool = true

# Difficulty options
var hardStruggleEnabled: bool = false
var smartLockRarity: String = "normal" # never veryrare rare normal often veryoften bdsmslut always
var overstimulationEnabled: bool = true
var savingInDungeons: bool = false

# Datapack editor
var blockCatcherPanelHeight: int = 8

var uiLayout:int = LAYOUT_AUTO
var uiLayoutRightHanded:bool = true
var shouldScaleUI: bool = true
var uiScaleMultiplier = 1.0
var requireDoubleTapOnMobile = false
var uiButtonSize:int = 0

var showSpeakerName = true
var fontSize = "normal"
var showShortcuts = true
var showSceneCreator = true
var inventoryIconsSize = "small"

var measurementUnits = "metric"

var debugPanel = false
var showMapArt = false
var developerCommentary = false

var showCharacterArt = true
var showSceneArt = true
var imagePackOrder = []

var rollbackEnabled = false
var rollbackSlots = 5
var rollbackSaveEvery = 1
var rollbackThread:bool = true

var showModdedLauncher = false

var jigglePhysicsBreastsEnabled = true
var jigglePhysicsBellyEnabled = true
var jigglePhysicsButtEnabled = true
var jigglePhysicsGlobalModifier = 1.0

var advancedShadersEnabled = true
var chainsEnabled = true
var cumEnabled = true
var cumDependsOnBallsSize = true
var cumIntensityMult = 1.0
var visibleWritings:bool = true

var autosaveEnabled = true

var genderNamesOverrides = {}

func resetToDefaults():
	fetchNewRelease = true
	fpsLimit = 0
	profilerEnabled = false
	webTextInputFallback = false
	menstrualCycleLengthDays = 7
	eggCellLifespanHours = 48
	bigEggsGrowthMult = 2.0
	playerPregnancyTimeDays = 5
	npcPregnancyTimeDays = 5
	bellySizeDependsOnLitterSize = false
	impregnationChanceModifier = 100
	bellyMaxSizeModifier = 1.0
	optimizeChilds = true
	maxKeepPCKids = 50
	maxKeepNPCKids = 30
	hardStruggleEnabled = false
	smartLockRarity = "normal"
	overstimulationEnabled = true
	savingInDungeons = false
	uiLayout = LAYOUT_AUTO
	uiLayoutRightHanded = true
	shouldScaleUI = true
	uiScaleMultiplier = 1.0
	showSpeakerName = true
	fontSize = "normal"
	showShortcuts = true
	measurementUnits = "metric"
	requireDoubleTapOnMobile = false
	uiButtonSize = 0
	debugPanel = false
	showMapArt = false
	#imagePackOrder = []
	showCharacterArt = true
	showSceneArt = true
	showSceneCreator = true
	rollbackEnabled = false
	rollbackThread = true
	rollbackSlots = 5
	rollbackSaveEvery = 1
	showModdedLauncher = false
	developerCommentary = false
	jigglePhysicsBreastsEnabled = true
	jigglePhysicsBellyEnabled = true
	jigglePhysicsButtEnabled = true
	jigglePhysicsGlobalModifier = 1.0
	advancedShadersEnabled = true
	chainsEnabled = true
	autosaveEnabled = true
	inventoryIconsSize = "small"
	genderNamesOverrides = {}
	sandboxPawnCount = 30
	sandboxBreeding = "rare"
	sandboxNpcLeveling = 1.0
	sandboxSeeChances = true
	blockCatcherPanelHeight = 8
	
	enabledContent.clear()
	for contentType in ContentType.getAll():
		enabledContent[contentType] = !ContentType.isDisabledByDefault(contentType)
		
	call_deferred("applySettingsEffect")

func _init():
	myProjectSettings = load("res://Game/Options/MyProjectSettings.gd").new()
	myProjectSettings.save()

	resetToDefaults()
	
	loadFromFile()

func getGenderOverrideName(theGender, defaultValue):
	if(!genderNamesOverrides.has(theGender) || genderNamesOverrides[theGender] == ""):
		return defaultValue
	return genderNamesOverrides[theGender]

func isContentEnabled(contentType):
	if(!enabledContent.has(contentType)):
		return !ContentType.isDisabledByDefault(contentType)
	
	return enabledContent[contentType]

func shouldFetchGithubRelease():
	return fetchNewRelease

func getMenstrualCycleLengthDays():
	return menstrualCycleLengthDays

func getEggCellLifespanHours():
	return eggCellLifespanHours

func getBigEggsGrowthMult() -> float:
	return bigEggsGrowthMult

func getPlayerPregnancyTimeDays():
	return playerPregnancyTimeDays
	
func getNPCPregnancyTimeDays():
	return npcPregnancyTimeDays

func getImpregnationChanceModifier() -> float:
	var resultValue:float = float(impregnationChanceModifier) / 100.0
	resultValue = clamp(resultValue, 0.0, 1000.0)
	return resultValue

func getBellyMaxSizeDependsOnLitterSize() -> bool:
	return bellySizeDependsOnLitterSize

func getBellyMaxSizeModifier() -> float:
	return bellyMaxSizeModifier

func shouldOptimizeKids() -> bool:
	return optimizeChilds

func getMaxKeepPCKids() -> int:
	return maxKeepPCKids

func getMaxKeepNPCKids() -> int:
	return maxKeepNPCKids

func isHardStruggleEnabled():
	return hardStruggleEnabled

func getSmartLockRarity():
	return smartLockRarity

func isOverstimulationEnabled():
	return overstimulationEnabled

func canSaveInDungeons() -> bool:
	return savingInDungeons

func shouldShowSpeakerName():
	return showSpeakerName

func getFontSize():
	return fontSize

func shouldShowShortcuts():
	return showShortcuts

func getMeasurementUnits():
	return measurementUnits

func shouldRequireDoubleTapOnMobile():
	return requireDoubleTapOnMobile

func getUiButtonSize():
	return uiButtonSize

func isDebugPanelEnabled():
	return debugPanel

func shouldShowCharacterArt():
	return showCharacterArt

func shouldShowSceneArt():
	return showSceneArt

func shouldShowSceneCreator():
	return showSceneCreator

func shouldShowMapArt():
	return showMapArt

func isRollbackEnabled():
	return rollbackEnabled

func isRollbackThreadEnabled() -> bool:
	if(OS.get_name() == "HTML5"): # Doesn't work on web, no thread support?
		return false
	return rollbackThread

func getRollbackSlotsAmount():
	return rollbackSlots

func getRollbackSaveEveryXChoices():
	return rollbackSaveEvery

func shouldShowModdedLauncher():
	return showModdedLauncher

func developerCommentaryEnabled():
	return developerCommentary

func isJigglePhysicsBreastsEnabled():
	return jigglePhysicsBreastsEnabled

func isJigglePhysicsBellyEnabled():
	return jigglePhysicsBellyEnabled
	
func isJigglePhysicsButtEnabled():
	return jigglePhysicsButtEnabled

func getJigglePhysicsGlobalModifier():
	return jigglePhysicsGlobalModifier

func shouldUseAdvancedShaders():
	return advancedShadersEnabled

func shouldAutosave():
	return autosaveEnabled

func shouldSpawnChains():
	return chainsEnabled

func isVisibleCumShotsEnabled():
	return cumEnabled

func getCumShotsDependOnBallsVolume():
	return cumDependsOnBallsSize

func getCumShotsIntensityMult():
	return cumIntensityMult

func isVisibleBodywritingsEnabled() -> bool:
	return visibleWritings

func getBlockCatcherPanelHeight():
	return blockCatcherPanelHeight

func getSandboxPawnCount() -> int:
	return sandboxPawnCount

func getSandboxNpcLeveling() -> float:
	return sandboxNpcLeveling

func getSandboxOffscreenBreedingMult() -> float:
	if(sandboxBreeding == "normal"):
		return 1.0
	if(sandboxBreeding == "reduced"):
		return 0.5
	if(sandboxBreeding == "rare"):
		return 0.2
	if(sandboxBreeding == "veryrare"):
		return 0.05
	if(sandboxBreeding == "never"):
		return 0.0
	
	return 1.0

func shouldSeePawnActionChances() -> bool:
	return sandboxSeeChances

func getInventoryIconSize():
	if(inventoryIconsSize == "small"):
		return 32
	if(inventoryIconsSize == "normal"):
		return 40
	if(inventoryIconsSize == "big"):
		return 64
	return 32

func getChangeableOptions():
	var settings = [
		{
			"name": "Modding",
			"id": "modding",
			"options": [
				{
					"name": "Enable Modded BDCC Launcher",
					"description": "Restart the game to see it. Allows you to manage your mods and download new ones",
					"id": "showModdedLauncher",
					"type": "checkbox",
					"value": showModdedLauncher,
					"tab": TAB_GAME,
				},
				{
					"name": "(Android) Mods folder",
					"description": "On Android devices, the game will use this folder to search for mods. Exported saves will go into this folder too.",
					"id": "androidSaveFolder",
					"type": "list",
					"value": androidSaveFolder,
					"values": [
						[ANDROID_SAVE_FOLDER_DOCUMENTS, "Documents folder"],
						[ANDROID_SAVE_FOLDER_DOWNLOADS, "Downloads folder"],
						[ANDROID_SAVE_FOLDER_GAME_DATA, "data/org.rahimew.bdcc/files"],
					],
					"tab": TAB_GAME,
					"hide": (OS.get_name() != "Android"),
				},
			],
		},
		{
			"name": "Sandbox",
			"id": "sandbox",
			"options": [
				{
					"name": "Pawn amount",
					"description": "How many pawns should be running around the prison normally..",
					"id": "sandboxPawnCount",
					"type": "int",
					"value": sandboxPawnCount,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Off-screen breeding",
					"description": "How often should the pawns be able to breed each other while you're not looking",
					"id": "sandboxBreeding",
					"type": "list",
					"value": sandboxBreeding,
					"values": [
						["normal", "Normal (100%)"],
						["reduced", "Reduced (50%)"],
						["rare", "Rare (20%)"],
						["veryrare", "Very rare (5%)"],
						["never", "Never (0%)"],
					],
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Accelerated pawn auto-leveling",
					"description": "Pawns receive more or less experience depending on the player's level. This setting adjusts the strength of this modifier. Normal leveling makes the npcs earn a fixed amount of experience from fights.",
					"id": "sandboxNpcLeveling",
					"type": "list",
					"value": sandboxNpcLeveling,
					"values": [
						[-1.0, "Disable npc leveling"],
						[0.0, "Normal leveling"],
						[0.05, "5%"],
						[0.1, "10%"],
						[0.25, "25%"],
						[0.5, "50%"],
						[0.75, "75%"],
						[1.0, "100%"],
						[1.5, "150%"],
						[2.0, "200%"],
					],
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Visible chances of pawn's actions",
					"description": "Enable the display of relative chances of pawn's actions during interactions with them.",
					"id": "sandboxSeeChances",
					"type": "checkbox",
					"value": sandboxSeeChances,
					"tab": TAB_GAMEPLAY,
				},
			],
		},
		{
			"name": "Pregnancy settings",
			"id": "pregnancy",
			"options": [
				{
					"name": "Menstrual cycle length (days)",
					"description": "How long is the female menstrual cycle. Females can only get pregnant after they ovulate once per cycle. Realistic value is 30. Default value is 7",
					"id": "menstrualCycleLengthDays",
					"type": "int",
					"value": menstrualCycleLengthDays,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Egg cell lifespan (hours)",
					"description": "How long egg cells live after ovulation. Realistic value is 18. Default value is 48",
					"id": "eggCellLifespanHours",
					"type": "int",
					"value": eggCellLifespanHours,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Player pregnancy length (days)",
					"description": "How many days must pass until the player is ready to give birth. Realistic value is 270 for humans. Realistic value for felines is 30. Default value is 5",
					"id": "playerPregnancyTimeDays",
					"type": "int",
					"value": playerPregnancyTimeDays,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "NPC pregnancy length (days)",
					"description": "How many days pass before non-playable characters give birth. Realistic value is 270 for humans. Realistic value for felines is 30. Default value is 5",
					"id": "npcPregnancyTimeDays",
					"type": "int",
					"value": npcPregnancyTimeDays,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Impregnation chance modifier (%)",
					"description": "Higher chance means impregnation is easier. Must be above zero",
					"id": "impregnationChanceModifier",
					"type": "int",
					"value": impregnationChanceModifier,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Big eggs growth multiplier",
					"description": "How much faster should the big eggs develop compared to the normal pregnancy. Big eggs are the ones that you have to lay.",
					"id": "bigEggsGrowthMult",
					"type": "list",
					"value": bigEggsGrowthMult,
					"values": [
						[0.25, "25%"],
						[0.5, "50%"],
						[1.0, "100% (same as egg cells)"],
						[1.5, "150%"],
						[2.0, "200% (default)"],
						[3.0, "300%"],
						[4.0, "400%"],
						[5.0, "500%"],
					],
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Belly size depends on litter amount",
					"description": "If enabled, pregnant bellies will look bigger depending on the amount of kids it carries. For example, it will look roughly twice as big with 16 kids",
					"id": "bellySizeDependsOnLitterSize",
					"type": "checkbox",
					"value": bellySizeDependsOnLitterSize,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Pregnant belly size (%)",
					"description": "Just a visual thing. Probaby best to leave it at 100% if you're gonna enable the option above.",
					"id": "bellyMaxSizeModifier",
					"type": "list",
					"value": bellyMaxSizeModifier,
					"values": [
						[0.0, "0%"],
						[0.25, "25%"],
						[0.5, "50%"],
						[0.7, "70%"],
						[0.8, "80%"],
						[0.9, "90%"],
						[1.0, "100%"],
						[1.10, "110%"],
						[1.25, "125%"],
						[1.5, "150%"],
						[1.75, "175%"],
						[2.0, "200%"],
					],
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Auto child record optimizer",
					"description": "If enabled, will automatically 'archive' old child records when their count goes above the specified amount each day. All the extra child info like name/species/gender is lost but the amount of kids you had with any npc is preserved. Useful as an automatic protection against save bloating.",
					"id": "optimizeChilds",
					"type": "checkbox",
					"value": optimizeChilds,
					"tab": TAB_GAME,
				},
				{
					"name": "Max player-related children records",
					"description": "The game will keep this many newest records of player's kids if 'Auto child record optimizer' is enabled. The oldest records will be 'archived'.",
					"id": "maxKeepPCKids",
					"type": "int",
					"value": maxKeepPCKids,
					"tab": TAB_GAME,
				},
				{
					"name": "Max non-player-related children records",
					"description": "The game will keep this many newest records of kids that don't belong to the player if 'Auto child record optimizer' is enabled. The oldest records will be 'archived'.",
					"id": "maxKeepNPCKids",
					"type": "int",
					"value": maxKeepNPCKids,
					"tab": TAB_GAME,
				},
			]
		},
		{
			"name": "Difficulty settings",
			"id": "difficulty",
			"options": [
				{
					"name": "Harder struggling",
					"description": "Makes getting restraints off harder. Turn this option on only if you feel like Houdini.",
					"id": "hardStruggleEnabled",
					"type": "checkbox",
					"value": hardStruggleEnabled,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Smart Lock rarity",
					"description": "How often will NPCs add special smart-locked BDSM gear on the player.",
					"id": "smartLockRarity",
					"type": "list",
					"value": smartLockRarity,
					"values": [
						["never", "Never"],
						["veryrare", "Very rare"],
						["rare", "Rare"],
						["normal", "Normal"],
						["often", "Often"],
						["veryoften", "Very often"],
						["bdsmslut", "BDSM SLUT"],
						["always", "Always"],
					],
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Overstimulation mechanic",
					"description": "Makes it so any erogenous zone can be overstimulated during sex. Overstimulated zones lose sensitivity when stimulated further. Nipples can be overstimulated even if this option is disabled.",
					"id": "overstimulationEnabled",
					"type": "checkbox",
					"value": overstimulationEnabled,
					"tab": TAB_GAMEPLAY,
				},
				{
					"name": "Saving in dungeons",
					"description": "Turn this on to be able to save/rollback during in-game dungeons (Drug den). Turning this on will make the dungeons easier.",
					"id": "savingInDungeons",
					"type": "checkbox",
					"value": savingInDungeons,
					"tab": TAB_GAMEPLAY,
				},
			]
		},
		{
			"name": "Render (Restart game after changing these)",
			"id": "render",
			"options": [
				{
					"name": "Renderer",
					"description": "GLES3 = Fancy, GLES2 = More support",
					"id": "renderer",
					"type": "list",
					"value": ProjectSettings.get_setting("rendering/quality/driver/driver_name"),
					"values": [
						["GLES3", "GLES3"],
						["GLES2", "GLES2"],
					],
					"tab": TAB_DISPLAY,
				},
				{
					"name": "FPS limiter",
					"description": "What's the fastest fps the game should run at? Lower values will stress the device less.",
					"id": "fpsLimit",
					"type": "list",
					"value": fpsLimit,
					"values": [
						[10, "10 fps"],
						[25, "25 fps"],
						[30, "30 fps"],
						[45, "45 fps"],
						[60, "60 fps"],
						[75, "75 fps"],
						[90, "90 fps"],
						[120, "120 fps"],
						[0, "V-Sync"],
						[9999, "Uncapped"],
					],
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Force Software Skinning",
					"description": "Turn this on if the player doll is displayed incorrectly. Might lower performance.",
					"id": "softwareSkinning",
					"type": "checkbox",
					"value": ProjectSettings.get_setting("rendering/quality/skinning/force_software_skinning"),
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Depth Prepass",
					"description": "Turn this off if the dolls have weird transparency issues. Disabling this will introduce z-fighting in some animations.",
					"id": "depthPrepass",
					"type": "checkbox",
					"value": ProjectSettings.get_setting("rendering/quality/depth_prepass/enable"),
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Skin shaders",
					"description": "Turn this off if your game is lagging/crashing. Will disable all skins.",
					"id": "advancedShadersEnabled",
					"type": "checkbox",
					"value": advancedShadersEnabled,
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Visible chains",
					"description": "Visible chains when your character is cuffed/leashed. Disabling might improve perfomance.",
					"id": "chainsEnabled",
					"type": "checkbox",
					"value": chainsEnabled,
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Visible bodywritings",
					"description": "Turn on visible bodywritings on dolls. Uses quite a bit of extra VRAM, turn off if the game is lagging.",
					"id": "visibleWritings",
					"type": "checkbox",
					"value": visibleWritings,
					"tab": TAB_DISPLAY,
				},
			]
		},
		{
			"name": "Jiggle physics",
			"id": "jigglephysics",
			"options": [
				{
					"name": "Breasts jiggle physics",
					"description": "Should the boobs bounce?",
					"id": "jigglePhysicsBreastsEnabled",
					"type": "checkbox",
					"value": jigglePhysicsBreastsEnabled,
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Belly jiggle physics",
					"description": "Should the belly bounce?",
					"id": "jigglePhysicsBellyEnabled",
					"type": "checkbox",
					"value": jigglePhysicsBellyEnabled,
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Butt jiggle physics",
					"description": "Should the butt bounce?",
					"id": "jigglePhysicsButtEnabled",
					"type": "checkbox",
					"value": jigglePhysicsButtEnabled,
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Jiggle physics modifier",
					"description": "How bouncy should everything be",
					"id": "jigglePhysicsGlobalModifier",
					"type": "list",
					"value": jigglePhysicsGlobalModifier,
					"values": [
						[0.1, "10%"],
						[0.25, "25%"],
						[0.5, "50%"],
						[0.6, "60%"],
						[0.7, "70%"],
						[0.8, "80%"],
						[0.9, "90%"],
						[1.0, "100%"],
						[1.10, "110%"],
						[1.2, "120%"],
						[1.35, "135%"],
						[1.5, "150%"],
						[2.0, "200%"],
					],
					"tab": TAB_DISPLAY,
				},
			]
		},
		{
			"name": "Saves",
			"id": "saves",
			"options": [
				{
					"name": "Autosave after sleep",
					"description": "Should the game save automatically when you sleep",
					"id": "autosaveEnabled",
					"type": "checkbox",
					"value": autosaveEnabled,
					"tab": TAB_GAME,
				}
			],
		},
		{
			"name": "Cum",
			"id": "cum",
			"options": [
				{
					"name": "Visible cumshots",
					"description": "Visible particles for when someone cums inside someone else or just shoots their load",
					"id": "cumEnabled",
					"type": "checkbox",
					"value": cumEnabled,
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Cumshot intensity multiplier",
					"description": "A multiplier for the amount of cum particles displayed during cumshots and also their velocity",
					"id": "cumIntensityMult",
					"type": "list",
					"value": cumIntensityMult,
					"values": [
						[0.1, "10%"],
						[0.3, "30%"],
						[0.5, "50%"],
						[0.7, "70%"],
						[0.9, "90%"],
						[1.0, "100%"],
						[1.1, "110%"],
						[1.3, "130%"],
						[1.5, "150%"],
						[1.7, "170%"],
						[2.0, "200%"],
						[3.0, "300%"],
						[5.0, "500%"],
					],
					"tab": TAB_DISPLAY,
				},
				{
					"name": "Cumshots depend on balls volume",
					"description": "If unchecked, cumshots will always have the same intensity. If checked, they will scale depending on the balls volume.",
					"id": "cumDependsOnBallsSize",
					"type": "checkbox",
					"value": cumDependsOnBallsSize,
					"tab": TAB_DISPLAY,
				},
			]
		},
		{
			"name": "Interface layout",
			"id": "layout",
			"options": [
				{
					"name": "UI layout",
					"description": "Which layout should be used in-game. Automatic uses a touch-friendly horizontal layout if touch capacities are detected and a Normal one otherwise.",
					"id": "uiLayout",
					"type": "list",
					"value": uiLayout,
					"values": [
						[LAYOUT_AUTO, "Automatic"],
						[LAYOUT_NORMAL, "Normal"],
						[LAYOUT_TOUCH_HORIZONTAL, "Touch-friendly (horizontal)"],
						[LAYOUT_TOUCH_VERTICAL, "Touch-friendly (vertical)"],
					],
					"tab": TAB_INTERFACE,
				},
				{
					"name": "UI scaling",
					"description": "Should the game scale the ui for different resolutions. Disable if text is blurry.",
					"id": "shouldScaleUI",
					"type": "checkbox",
					"value": shouldScaleUI,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "UI scale multiplier",
					"description": "Be careful when changing this value.",
					"id": "uiScaleMultiplier",
					"type": "list",
					"value": uiScaleMultiplier,
					"values": [
						[0.5, "50%"],
						[0.6, "60%"],
						[0.7, "70%"],
						[0.8, "80%"],
						[0.9, "90%"],
						[1.0, "100%"],
						[1.05, "105%"],
						[1.10, "110%"],
						[1.15, "115%"],
						[1.2, "120%"],
						[1.25, "125%"],
						[1.35, "135%"],
						[1.5, "150%"],
					],
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Output font size",
					"description": "Font size for the scene text output",
					"id": "fontSize",
					"type": "list",
					"value": fontSize,
					"values": [
						["small", "Small"],
						["normal", "Normal"],
						["big", "Big"],
					],
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Button size",
					"description": "Changes the size of the buttons inside the main game screen",
					"id": "uiButtonSize",
					"type": "list",
					"value": uiButtonSize,
					"values": [
						[0, "Default"],
						[1, "Slightly bigger"],
						[2, "Big"],
						[3, "Very big"],
					],
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Inventory icons",
					"description": "Changes the size of the buttons inside the main game screen",
					"id": "inventoryIconsSize",
					"type": "list",
					"value": inventoryIconsSize,
					"values": [
						["small", "Small"],
						["normal", "Normal"],
						["big", "Big"],
					],
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Block catcher panel height",
					"description": "(Datapack scene creator) Adjust the size (height) of the block catcher panel",
					"id": "blockCatcherPanelHeight",
					"type": "list",
					"value": blockCatcherPanelHeight,
					"values": [
						[4, "4p"],
						[8, "8p"],
						[16, "16p"],
						[32, "32p"],
					],
					"tab": TAB_INTERFACE,
				},
			],
		},
		
		{
			"name": "Other",
			"id": "other",
			"options": [
				{
					"name": "Fetch latest release",
					"description": "Should the game load latest update info from github when starting the game",
					"id": "fetchLatestRelease",
					"type": "checkbox",
					"value": fetchNewRelease,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Show speaker name",
					"description": "Adds a name of the speaker before the speech",
					"id": "showSpeakerName",
					"type": "checkbox",
					"value": showSpeakerName,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Show shortcuts",
					"description": "Show the shortcut key on the button",
					"id": "showShortcuts",
					"type": "checkbox",
					"value": showShortcuts,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Double-tap to pick option (mobile)",
					"description": "First tap shows the description, second tap picks the option. Works only with touchscreens",
					"id": "requireDoubleTapOnMobile",
					"type": "checkbox",
					"value": requireDoubleTapOnMobile,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Measurement units",
					"description": "Choose how to display length values",
					"id": "measurementUnits",
					"type": "list",
					"value": measurementUnits,
					"values": [
						["metric", "Metric (cm)"],
						["imperial", "Imperial (in)"],
						["metricimperial", "Metric and Imperial"],
					],
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Show character art",
					"description": "Show panel with character art instead of small one",
					"id": "showCharacterArt",
					"type": "checkbox",
					"value": showCharacterArt,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Show scene art",
					"description": "Display the art associated with the current scene (if available)",
					"id": "showSceneArt",
					"type": "checkbox",
					"value": showSceneArt,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Image packs",
					"description": "Choose artist priority",
					"id": "imagePackOrder",
					"type": "prioritylist",
					"imagePacks": true,
					"value": "",
					"values": imagePackOrder,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Show scene creator",
					"description": "Displays a 'scene by' text with the author's name under the minimap",
					"id": "showSceneCreator",
					"type": "checkbox",
					"value": showSceneCreator,
					"tab": TAB_INTERFACE,
				},
				{
					"name": "Developer commentary",
					"description": "Enables developer commentary for scenes that support it",
					"id": "developerCommentary",
					"type": "checkbox",
					"value": developerCommentary,
					"tab": TAB_INTERFACE,
				},
#				{
#					"name": "Show map art (WIP)",
#					"description": "(WORK IN PROGRESS) Shows props and walls on the minimap when supported",
#					"id": "showMapArt",
#					"type": "checkbox",
#					"value": showMapArt,
#				},
				{
					"name": "[WEB] Text Input field fallback",
					"description": "HTML5 only. Use a pop-up window to allow text input on browsers that don't support godot's text inputs.",
					"id": "webTextInputFallback",
					"type": "checkbox",
					"value": webTextInputFallback,
					"tab": TAB_INTERFACE,
				},
			],
		},
		{
			"name": "Rollback settings (Experimental)",
			"id": "rollback",
			"options": [
				{
					"name": "Rollback enabled",
					"description": "If checked you will be able to rollback the game's state, undoing any choices that the player made. Might use a lot of memory. Disable if the game is too laggy",
					"id": "rollbackEnabled",
					"type": "checkbox",
					"value": rollbackEnabled,
					"tab": TAB_GAME,
				},
				{
					"name": "Separate thread",
					"description": "If checked, the game will save the game's rollback state in a separate thread. Should result in a smoother gameplay but might lead to all sorts of strange bugs. Disable if the game is crashing randomly. Doesn't do anything in the HTML5 version.",
					"id": "rollbackThread",
					"type": "checkbox",
					"value": rollbackThread,
					"tab": TAB_GAME,
				},
				{
					"name": "Rollback history size",
					"description": "How many actions you wanna be able to undo",
					"id": "rollbackSlots",
					"type": "int",
					"value": rollbackSlots,
					"tab": TAB_GAME,
				},
				{
					"name": "Make snapshot every X choices",
					"description": "How often do you wanna save the rollback state. 1 = every choice",
					"id": "rollbackSaveEvery",
					"type": "int",
					"value": rollbackSaveEvery,
					"tab": TAB_GAME,
				},
			]
		},
		{
			"name": "Debug",
			"id": "debug",
			"options": [
				{
					"name": "Debug/Cheats panel",
					"description": "Adds a button that shows the debug panel",
					"id": "debugPanel",
					"type": "checkbox",
					"value": debugPanel,
					"tab": TAB_GAME,
				},
			]
		},
	]
	
	var contentSettings = []
	for contentType in ContentType.getAll():
		contentSettings.append({
			"name": ContentType.getVisibleName(contentType),
			"description": ContentType.getDescription(contentType),
			"id": contentType,
			"type": "checkbox",
			"value": isContentEnabled(contentType),
			"tab": TAB_GAMEPLAY,
		})
	settings.append({
		"name": "Enabled Fetish Content",
		"id": "enabledContent",
		"options": contentSettings,
	})
	
	var genderNamesSettings = []
	for gender in NpcGender.getAll():
		var genderExplanation = NpcGender.getGenderExplanation(gender)
		if(genderExplanation == null):
			genderExplanation = ""
		
		genderNamesSettings.append({
			"name": NpcGender.getOptionsDesc(gender),
			"description": genderExplanation,
			"id": gender,
			"type": "string",
			"value": getGenderOverrideName(gender, ""),
			"placeholder": NpcGender.getDefaultVisibleName(gender),
			"tab": TAB_GAME,
		})
	settings.append({
		"name": "Npc Self-Identity Names Override",
		"id": "gendernames",
		"options": genderNamesSettings,
	})
	
	return settings

func applyOption(categoryID, optionID, value):
	if(categoryID == "gendernames"):
		if(value == "" && genderNamesOverrides.has(optionID)):
			genderNamesOverrides.erase(optionID)
		if(value != ""):
			genderNamesOverrides[optionID] = value
	
	if(categoryID == "render"):
		if(optionID == "fpsLimit"):
			fpsLimit = value
			applySettingsEffect()
	
	if(categoryID == "sandbox"):
		if(optionID == "sandboxPawnCount"):
			sandboxPawnCount = value
			if(sandboxPawnCount < 0):
				sandboxPawnCount = 0
		if(optionID == "sandboxBreeding"):
			sandboxBreeding = value
		if(optionID == "sandboxNpcLeveling"):
			sandboxNpcLeveling = value
		if(optionID == "sandboxSeeChances"):
			sandboxSeeChances = value
	
	if(categoryID == "jigglephysics"):
		if(optionID == "jigglePhysicsBreastsEnabled"):
			jigglePhysicsBreastsEnabled = value
		if(optionID == "jigglePhysicsBellyEnabled"):
			jigglePhysicsBellyEnabled = value
		if(optionID == "jigglePhysicsButtEnabled"):
			jigglePhysicsButtEnabled = value
		if(optionID == "jigglePhysicsGlobalModifier"):
			jigglePhysicsGlobalModifier = value

	if(categoryID == "cum"):
		if(optionID == "cumEnabled"):
			cumEnabled = value
		if(optionID == "cumDependsOnBallsSize"):
			cumDependsOnBallsSize = value
		if(optionID == "cumIntensityMult"):
			cumIntensityMult = value

	if(categoryID == "saves"):
		if(optionID == "autosaveEnabled"):
			autosaveEnabled = value

	if(categoryID == "modding"):
		if(optionID == "showModdedLauncher"):
			showModdedLauncher = value
			if(showModdedLauncher):
				var _ok = OS.request_permissions()
		if(optionID == "androidSaveFolder"):
			androidSaveFolder = value
	
	
	if(categoryID == "pregnancy"):
		if(optionID == "menstrualCycleLengthDays"):
			menstrualCycleLengthDays = value
		if(optionID == "eggCellLifespanHours"):
			eggCellLifespanHours = value
		if(optionID == "playerPregnancyTimeDays"):
			playerPregnancyTimeDays = value
		if(optionID == "npcPregnancyTimeDays"):
			npcPregnancyTimeDays = value
		if(optionID == "impregnationChanceModifier"):
			impregnationChanceModifier = value
		if(optionID == "bellySizeDependsOnLitterSize"):
			bellySizeDependsOnLitterSize = value
		if(optionID == "bellyMaxSizeModifier"):
			bellyMaxSizeModifier = value
		if(optionID == "optimizeChilds"):
			optimizeChilds = value
		if(optionID == "maxKeepPCKids"):
			maxKeepPCKids = value
		if(optionID == "maxKeepNPCKids"):
			maxKeepNPCKids = value
		if(optionID == "bigEggsGrowthMult"):
			bigEggsGrowthMult = value
	
	if categoryID == "difficulty":
		if optionID == "hardStruggleEnabled":
			hardStruggleEnabled = value
		if optionID == "smartLockRarity":
			smartLockRarity = value
		if optionID == "overstimulationEnabled":
			overstimulationEnabled = value
		if optionID == "savingInDungeons":
			savingInDungeons = value
	
	if(categoryID == "layout"):
		if(optionID == "blockCatcherPanelHeight"):
			blockCatcherPanelHeight = value
		if(optionID == "uiLayout"):
			uiLayout = value
			applySettingsEffect()
		if(optionID == "shouldScaleUI"):
			shouldScaleUI = value
			applySettingsEffect()
		if(optionID == "uiScaleMultiplier"):
			uiScaleMultiplier = value
			applySettingsEffect()
		if(optionID == "fontSize"):
			fontSize = value
		if(optionID == "uiButtonSize"):
			uiButtonSize = value
		if(optionID == "inventoryIconsSize"):
			inventoryIconsSize = value
	
	if(categoryID == "other"):
		if(optionID == "webTextInputFallback"):
			webTextInputFallback = value
		if(optionID == "fetchLatestRelease"):
			fetchNewRelease = value
		if(optionID == "showSpeakerName"):
			showSpeakerName = value
		if(optionID == "showShortcuts"):
			showShortcuts = value
		if(optionID == "measurementUnits"):
			measurementUnits = value
		if(optionID == "requireDoubleTapOnMobile"):
			requireDoubleTapOnMobile = value
		if(optionID == "showCharacterArt"):
			showCharacterArt = value
		if(optionID == "showSceneArt"):
			showSceneArt = value
		if(optionID == "showSceneCreator"):
			showSceneCreator = value
		if(optionID == "showMapArt"):
			showMapArt = value
		if(optionID == "developerCommentary"):
			developerCommentary = value
		
	if(categoryID == "render"):
		if(optionID == "renderer"):
			myProjectSettings.setDriverName(value)
			myProjectSettings.save()
		if(optionID == "softwareSkinning"):
			myProjectSettings.setForceSoftwareSkinning(value)
			myProjectSettings.save()
		if(optionID == "depthPrepass"):
			myProjectSettings.depthPrepass = value
			myProjectSettings.save()
		if(optionID == "advancedShadersEnabled"):
			advancedShadersEnabled = value
		if(optionID == "visibleWritings"):
			visibleWritings = value
		if(optionID == "chainsEnabled"):
			chainsEnabled = value
			
	if(categoryID == "debug"):
		if(optionID == "debugPanel"):
			debugPanel = value
	
	if(categoryID == "rollback"):
		if(optionID == "rollbackEnabled"):
			rollbackEnabled = value
		if(optionID == "rollbackThread"):
			rollbackThread = value
		if(optionID == "rollbackSlots"):
			rollbackSlots = Util.maxi(value, 1)
		if(optionID == "rollbackSaveEvery"):
			rollbackSaveEvery = Util.maxi(value, 1)
			
	if(categoryID == "enabledContent"):
		enabledContent[optionID] = value
	print("SETTING "+categoryID+":"+optionID+" TO "+str(value))

func applySettingsEffect():
	checkScreenOrientation()
	applyUIScale()
	
	OS.window_fullscreen = fullscreen
	Engine.target_fps = fpsLimit
	if(fpsLimit == 0):
		OS.vsync_enabled = true
	elif(fpsLimit < 30 || fpsLimit > 999):
		OS.vsync_enabled = false
	else:
		OS.vsync_enabled = true
	
	emit_signal("onLayoutChange")
	
func applyUIScale():
	var idealSize := Vector2(1280,720) if currentScreenOrientation == SCREEN_HORIZONTAL else Vector2(720, 1280)
	
	if(shouldScaleUI):
		get_tree().set_screen_stretch(SceneTree.STRETCH_MODE_2D,SceneTree.STRETCH_ASPECT_EXPAND,idealSize, uiScaleMultiplier)
	else:
		get_tree().set_screen_stretch(SceneTree.STRETCH_MODE_DISABLED,SceneTree.STRETCH_ASPECT_EXPAND,idealSize)

func getUILayoutRaw() -> int:
	return uiLayout

func getUILayoutFinal() -> int:
	if(uiLayout == LAYOUT_AUTO):
		if(OS.has_feature("mobile") || OS.has_feature("web_android") || OS.has_feature("web_ios")):
			return LAYOUT_TOUCH_HORIZONTAL
		return LAYOUT_NORMAL
	return uiLayout

func onSceneChange():
	checkScreenOrientation()

func setSupportsVertical(_supportsVertical:bool):
	currentSupportsVertical = _supportsVertical
	checkScreenOrientation()

func getCurrentScreenOrientation() -> int:
	return currentScreenOrientation

func isVerticalOrientation() -> bool:
	return currentScreenOrientation == SCREEN_VERTICAL

func isTouchFriendlyUI() -> bool:
	var theFinalLayout:int = getUILayoutFinal()
	return theFinalLayout == LAYOUT_TOUCH_HORIZONTAL || theFinalLayout == LAYOUT_TOUCH_VERTICAL

func checkScreenOrientation():
	var finalLayout:int = getUILayoutFinal()
	var newOrientation:int = 0
	
	if(finalLayout == LAYOUT_TOUCH_VERTICAL && currentSupportsVertical):
		newOrientation = SCREEN_VERTICAL
	else:
		newOrientation = SCREEN_HORIZONTAL
	
	if(newOrientation != currentScreenOrientation):
		var _oldOr:int = currentScreenOrientation
		
		currentScreenOrientation = newOrientation
		
		if(currentScreenOrientation == SCREEN_HORIZONTAL):
			OS.screen_orientation = OS.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
		else:
			OS.screen_orientation = OS.SCREEN_ORIENTATION_SENSOR_PORTRAIT
		
		applyUIScale()
		
		# Only do this on desktop
#		var screenSize:Vector2 = OS.get_screen_size()-Vector2(0.0, 100.0)
#		var newSize:Vector2 = Vector2(OS.window_size.y, OS.window_size.x)
#		#print(newSize)
#		if(newSize.x > screenSize.x):
#			var howMuchScale:float = newSize.x / screenSize.x
#			newSize.x /= howMuchScale
#			newSize.y /= howMuchScale
#		if(newSize.y > screenSize.y):
#			var howMuchScale:float = newSize.y / screenSize.y
#			newSize.x /= howMuchScale
#			newSize.y /= howMuchScale
#		#print(newSize)
#
#		OS.window_size = newSize
		
		#if(get_tree().root && get_tree().root.has_method("onScreenOrientationChange")):
		#	get_tree().root.onScreenOrientationChange(oldOr, newOrientation)
		emit_signal("onScreenOrientationChange")

func isUILayoutRightHanded() -> bool:
	return uiLayoutRightHanded

func toggleUILayoutRightHanded():
	uiLayoutRightHanded = !uiLayoutRightHanded
	saveToFile()

func shouldSoloDollLookRight() -> bool:
	if(getUILayoutFinal() == LAYOUT_TOUCH_HORIZONTAL && uiLayoutRightHanded && GM.ui):
		return true
	return false

func saveData():
	var data = {
		"optionsVersion": 1,
		"enabledContent": enabledContent,
		"fpsLimit": fpsLimit,
		"fetchNewRelease": fetchNewRelease,
		"menstrualCycleLengthDays": menstrualCycleLengthDays,
		"eggCellLifespanHours": eggCellLifespanHours,
		"bigEggsGrowthMult": bigEggsGrowthMult,
		"playerPregnancyTimeDays": playerPregnancyTimeDays,
		"npcPregnancyTimeDays": npcPregnancyTimeDays,
		"impregnationChanceModifier": impregnationChanceModifier,
		"bellySizeDependsOnLitterSize": bellySizeDependsOnLitterSize,
		"bellyMaxSizeModifier": bellyMaxSizeModifier,
		"optimizeChilds": optimizeChilds,
		"maxKeepPCKids": maxKeepPCKids,
		"maxKeepNPCKids": maxKeepNPCKids,
		"hardStruggleEnabled": hardStruggleEnabled,
		"smartLockRarity": smartLockRarity,
		"overstimulationEnabled": overstimulationEnabled,
		"savingInDungeons": savingInDungeons,
		"uiLayout": uiLayout,
		"uiLayoutRightHanded": uiLayoutRightHanded,
		"shouldScaleUI": shouldScaleUI,
		"uiScaleMultiplier": uiScaleMultiplier,
		"uiButtonSize": uiButtonSize,
		"showSpeakerName": showSpeakerName,
		"fontSize": fontSize,
		"showShortcuts": showShortcuts,
		"measurementUnits": measurementUnits,
		"requireDoubleTapOnMobile": requireDoubleTapOnMobile,
		"debugPanel": debugPanel,
		"imagePackOrder": imagePackOrder,
		"showCharacterArt": showCharacterArt,
		"showSceneArt": showSceneArt,
		"showSceneCreator": showSceneCreator,
		"showMapArt": showMapArt,
		"rollbackEnabled": rollbackEnabled,
		"rollbackThread": rollbackThread,
		"rollbackSlots": rollbackSlots,
		"rollbackSaveEvery": rollbackSaveEvery,
		"showModdedLauncher": showModdedLauncher,
		"developerCommentary": developerCommentary,
		"jigglePhysicsBreastsEnabled": jigglePhysicsBreastsEnabled,
		"jigglePhysicsBellyEnabled": jigglePhysicsBellyEnabled,
		"jigglePhysicsButtEnabled": jigglePhysicsButtEnabled,
		"jigglePhysicsGlobalModifier": jigglePhysicsGlobalModifier,
		"advancedShadersEnabled": advancedShadersEnabled,
		"chainsEnabled": chainsEnabled,
		"autosaveEnabled": autosaveEnabled,
		"inventoryIconsSize": inventoryIconsSize,
		"genderNamesOverrides": genderNamesOverrides,
		"cumEnabled": cumEnabled,
		"cumDependsOnBallsSize": cumDependsOnBallsSize,
		"cumIntensityMult": cumIntensityMult,
		"visibleWritings": visibleWritings,
		"sandboxPawnCount": sandboxPawnCount,
		"sandboxBreeding": sandboxBreeding,
		"sandboxNpcLeveling": sandboxNpcLeveling,
		"sandboxSeeChances": sandboxSeeChances,
		"blockCatcherPanelHeight": blockCatcherPanelHeight,
		"webTextInputFallback": webTextInputFallback,
		"fullscreen": fullscreen,
		"profilerEnabled": profilerEnabled,
		"androidSaveFolder": androidSaveFolder,
	}
	
	return data

func loadData(data):
	enabledContent = loadVar(data, "enabledContent", {})
	fetchNewRelease = loadVar(data, "fetchNewRelease", true)
	fpsLimit = loadVar(data, "fpsLimit", 0)
	menstrualCycleLengthDays = loadVar(data, "menstrualCycleLengthDays", 7)
	eggCellLifespanHours = loadVar(data, "eggCellLifespanHours", 48)
	bigEggsGrowthMult = loadVar(data, "bigEggsGrowthMult", 2.0)
	playerPregnancyTimeDays = loadVar(data, "playerPregnancyTimeDays", 5)
	npcPregnancyTimeDays = loadVar(data, "npcPregnancyTimeDays", 5)
	impregnationChanceModifier = loadVar(data, "impregnationChanceModifier", 100)
	bellySizeDependsOnLitterSize = loadVar(data, "bellySizeDependsOnLitterSize", false)
	bellyMaxSizeModifier = loadVar(data, "bellyMaxSizeModifier", 1.0)
	optimizeChilds = loadVar(data, "optimizeChilds", false)
	maxKeepPCKids = loadVar(data, "maxKeepPCKids", 50)
	maxKeepNPCKids = loadVar(data, "maxKeepNPCKids", 30)
	hardStruggleEnabled = loadVar(data, "hardStruggleEnabled", false)
	smartLockRarity = loadVar(data, "smartLockRarity", "normal")
	overstimulationEnabled = loadVar(data, "overstimulationEnabled", true)
	savingInDungeons = loadVar(data, "savingInDungeons", false)
	uiLayout = loadVar(data, "uiLayout", LAYOUT_AUTO)
	uiLayoutRightHanded = loadVar(data, "uiLayoutRightHanded", true)
	shouldScaleUI = loadVar(data, "shouldScaleUI", true)
	uiScaleMultiplier = loadVar(data, "uiScaleMultiplier", 1.0)
	uiButtonSize = loadVar(data, "uiButtonSize", 0)
	showSpeakerName = loadVar(data, "showSpeakerName", true)
	fontSize = loadVar(data, "fontSize", "normal")
	showShortcuts = loadVar(data, "showShortcuts", true)
	measurementUnits = loadVar(data, "measurementUnits", "metric")
	requireDoubleTapOnMobile = loadVar(data, "requireDoubleTapOnMobile", false)
	debugPanel = loadVar(data, "debugPanel", false)
	imagePackOrder = loadVar(data, "imagePackOrder", [])
	showCharacterArt = loadVar(data, "showCharacterArt", true)
	showSceneArt = loadVar(data, "showSceneArt", true)
	showSceneCreator = loadVar(data, "showSceneCreator", true)
	showMapArt = loadVar(data, "showMapArt", false)
	rollbackEnabled = loadVar(data, "rollbackEnabled", false)
	rollbackThread = loadVar(data, "rollbackThread", true)
	rollbackSlots = loadVar(data, "rollbackSlots", 5)
	rollbackSaveEvery = loadVar(data, "rollbackSaveEvery", 1)
	showModdedLauncher = loadVar(data, "showModdedLauncher", false)
	developerCommentary = loadVar(data, "developerCommentary", false)
	jigglePhysicsBreastsEnabled = loadVar(data, "jigglePhysicsBreastsEnabled", true)
	jigglePhysicsBellyEnabled = loadVar(data, "jigglePhysicsBellyEnabled", true)
	jigglePhysicsButtEnabled = loadVar(data, "jigglePhysicsButtEnabled", true)
	jigglePhysicsGlobalModifier = loadVar(data, "jigglePhysicsGlobalModifier", 1.0)
	advancedShadersEnabled = loadVar(data, "advancedShadersEnabled", true)
	chainsEnabled = loadVar(data, "chainsEnabled", true)
	autosaveEnabled = loadVar(data, "autosaveEnabled", true)
	inventoryIconsSize = loadVar(data, "inventoryIconsSize", "small")
	genderNamesOverrides = loadVar(data, "genderNamesOverrides", {})
	for theOldGender in NpcGender.GENDER_FIXES:
		fixGender(genderNamesOverrides, theOldGender, NpcGender.GENDER_FIXES[theOldGender])
	cumEnabled = loadVar(data, "cumEnabled", true)
	cumDependsOnBallsSize = loadVar(data, "cumDependsOnBallsSize", true)
	cumIntensityMult = loadVar(data, "cumIntensityMult", 1.0)
	visibleWritings = loadVar(data, "visibleWritings", true)
	sandboxPawnCount = loadVar(data, "sandboxPawnCount", 30)
	sandboxBreeding = loadVar(data, "sandboxBreeding", "rare")
	sandboxNpcLeveling = loadVar(data, "sandboxNpcLeveling", 1.0)
	sandboxSeeChances = loadVar(data, "sandboxSeeChances", true)
	blockCatcherPanelHeight = loadVar(data, "blockCatcherPanelHeight", 16)
	webTextInputFallback = loadVar(data, "webTextInputFallback", false)
	fullscreen = loadVar(data, "fullscreen", false)
	profilerEnabled = loadVar(data, "profilerEnabled", false)
	androidSaveFolder = loadVar(data, "androidSaveFolder", ANDROID_SAVE_FOLDER_DOCUMENTS if data.has("showModdedLauncher") else ANDROID_SAVE_FOLDER_DOWNLOADS)

func fixGender(_overrides:Dictionary, _old:String, _new:String):
	if(_overrides.has(_old)):
		_overrides[_new] = _overrides[_old]
		_overrides.erase(_old)

func saveToFile():
	var saveData = saveData()
	var save_game = File.new()
	save_game.open(optionsFilepath, File.WRITE)
	
	save_game.store_line(JSON.print(saveData, "\t", true))
	
	save_game.close()

func loadFromFile():
	var save_game = File.new()
	if not save_game.file_exists(optionsFilepath):
		print("GlobalOptions: No saved options found, default values will be used")
		return
	
	save_game.open(optionsFilepath, File.READ)
	#var saveData = parse_json(save_game.get_as_text())
	var jsonResult = JSON.parse(save_game.get_as_text())
	if(jsonResult.error != OK):
		Log.printerr("GlobalOptions: Error while loading the options file, the file is not a valid json")
		return
	
	var saveData = jsonResult.result
	loadData(saveData)
	save_game.close()

func loadVar(data: Dictionary, key, nullvalue = null):
	if(!data.has(key)):
		Log.printerr("Warning: Options file doesn't have key "+key+". Using "+str(nullvalue)+" as default value. File: "+Util.getStackFunction())
		return nullvalue
		
	if(nullvalue != null && typeof(data[key]) != typeof(nullvalue) && !(typeof(data[key]) == TYPE_REAL && typeof(nullvalue) == TYPE_INT)):
		Log.printerr("Warning: value mismatch when loading an options file. Key '"+key+"' has type "+Util.variantTypeToString(typeof(data[key]))+" and default value has type "+Util.variantTypeToString(typeof(nullvalue))+". Is that an error? "+Util.getStackFunction())
		
	if(data[key] == null && nullvalue != null):
		Log.printerr("Warning: loaded value is null while the default value isn't. Is that correct? "+Util.getStackFunction())
		
	return data[key]

func resetRenderSettings():
	myProjectSettings.resetToDefault()

func checkImagePackOrder(imagePacks):
	var newImagePackOrder = []
	
	for imagePackID in imagePackOrder:
		if (imagePacks.has(imagePackID)):
			newImagePackOrder.append(imagePackID)
	
	for imagePackID in imagePacks:
		if(!newImagePackOrder.has(imagePackID)):
			newImagePackOrder.push_front(imagePackID)
	
	imagePackOrder = newImagePackOrder
	#print("checkImagePackOrder DONE ",imagePackOrder)

func getImagePackOrder():
	return imagePackOrder

func isFullscreen() -> bool:
	return fullscreen

func shouldProfile() -> bool:
	return profilerEnabled

func shouldUseFallbackTextInputs() -> bool:
	return webTextInputFallback

func _process(_delta:float):
	if(Input.is_action_just_pressed("window_fullscreen")):
		OS.window_fullscreen = !OS.window_fullscreen
		fullscreen = OS.window_fullscreen
		saveToFile()

func toggleShouldProfile():
	profilerEnabled = !profilerEnabled
	GM.createProfiler()
	saveToFile()

func _ready() -> void:
	get_viewport().connect("gui_focus_changed", self, "_on_focus_changed")

func _on_focus_changed(control:Control) -> void:
	if(!OPTIONS.shouldUseFallbackTextInputs()):
		return
	if control == null || !is_instance_valid(control):
		return
	if((control is LineEdit) || (control is TextEdit)):
		if(!OS.has_feature('JavaScript')):
			return
		control.text = JavaScript.eval("""window.prompt('Please Input Text')""")
		control.release_focus()

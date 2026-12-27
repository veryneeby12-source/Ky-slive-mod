package backend;

import flixel.util.FlxSave;
import flixel.input.keyboard.FlxKey;
import flixel.input.gamepad.FlxGamepadInputID;

import states.InitState;

// Add a variable here and it will get automatically saved
@:structInit class SaveVariables {
	// Mobile and Mobile Controls Releated
	public var extraHints:String = "NONE"; // hitbox extra hint option
	public var hitbox2:Bool = false; // hitbox extra button position option
	public var dynamicColors:Bool = false; // yes cause its cool -Karim
	public var controlsAlpha:Float = 0.5;
	public var screensaver:Bool = false;
	public var wideScreen:Bool = false;
	#if android
	public var storageType:String = "EXTERNAL";
	#end
	public var hitboxType:String = 'Hidden';

	// Game Renderer Settings
	public var ffmpegMode:Bool = false;
	public var gcRate:Int = 0;
	public var gcMain:Bool = false;
	public var targetFPS:Float = 60;
	public var unlockFPS:Bool = false;
	public var lossless:Bool = false;
	public var quality:Int = 80;
	public var encodeMode:String = 'VBR';
	public var bitrate:Float = 8.0;
	public var constantQuality:Int = 20;
	public var codec:String = 'H.264';
	public var preshot:Bool = false;
	public var previewRender:Bool = false;

	// Optimize Settings
	public var turboMode:String = 'Off';
	public var autoNoteLimit:String = 'Off';
	public var hideStage:Bool = false;
	public var spawnDistance:Int = 100;
	public var turboBackup:Map<String, Dynamic> = []; // settingan asli sebelum Turbo
	public var openDoor:String = "!";
	public var showNotes:Bool = true;
	public var showAfter:Bool = false;
	public var keepNotes:Bool = false;
	public var sortNotes:String = "After Note Finalized";
	public var fastSort:Bool = true;
	public var betterRecycle:Bool = true;
	public var limitNotes:Int = 0;
	public var cacheNotes:Int = 0;
	public var hideOverlapped:Float = 0;
	public var processFirst:Bool = true;
	public var skipSpawnNote:Bool = true;
	public var breakTimeLimit:Bool = true;
	public var optimizeSpawnNote:Bool = true;
	public var noteHitPreEvent:Bool = false;
	public var noteHitEvent:Bool = false;
	public var noteHitStage:Bool = false;
	public var skipNoteEvent:Bool = false;
	public var spawnNoteEvent:Bool = false;
	public var disableGC:Bool = true;

	// Graphic Settings
	public var lowQuality:Bool = true;
	public var antialiasing:Bool = false;
	public var shaders:Bool = false;
	public var swapGlitchWiggle:Bool = false;
	public var noteShaders:Bool = false;
	public var cacheOnGPU:Bool = true; //From Stilic (I think he hates us actually)
	public var vsync:Bool = false;
	public var framerate:Int = 60;

	public var favSongIds:Array<String> = [];
	public var lastFreeplayMod:String = '||bf';

	// Visuals Settings
	public var noteSkin:String = 'HRK_Classic';
	public var splashSkin:String = 'None';
	public var splashAlpha:Float = 0;
	public var splashCount:Int = 0;
	public var holdSkin:String = 'None';
	public var holdSplashAlpha:Float = 0;
	public var splashOpponent:Bool = false;
	public var strumAnim:Bool = false;
	public var holdAnim:Bool = false;
	public var hideHud:Bool = false;
	public var numberFormat:Bool = true;
	public var showInfoType:String = "None";
	public var timeBarType:String = 'Time Elapsed';
	public var timeBarStyle:String = 'Vanilla';
	public var healthBarStyle:String = 'Vanilla';
	public var scoreStyle:String = 'Psych Engine';
	public var showMS:Bool = false;
	public var showVisualizer:Bool = true;
	public var showDebugHUD:Bool = false;
	public var showTimingGraph:Bool = true;
	public var streamSongs:Bool = false;
	public var ezSpam:Bool = false;
	public var flashing:Bool = false;
	public var camZooms:Bool = false;
	public var scoreZoom:Bool = false;
	public var healthBarAlpha:Float = 1;
	public var iconBopType:String = 'HRK Style';
	public var iconStrength:Bool = true;
	public var showFPS:Bool = true;
	public var showMemory:Bool = true;
	public var showPeakMemory:Bool = true;
	public var showOS:Bool = true;
	public var fpsRate:Int = 60;
	public var pauseMusic:String = 'None';
	public var discordRPC:Bool = true;
	public var timePrec:Int = 0;
	public var showRating:Bool = false;
	public var showComboNum:Bool = false;
	public var showCombo:Bool = false;
	public var comboStacking:Bool = false;
	public var changeNotes:Bool = true;

	// Gameplay Settings
	public var downScroll:Bool = false;
	public var middleScroll:Bool = false;
	public var opponentStrums:Bool = true;
	public var overHealth:Bool = true;
	public var healthDrain:Bool = true;
	public var drainAccuracy:Int = 0;
	public var updateStepLimit:Int = 0;
	public var ghostTapping:Bool = true;
	public var skipGhostNotes:Bool = true;
	public var ghostRange:Float = 0.05;
	public var autoPause:Bool = false;
	public var checkForUpdates:Bool = false;
	public var noReset:Bool = true;
	public var nanoPosition:Bool = true;
	public var syncThreshold:Int = 50;
	public var randomText:Bool = true;
	public var randomChance:Float = 1;
	public var bgmVolume:Float = 1;
	public var sfxVolume:Float = 1;
	public var hitsoundVolume:Float = 0;
	public var vibrating:Bool = true;
	public var ratingOffset:Int = 0;
	public var sickWindow:Int = 45;
	public var goodWindow:Int = 90;
	public var badWindow:Int = 135;
	public var safeFrames:Float = 10;
	public var f11Shortcut:Bool = false;
	public var cacheOnCPU:Bool = true;

	// V-Slice Settings
	public var strictLoadingScreen:Bool = true;
	public var vsliceMobileControls:Bool = false;
	public var vsliceFreeplayColors:Bool = false;
	public var vsliceResults:Bool = false;
	public var vsliceSpecialCards:Bool = false;
	public var vsliceSongPosition:Bool = false;
	public var vsliceSmoothBar:Bool = false;
	public var vsliceSmoothNess:Float = 0.25;
	public var vsliceLoadInstAll:Bool = false;
	public var vsliceBotPlayPlace:String = "Time Bar";
	public var loggingType:String = 'Console';
	public var vsliceLegacyBar:Bool = false;
	public var vsliceSystemCursor:Bool = true;
	public var vsliceNaughtyness:Bool = false;
	public var vsliceForceNewTag:Bool = false;
	public var hideBaseSongs:Bool = false;

	// Export & Import JSON Options
	public var doExport:Bool = true;
	public var doImport:Bool = false;
	public var formatJS:Bool = true;
	public var clipboard:Bool = false;

	public var noteOffset:Int = 0;
	public var arrowRGB:Array<Array<FlxColor>> = [
		[0xFFC24B99, 0xFFFFFFFF, 0xFF3C1F56],
		[0xFF00FFFF, 0xFFFFFFFF, 0xFF1542B7],
		[0xFF12FA05, 0xFFFFFFFF, 0xFF0A4447],
		[0xFFF9393F, 0xFFFFFFFF, 0xFF651038]];
	public var arrowRGBPixel:Array<Array<FlxColor>> = [
		[0xFFE276FF, 0xFFFFF9FF, 0xFF60008D],
		[0xFF3DCAFF, 0xFFF4FFFF, 0xFF003060],
		[0xFF71E300, 0xFFF6FFE6, 0xFF003100],
		[0xFFFF884E, 0xFFFFFAF5, 0xFF6C0000]];

	public var gameplaySettings:Map<String, Dynamic> = [
		'scrollspeed' => 1.0,
		'scrolltype' => 'multiplicative', 
		// anyone reading this, amod is multiplicative speed mod, cmod is constant speed mod, and xmod is bpm based speed mod.
		// an amod example would be chartSpeed * multiplier
		// cmod would just be constantSpeed = chartSpeed
		// and xmod basically works by basing the speed on the bpm.
		// iirc (beatsPerSecond * (conductorToNoteDifference / 1000)) * noteSize (110 or something like that depending on it, prolly just use note.height)
		// bps is calculated by bpm / 60
		// oh yeah and you'd have to actually convert the difference to seconds which I already do, because this is based on beats and stuff. but it should work
		// just fine. but I wont implement it because I don't know how you handle sustains and other stuff like that.
		// oh yeah when you calculate the bps divide it by the songSpeed or rate because it wont scroll correctly when speeds exist.
		// -kade
		'songspeed' => 1.0,
		'healthgain' => 1.0,
		'healthloss' => 1.0,
		'instakill' => false,
		'instacrash' => false,
		'practice' => false,
		'botplay' => true,
		'botplaytype' => 'normal',
		'macromode' => 'off',
		'playmode' => 'normal',
		'opponentplay' => false
	];

	public var comboOffset:Array<Int> = [0, 0, 0, 0, 0, 0];
	public var loadingScreen:Bool = true;
	public var language:String = 'en-US';
	public var neverShowUpdate:Bool = false;

	public var dummy:Bool = false;
}

class ClientPrefs {
	public static var data:SaveVariables = {};
	public static var defaultData:SaveVariables = {};

	//Every key has two binds, add your key bind down here and then add your control on options/ControlsSubState.hx and Controls.hx
	public static var keyBinds:Map<String, Array<FlxKey>> = [
		//Key Bind, Name for ControlsSubState
		'note_up'		=> [W, UP],
		'note_left'		=> [A, LEFT],
		'note_down'		=> [S, DOWN],
		'note_right'	=> [D, RIGHT],
		
		'ui_up'			=> [W, UP],
		'ui_left'		=> [A, LEFT],
		'ui_down'		=> [S, DOWN],
		'ui_right'		=> [D, RIGHT],
		
		'favorite'		=> [F],
		'bar_left'		=> [Q],
		'bar_right'		=> [E],
		'char_select'	=> [TAB],

		'accept'		=> [SPACE, ENTER],
		'back'			=> [BACKSPACE, ESCAPE],
		'pause'			=> [ENTER, ESCAPE],
		'screenshot'    => [F3],
		'reset'			=> [R],
		
		'volume_mute'	=> [ZERO],
		'volume_up'		=> [NUMPADPLUS, PLUS],
		'volume_down'	=> [NUMPADMINUS, MINUS],
		
		'debug_1'		=> [SEVEN],
		'debug_2'		=> [EIGHT]
	];
	public static var gamepadBinds:Map<String, Array<FlxGamepadInputID>> = [
		'note_up'		=> [DPAD_UP, Y],
		'note_left'		=> [DPAD_LEFT, X],
		'note_down'		=> [DPAD_DOWN, A],
		'note_right'	=> [DPAD_RIGHT, B],
		
		'ui_up'			=> [DPAD_UP, LEFT_STICK_DIGITAL_UP],
		'ui_left'		=> [DPAD_LEFT, LEFT_STICK_DIGITAL_LEFT],
		'ui_down'		=> [DPAD_DOWN, LEFT_STICK_DIGITAL_DOWN],
		'ui_right'		=> [DPAD_RIGHT, LEFT_STICK_DIGITAL_RIGHT],
		
		'favorite'		=> [],
		'bar_left'		=> [],
		'bar_right'		=> [],
		'char_select'		=> [],

		'accept'		=> [A, START],
		'back'			=> [B],
		'pause'			=> [START],
		'screenshot'    => [],
		'reset'			=> [BACK]
	];
	public static var mobileBinds:Map<String, Array<MobileInputID>> = [
		'note_up'		=> [HITBOX_UP],
		'note_left'		=> [HITBOX_LEFT],
		'note_down'		=> [HITBOX_DOWN],
		'note_right'	=> [HITBOX_RIGHT],

		'ui_up'			=> [UP],
		'ui_left'		=> [LEFT],
		'ui_down'		=> [DOWN],
		'ui_right'		=> [RIGHT],

		'favorite'		=> [F],
		'bar_left'		=> [NONE],
		'bar_right'		=> [NONE],

		'accept'		=> [A],
		'back'			=> [B],
		'pause'			=> [P],
		'screenshot'    => [NONE],
		'reset'			=> [NONE]
	];
	public static var defaultMobileBinds:Map<String, Array<MobileInputID>> = null;
	public static var defaultKeys:Map<String, Array<FlxKey>> = null;
	public static var defaultButtons:Map<String, Array<FlxGamepadInputID>> = null;

	public static function resetKeys(controller:Null<Bool> = null) //Null = both, False = Keyboard, True = Controller
	{
		if(controller != true)
			for (key in keyBinds.keys())
				if(defaultKeys.exists(key))
					keyBinds.set(key, defaultKeys.get(key).copy());

		if(controller != false)
			for (button in gamepadBinds.keys())
				if(defaultButtons.exists(button))
					gamepadBinds.set(button, defaultButtons.get(button).copy());
	}

	public static function clearInvalidKeys(key:String)
	{
		var keyBind:Array<FlxKey> = keyBinds.get(key);
		var gamepadBind:Array<FlxGamepadInputID> = gamepadBinds.get(key);
		var mobileBind:Array<MobileInputID> = mobileBinds.get(key);
		while(keyBind != null && keyBind.contains(NONE)) keyBind.remove(NONE);
		while(gamepadBind != null && gamepadBind.contains(NONE)) gamepadBind.remove(NONE);
		while(mobileBind != null && mobileBind.contains(NONE)) mobileBind.remove(NONE);
	}

	public static function loadDefaultKeys()
	{
		defaultKeys = keyBinds.copy();
		defaultButtons = gamepadBinds.copy();
		defaultMobileBinds = mobileBinds.copy();
	}

	// Preset for normal play: visual effects only, gameplay/note skipping is untouched
	public static function applyTurbo() {
		// Restore the original settings first so switching levels does not stack
		for (key => value in data.turboBackup)
			Reflect.setField(data, key, value);
		data.turboBackup = new Map<String, Dynamic>();

		if (data.turboMode == 'Off') return;

		var preset:Map<String, Dynamic> = [
			'shaders' => false,
			'splashOpponent' => false,
			'holdSplashAlpha' => 0.0,
			'comboStacking' => false,
			'scoreZoom' => false
		];
		if (data.turboMode == 'Gila' || data.turboMode == 'Brutal') {
			preset.set('lowQuality', true);
			preset.set('antialiasing', false);
			preset.set('splashAlpha', 0.0);
			preset.set('camZooms', false);
			preset.set('showRating', false);
			preset.set('showComboNum', false);
		}
		if (data.turboMode == 'Brutal') {
			preset.set('noteShaders', false);
			preset.set('strumAnim', false);
			preset.set('holdAnim', false);
			preset.set('showCombo', false);
			preset.set('flashing', false);
			preset.set('cacheOnGPU', true);
		}
		for (key => value in preset) {
			data.turboBackup.set(key, Reflect.field(data, key));
			Reflect.setField(data, key, value);
		}
	}

	public static function saveSettings() {
		for (key in Reflect.fields(data))
			Reflect.setField(FlxG.save.data, key, Reflect.field(data, key));

		#if ACHIEVEMENTS_ALLOWED Achievements.save(); #end
		FlxG.save.flush();

		//Placing this in a separate save so that it can be manually deleted without removing your Score and stuff
		var save:FlxSave = new FlxSave();
		save.bind('controls_v3', CoolUtil.getSavePath());
		save.data.keyboard = keyBinds;
		save.data.gamepad = gamepadBinds;
		save.data.mobile = mobileBinds;
		save.flush();
		FlxG.log.add("Settings saved!");
	}

	public static function loadPrefs() {
		#if ACHIEVEMENTS_ALLOWED Achievements.load(); #end

		for (key in Reflect.fields(data))
			if (key != 'gameplaySettings' && Reflect.hasField(FlxG.save.data, key))
				Reflect.setField(data, key, Reflect.field(FlxG.save.data, key));
		
		if(Main.fpsVar != null)
			Main.fpsVar.visible = data.showFPS;

		#if (!html5 && !switch)
		FlxG.autoPause = ClientPrefs.data.autoPause;

		#end

		if(data.framerate > FlxG.drawFramerate)
		{
			FlxG.updateFramerate = data.framerate;
			FlxG.drawFramerate = data.framerate;
		}
		else
		{
			FlxG.drawFramerate = data.framerate;
			FlxG.updateFramerate = data.framerate;
		}

		if(FlxG.save.data.gameplaySettings != null)
		{
			var savedMap:Map<String, Dynamic> = FlxG.save.data.gameplaySettings;
			for (name => value in savedMap)
				data.gameplaySettings.set(name, value);
		}
		
		// flixel automatically saves your volume!
		if(FlxG.save.data.volume != null)
			FlxG.sound.volume = FlxG.save.data.volume;
		if (FlxG.save.data.mute != null)
			FlxG.sound.muted = FlxG.save.data.mute;

		#if DISCORD_ALLOWED DiscordClient.check(); #end

		// controls on a separate save file
		var save:FlxSave = new FlxSave();
		save.bind('controls_v3', CoolUtil.getSavePath(),(rawSave,error) ->{
			trace("Couldn't load controls. Discarding..");
			return {};
		});
		if(save != null)
		{
			if(save.data.keyboard != null)
			{
				var loadedControls:Map<String, Array<FlxKey>> = save.data.keyboard;
				for (control => keys in loadedControls)
					if(keyBinds.exists(control)) keyBinds.set(control, keys);
			}
			if(save.data.gamepad != null)
			{
				var loadedControls:Map<String, Array<FlxGamepadInputID>> = save.data.gamepad;
				for (control => keys in loadedControls)
					if(gamepadBinds.exists(control)) gamepadBinds.set(control, keys);
			}
			if(save.data.mobile != null) {
					var loadedControls:Map<String, Array<MobileInputID>> = save.data.mobile;
					for (control => keys in loadedControls)
						if(mobileBinds.exists(control)) mobileBinds.set(control, keys);
			}
			reloadVolumeKeys();
		}
	}

	inline public static function getGameplaySetting(name:String, defaultValue:Dynamic = null, ?customDefaultValue:Bool = false):Dynamic
	{
		if(!customDefaultValue) defaultValue = defaultData.gameplaySettings.get(name);
		return /*PlayState.isStoryMode ? defaultValue : */ (data.gameplaySettings.exists(name) ? data.gameplaySettings.get(name) : defaultValue);
	}

	public static function reloadVolumeKeys()
	{
		InitState.muteKeys = keyBinds.get('volume_mute').copy();
		InitState.volumeDownKeys = keyBinds.get('volume_down').copy();
		InitState.volumeUpKeys = keyBinds.get('volume_up').copy();
		toggleVolumeKeys(true);
	}
	public static function toggleVolumeKeys(?turnOn:Bool = true)
	{
		final emptyArray = [];
		FlxG.sound.muteKeys = (!Controls.instance.mobileC && turnOn) ? InitState.muteKeys : emptyArray;
		FlxG.sound.volumeDownKeys = (!Controls.instance.mobileC && turnOn) ? InitState.volumeDownKeys : emptyArray;
		FlxG.sound.volumeUpKeys = (!Controls.instance.mobileC && turnOn) ? InitState.volumeUpKeys : emptyArray;
	}
}

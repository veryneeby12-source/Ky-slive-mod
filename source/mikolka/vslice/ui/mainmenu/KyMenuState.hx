package mikolka.vslice.ui.mainmenu;

import states.FreeplayState;
import flixel.FlxBasic;
import flixel.effects.FlxFlicker;
import mikolka.vslice.ui.title.TitleState;
#if !LEGACY_PSYCH
#if MODS_ALLOWED
import states.ModsMenuState;
#end
import states.AchievementsMenuState;
import states.CreditsState;
import states.editors.MasterEditorMenu;
#else
import editors.MasterEditorMenu;
#end

// Minimal text menu, shared by desktop (keys/mouse) and phones (tap).
@:access(mikolka.vslice.ui.MainMenuState)
class KyMenuState extends FlxBasic
{
	static inline var ACCENT:Int = 0xFF4DE1C1;
	static inline var IDLE:Int = 0xFFB8BECF;

	public static var curSelected:Int = 0;

	var optionShit:Array<String> = [
		'story_mode',
		'freeplay',
		#if MODS_ALLOWED 'mods', #end
		#if ACHIEVEMENTS_ALLOWED 'awards', #end
		'credits',
		#if !switch 'donate', #end
		'options'
	];

	var host:MainMenuState;
	var items:Array<FlxText> = [];
	var marker:FlxSprite;
	var selectedSomethin:Bool = false;

	public function new(host:MainMenuState)
	{
		super();
		this.host = host;
		host.add(this);

		host.bg.visible = false;
		var back:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF12141D);
		back.scrollFactor.set();
		host.insert(host.members.indexOf(host.bg), back);

		marker = new FlxSprite(56, 0).makeGraphic(8, 44, ACCENT);
		marker.scrollFactor.set();
		host.add(marker);

		for (i in 0...optionShit.length)
		{
			var item:FlxText = new FlxText(80, 90 + i * 76, 0, optionShit[i].split('_').join(' ').toUpperCase(), 40);
			item.setFormat(Paths.font("vcr.ttf"), 40, IDLE, LEFT);
			item.antialiasing = ClientPrefs.data.antialiasing;
			item.scrollFactor.set();
			host.add(item);
			items.push(item);
		}

		#if TOUCH_CONTROLS_ALLOWED
		host.addTouchPad('NONE', 'B_C');
		#end
		#if FLX_MOUSE
		if (!host.controls.mobileC) FlxG.mouse.visible = true;
		#end

		changeItem();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		if (selectedSomethin) return;

		if (host.controls.UI_UP_P) changeItem(-1);
		if (host.controls.UI_DOWN_P) changeItem(1);

		#if FLX_MOUSE
		if (FlxG.mouse.wheel != 0) changeItem(FlxG.mouse.wheel > 0 ? -1 : 1);
		#end

		if (host.controls.BACK)
		{
			leave();
			FlxG.sound.play(Paths.sound('cancelMenu'));
			MusicBeatState.switchState(new TitleState());
			return;
		}

		var tapped:Int = -1;
		for (i in 0...items.length)
		{
			#if FLX_MOUSE
			if (FlxG.mouse.justPressed && FlxG.mouse.overlaps(items[i])) tapped = i;
			#end
			#if FLX_TOUCH
			for (touch in FlxG.touches.justStarted())
				if (touch.overlaps(items[i])) tapped = i;
			#end
		}
		if (tapped >= 0) changeItem(tapped - curSelected);

		if (host.controls.ACCEPT || tapped >= 0)
		{
			confirm();
			return;
		}

		var editorPressed:Bool = #if LEGACY_PSYCH FlxG.keys.anyJustPressed(ClientPrefs.keyBinds.get('debug_1')
			.filter(s -> s != -1)) #else host.controls.justPressed('debug_1') #end;
		#if TOUCH_CONTROLS_ALLOWED
		if (host.touchPad != null && host.touchPad.buttonC.justPressed) editorPressed = true;
		#end
		if (editorPressed)
		{
			leave();
			MusicBeatState.switchState(new MasterEditorMenu());
		}
	}

	function leave()
	{
		selectedSomethin = true;
		#if FLX_MOUSE
		FlxG.mouse.visible = false;
		#end
		FlxTransitionableState.skipNextTransIn = false;
		FlxTransitionableState.skipNextTransOut = false;
	}

	function confirm()
	{
		FlxG.sound.play(Paths.sound('confirmMenu'));
		var choice:String = optionShit[curSelected];
		if (choice == 'donate')
		{
			CoolUtil.browserLoad('https://needlejuicerecords.com/pages/friday-night-funkin');
			return;
		}

		leave();
		FlxFlicker.flicker(items[curSelected], 0.5, 0.06, true, false, function(_)
		{
			switch (choice)
			{
				case 'story_mode':
					MusicBeatState.switchState(new StoryMenuState());
				case 'freeplay':
					MusicBeatState.switchState(new FreeplayState());
				#if MODS_ALLOWED
				case 'mods':
					MusicBeatState.switchState(new ModsMenuState());
				#end
				#if ACHIEVEMENTS_ALLOWED
				case 'awards':
					MusicBeatState.switchState(new AchievementsMenuState());
				#end
				case 'credits':
					MusicBeatState.switchState(new CreditsState());
				case 'options':
					host.goToOptions();
			}
		});
	}

	function changeItem(change:Int = 0)
	{
		if (change != 0) FlxG.sound.play(Paths.sound('scrollMenu')).volume = ClientPrefs.data.sfxVolume;
		curSelected = (curSelected + change + items.length) % items.length;
		for (i in 0...items.length)
			items[i].color = i == curSelected ? ACCENT : IDLE;
		marker.y = items[curSelected].y + (items[curSelected].height - marker.height) / 2;
	}
}

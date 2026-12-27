package substates;

/** Roast report card shown after a song played by the "skill issue" botplay. */
class SkillIssueSubstate extends MusicBeatSubstate
{
	static var ROASTS:Array<String> = [
		"Mending uninstall",
		"Even the menu is disappointed",
		"Your arrows filed a missing person report",
		"Come back when the bot grows thumbs",
		"That was not a song, that was a disaster",
		"Girlfriend went home halfway through",
		"Try the tutorial. Then try it again",
		"The only thing you hit was rock bottom",
		"Scientists are studying how this is possible",
		"Please never do that again"
	];

	var done:Void->Void;
	var wait:Float = 0.8; // so a late tap does not skip the screen

	public function new(misses:Float, cam:FlxCamera, done:Void->Void)
	{
		super();
		this.done = done;

		var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xEE000000);
		add(bg);

		makeText(90, 'SKILL ISSUE REPORT', 40, FlxColor.WHITE);
		var rank = makeText(180, 'F-', 160, 0xFFFF3344);
		makeText(390, 'Notes hit: 0   Misses: ${Std.int(misses)}', 28, FlxColor.WHITE);
		makeText(450, FlxG.random.getObject(ROASTS), 28, 0xFFFFAA00);
		makeText(600, 'Tap / ENTER to continue', 20, 0xFFAAAAAA);

		rank.scale.set(3, 3);
		FlxTween.tween(rank.scale, {x: 1, y: 1}, 0.5, {ease: FlxEase.bounceOut});

		for (obj in members) cast(obj, FlxSprite).scrollFactor.set();
		cameras = [cam];
		FlxG.sound.play(Paths.sound('missnote1'), ClientPrefs.data.sfxVolume);
	}

	function makeText(y:Float, text:String, size:Int, color:FlxColor):FlxText
	{
		var t = new FlxText(0, y, FlxG.width, text, size);
		t.setFormat(Paths.font("vcr.ttf"), size, color, CENTER);
		add(t);
		return t;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		if (wait > 0)
		{
			wait -= elapsed;
			return;
		}
		if (controls.ACCEPT || controls.BACK || FlxG.mouse.justPressed || TouchUtil.justPressed)
		{
			close();
			done();
		}
	}
}

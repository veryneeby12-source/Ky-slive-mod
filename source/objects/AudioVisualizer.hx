package objects;

import mikolka.compatibility.ModsHelper;
#if funkin.vis
import funkin.vis.dsp.SpectralAnalyzer;
#end

/** Music (instrumental) spectrum in the top right corner. */
class AudioVisualizer extends flixel.group.FlxSpriteGroup
{
	static inline var BARS:Int = 40;
	static inline var BAR_W:Int = 5;
	static inline var GAP:Int = 2;
	static inline var MAX_H:Int = 56;

	var bars:Array<FlxSprite> = [];
	#if funkin.vis
	var analyzer:SpectralAnalyzer;
	var source:Dynamic;
	var levels:Array<funkin.vis.dsp.SpectralAnalyzer.Bar>;
	var timer:Float = 0;
	#end

	public function new(x:Float, y:Float)
	{
		super(x, y);
		var w:Int = BARS * (BAR_W + GAP) + 10;
		var bg = new FlxSprite().makeGraphic(w, MAX_H + 10, 0xFF101828);
		bg.alpha = 0.7;
		add(bg);

		for (i in 0...BARS)
		{
			var bar = new FlxSprite(5 + i * (BAR_W + GAP), MAX_H + 5).makeGraphic(1, 1, FlxColor.WHITE);
			bar.color = FlxColor.fromHSB(300 - (i / BARS) * 140, 0.55, 1);
			bar.origin.set(0, 1);
			bar.offset.set(0, 1);
			bar.scale.set(BAR_W, 2);
			bars.push(bar);
			add(bar);
		}
	}

	#if funkin.vis
	override function update(elapsed:Float)
	{
		super.update(elapsed);

		// 30 times per second is enough, avoids waste at high FPS
		timer += elapsed;
		if (timer < 1 / 30) return;
		timer = 0;

		var music = FlxG.sound.music;
		var playing:Bool = false;
		@:privateAccess
		if (music != null && music.playing && music._channel != null) playing = true;

		if (!playing)
		{
			for (bar in bars) bar.scale.y = 2;
			return;
		}

		// the channel changes on every resume/seek, so the analyzer is recreated
		var current:Dynamic = ModsHelper.getSoundChannel(music);
		if (current != source)
		{
			source = current;
			analyzer = new SpectralAnalyzer(ModsHelper.getSoundChannel(music), BARS, 0.1, 40);
			#if !web
			analyzer.fftN = 512;
			#end
		}

		levels = analyzer.getLevels(levels);
		for (i in 0...Std.int(Math.min(bars.length, levels.length)))
			bars[i].scale.y = Math.max(2, Math.min(1, levels[i].value) * MAX_H);
	}
	#end
}

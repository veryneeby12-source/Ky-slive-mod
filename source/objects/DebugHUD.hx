package objects;

import states.PlayState;

/**
 * Built-in debug info, inspired by the DeppyDebug mod (@mynamedeptismok).
 * Just one text object, updated 10x per second to stay lightweight.
 */
@:access(states.PlayState)
@:access(backend.MusicBeatState)
class DebugHUD extends FlxText
{
	static inline var INTERVAL:Float = 0.1;

	var game:PlayState;
	var timer:Float = INTERVAL;
	var frameCount:Int = 0;
	var peak:Float = 0;

	public function new(game:PlayState)
	{
		super(8, 150, 0, "", 14);
		this.game = game;
		setFormat(Paths.font("vcr.ttf"), 14, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		scrollFactor.set();
		active = true;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		timer += elapsed;
		frameCount++;
		if (game.shownCnt > peak) peak = game.shownCnt;
		if (timer < INTERVAL) return;

		var frameMs:Float = timer / frameCount * 1000;
		timer = 0;
		frameCount = 0;

		var pos:Float = Math.max(0, Conductor.songPosition);
		var len:Float = Math.max(1, game.songLength);
		var section = PlayState.SONG.notes[game.curSection];

		text = 'Time: ${time(pos)} / ${time(len)} (${CoolUtil.floorDecimal(Math.min(100, pos / len * 100), 1)}%)\n'
			+ 'BPM: ${Conductor.bpm}\n'
			+ 'Section: ${game.curSection}  Beat: ${game.curBeat}  Step: ${game.curStep}\n'
			+ 'MustHit: ${section != null && section.mustHitSection}\n'
			+ 'ScrollSpeed: ${CoolUtil.floorDecimal(game.songSpeed, 2)}\n'
			+ 'Notes: ${number(game.opCombo)} / ${number(game.combo)}\n'
			+ 'Rendered: ${number(game.shownCnt)} (peak ${number(peak)})\n'
			+ 'Skipped: ${number(game.skipTotalCnt)}\n'
			+ 'FrameTime: ${CoolUtil.floorDecimal(frameMs, 2)} ms\n'
			+ 'AvgTiming: ${averageTiming()}';
	}

	// positive = early, negative = late
	function averageTiming():String
	{
		if (game.timingCount == 0) return '-';
		var avg:Float = game.timingSum / game.timingCount;
		return CoolUtil.floorDecimal(Math.abs(avg), 1) + (avg >= 0 ? ' ms early' : ' ms late');
	}

	static function time(ms:Float):String
	{
		var s:Int = Std.int(ms / 1000);
		return Std.int(s / 60) + ':' + StringTools.lpad(Std.string(s % 60), '0', 2);
	}

	static function number(n:Float):String
	{
		var s:String = Std.string(Math.ffloor(n));
		if (s.indexOf('e') >= 0) return s;
		var out:String = '';
		while (s.length > 3)
		{
			out = ',' + s.substr(s.length - 3) + out;
			s = s.substr(0, s.length - 3);
		}
		return s + out;
	}
}

package substates;

import openfl.geom.Rectangle;

/** Grafik timing: atas = kecepetan, bawah = telat. */
class TimingGraphSubstate extends MusicBeatSubstate
{
	static inline var W:Int = 600;
	static inline var H:Int = 320;
	static inline var RANGE:Float = 170; // ms

	var done:Void->Void;
	var wait:Float = 0.5;

	public function new(log:Array<Float>, cam:FlxCamera, done:Void->Void)
	{
		super();
		this.done = done;

		var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xCC000000);
		add(bg);

		var graph = new FlxSprite((FlxG.width - W) / 2, 170).makeGraphic(W, H, 0xFF151515, true, 'timingGraph');
		graph.pixels.fillRect(new Rectangle(0, H / 2, W, 1), 0xFFFFFFFF);

		var sum:Float = 0;
		var absSum:Float = 0;
		for (i in 0...log.length)
		{
			var ms:Float = log[i];
			sum += ms;
			absSum += Math.abs(ms);
			var x:Float = i / log.length * (W - 3);
			var y:Float = H / 2 - Math.max(-RANGE, Math.min(RANGE, ms)) / RANGE * (H / 2 - 3);
			var color:Int = Math.abs(ms) <= 45 ? 0xFF00E5FF : Math.abs(ms) <= 90 ? 0xFF66FF66 : Math.abs(ms) <= 135 ? 0xFFFFAA00 : 0xFFFF3344;
			graph.pixels.fillRect(new Rectangle(x, y - 1, 3, 3), color);
		}
		graph.dirty = true;
		add(graph);

		var avg:Float = CoolUtil.floorDecimal(sum / log.length, 1);
		var dev:Float = CoolUtil.floorDecimal(absSum / log.length, 1);
		var title = new FlxText(0, 90, FlxG.width, 'TIMING GRAPH\nHits: ${log.length}  Average: $avg ms  Deviation: $dev ms', 22);
		title.setFormat(Paths.font("vcr.ttf"), 22, FlxColor.WHITE, CENTER);
		add(title);

		var hint = new FlxText(0, 520, FlxG.width, 'Atas = kecepetan, bawah = telat. Tap / ENTER buat lanjut.', 20);
		hint.setFormat(Paths.font("vcr.ttf"), 20, FlxColor.WHITE, CENTER);
		add(hint);

		for (obj in members) cast(obj, FlxSprite).scrollFactor.set();
		cameras = [cam];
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

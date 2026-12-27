package objects;

import states.PlayState;
import backend.Difficulty;
import haxe.Json;

typedef MacroEvent = { t:Float, k:Int, d:Bool }

/**
 * Records key presses by song position and replays them (.mfnf files).
 * Times are song time, so a macro recorded at 0.5x also plays back at 1x.
 */
@:access(states.PlayState)
class Macro
{
	public var recording(default, null):Bool = false;
	public var playing(default, null):Bool = false;
	public var held:Array<Bool> = [false, false, false, false];

	var game:PlayState;
	var events:Array<MacroEvent> = [];
	var next:Int = 0;
	var saved:Bool = false;

	public function new(game:PlayState, mode:String)
	{
		this.game = game;
		if (mode == 'record') recording = true;
		else if (mode == 'play') load();
	}

	static function filePath():String
		return 'macros/' + Paths.formatToSongPath(PlayState.SONG.song) + '-' + Paths.formatToSongPath(Difficulty.getString(null, false)) + '.mfnf';

	public function record(time:Float, key:Int, down:Bool):Void
	{
		if (recording && !saved) events.push({t: time, k: key, d: down});
	}

	function load():Void
	{
		#if sys
		try
		{
			if (!FileSystem.exists(filePath())) return;
			var data:Dynamic = Json.parse(File.getContent(filePath()));
			events = data.events;
			playing = events != null && events.length > 0;
		}
		catch (e:Dynamic) trace('Macro load failed: $e');
		#end
	}

	/** Called once per frame during playback. */
	public function update():Void
	{
		while (next < events.length && events[next].t <= Conductor.songPosition)
		{
			var ev = events[next++];
			if (ev.k < 0 || ev.k > 3) continue;
			held[ev.k] = ev.d;

			var lastTime:Float = Conductor.songPosition;
			game.botInput = true;
			if (ev.d)
			{
				game.macroTime = ev.t; // judge with the recorded time, not the frame time
				game.keyPressed(ev.k);
				game.macroTime = null;
			}
			else game.keyReleased(ev.k);
			game.botInput = false;
			Conductor.songPosition = lastTime;
		}
	}

	/** Saves once, only for a finished song. */
	public function save():Void
	{
		#if sys
		if (!recording || saved || events.length == 0) return;
		saved = true;
		try
		{
			if (!FileSystem.exists('macros')) FileSystem.createDirectory('macros');
			File.saveContent(filePath(), Json.stringify({version: 1, song: PlayState.SONG.song, events: events}));
			CoolUtil.showPopUp('Saved: ' + filePath(), 'Macro');
		}
		catch (e:Dynamic) CoolUtil.showPopUp('Could not save macro: $e', 'Macro');
		#end
	}
}

package backend;

import backend.Song;

/**
 * Merges split charts: if the main chart is "song-hard.json",
 * "song-hard-part2.json", "-part3.json", etc. in the same folder
 * are loaded too. The original SONG is not modified, so the chart editor is safe.
 */
class ChartParts
{
	public static function merge(song:SwagSong):Array<SwagSection>
	{
		var all:Array<SwagSection> = song.notes;
		var path:String = Song.chartPath;
		if (path == null || !StringTools.endsWith(path, '.json')) return all;

		var base:String = path.substr(0, path.length - 5);
		var part:Int = 2;
		SongJson.skipChart = false;
		while (NativeFileSystem.exists('$base-part$part.json'))
		{
			var chart:SwagSong = Song.parseJSON(NativeFileSystem.getContent('$base-part$part.json'), 'part$part');
			if (chart != null && chart.notes != null && chart.notes.length > 0)
			{
				// each part starts again from the initial song BPM
				var first:SwagSection = chart.notes[0];
				if (first.changeBPM != true)
				{
					first.changeBPM = true;
					first.bpm = song.bpm;
				}
				all = all.concat(chart.notes);
			}
			part++;
		}
		return all;
	}
}

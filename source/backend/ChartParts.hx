package backend;

import backend.Song;

/**
 * Gabung chart yang dipecah: kalau main chart "lagu-hard.json",
 * file "lagu-hard-part2.json", "-part3.json", dst. di folder yang sama
 * ikut dimuat. SONG asli gak diubah, jadi aman buat chart editor.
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
				// tiap part mulai lagi dari BPM awal lagu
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

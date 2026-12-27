package substates;

import lime.ui.KeyCode;
import lime.ui.KeyModifier;

/** Cari lagu di Freeplay: ketik nama, tap hasilnya. */
class SongSearchSubstate extends MusicBeatSubstate
{
	static inline var MAX:Int = 5;

	var names:Array<String>;
	var pick:Int->Void;
	var query:String = '';
	var found:Array<Int> = [];

	var input:FlxText;
	var rows:Array<FlxText> = [];
	var closeBtn:FlxText;
	var ready:Bool = false;

	public function new(names:Array<String>, pick:Int->Void)
	{
		super();
		this.names = names;
		this.pick = pick;

		var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xEE000000);
		bg.scrollFactor.set();
		add(bg);

		input = makeText(40, 20, FlxG.width - 240, 36);
		closeBtn = makeText(FlxG.width - 180, 20, 140, 36);
		closeBtn.text = 'TUTUP';
		for (i in 0...MAX)
			rows.push(makeText(40, 85 + i * 55, FlxG.width - 80, 32));

		refresh();
		FlxG.stage.window.onTextInput.add(onText);
		FlxG.stage.window.onKeyDown.add(onKey);
		FlxG.stage.window.textInputEnabled = true;
	}

	function makeText(x:Float, y:Float, width:Float, size:Int):FlxText
	{
		var t = new FlxText(x, y, width, '', size);
		t.setFormat(Paths.font("vcr.ttf"), size, FlxColor.WHITE, LEFT);
		t.scrollFactor.set();
		add(t);
		return t;
	}

	function onText(text:String):Void
	{
		query += text;
		refresh();
	}

	function onKey(key:KeyCode, modifier:KeyModifier):Void
	{
		if (key == KeyCode.BACKSPACE && query.length > 0)
		{
			query = query.substr(0, query.length - 1);
			refresh();
		}
	}

	// spasi dan strip dianggap sama ga ada
	static function clean(s:String):String
		return StringTools.replace(StringTools.replace(s.toLowerCase(), ' ', ''), '-', '');

	function refresh():Void
	{
		input.text = 'CARI: ' + query + '_';
		found = [];
		var key:String = clean(query);
		for (i in 0...names.length)
		{
			if (clean(names[i]).indexOf(key) >= 0) found.push(i);
			if (found.length >= MAX) break;
		}
		for (i in 0...MAX)
			rows[i].text = i < found.length ? '> ' + names[found[i]] : '';
		if (found.length == 0) rows[0].text = 'Lagu gak ketemu';
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		if (!ready) // abaikan sentuhan yang buka menu ini
		{
			ready = true;
			return;
		}

		if (FlxG.keys.justPressed.ESCAPE #if android || FlxG.android.justReleased.BACK #end)
		{
			close();
			return;
		}
		if (FlxG.keys.justPressed.ENTER && found.length > 0)
		{
			choose(found[0]);
			return;
		}

		if (!FlxG.mouse.justPressed) return;
		if (FlxG.mouse.overlaps(closeBtn))
		{
			close();
			return;
		}
		for (i in 0...found.length)
		{
			if (FlxG.mouse.overlaps(rows[i]))
			{
				choose(found[i]);
				return;
			}
		}
		// tap di tempat lain = munculin keyboard lagi
		FlxG.stage.window.textInputEnabled = true;
	}

	function choose(index:Int):Void
	{
		pick(index);
		close();
	}

	override function destroy()
	{
		FlxG.stage.window.onTextInput.remove(onText);
		FlxG.stage.window.onKeyDown.remove(onKey);
		FlxG.stage.window.textInputEnabled = false;
		super.destroy();
	}
}

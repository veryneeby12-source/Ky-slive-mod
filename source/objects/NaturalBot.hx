package objects;

import states.PlayState;

/**
 * Botplay "natural": main lewat jalur pemain asli, jadi score, rating,
 * dan misses dihitung beneran. Bisa telat/kecepetan, kadang miss,
 * kadang salah pencet.
 */
@:access(states.PlayState)
class NaturalBot
{
	// ===== SETELAN, silakan diubah =====
	static inline var MISS_CHANCE:Float = 0.012;  // 0.012 = 1.2% note dilewatin
	static inline var WRONG_CHANCE:Float = 0.008; // 0.8% salah pencet
	static inline var TIMING_SPREAD:Float = 22;   // ms, makin gede makin sering Good/Bad
	static inline var FAST_GAP:Float = 120;       // note serapat ini = peluang salah 2x
	static inline var MISS_COOLDOWN:Int = 8;      // jarak minimal antar kesalahan (note)

	var game:PlayState;
	var releaseAt:Array<Float> = [-1, -1, -1, -1];
	var lastStrum:Float = -10000;
	var lastOffset:Float = 0;
	var sinceMistake:Int = 0;

	public function new(game:PlayState)
		this.game = game;

	public function update():Void
	{
		var now:Float = Conductor.songPosition;
		var held:Int = 0;
		var busy:Int = 0; // lane yang lagi ada note dalam jangkauan
		game.pressHit = 0;

		if (game.startedCountdown && !game.boyfriend.stunned && game.generatedMusic)
		{
			game.notes.forEachAlive(n -> {
				if (n.mustPress && n.canBeHit && !n.wasGoodHit) busy |= 1 << n.noteData;
			});

			game.notes.forEachAlive(n -> {
				if (!n.mustPress || n.wasGoodHit || n.tooLate || n.missed || game.strumsBlocked[n.noteData] == true)
					return;

				// Hurt note dkk: dihindari, gak dihitung miss
				if (n.hitCausesMiss || n.ignoreNote)
				{
					n.missed = true;
					return;
				}
				if (n.blockHit && !n.isSustainNote) return;

				var lane:Int = n.noteData;

				if (n.isSustainNote) // hold note: tahan terus
				{
					if (n.canBeHit && n.strumTime <= now)
					{
						hold(lane, now + 90);
						game.goodNoteHit(n);
					}
					return;
				}

				if (!n.botPlanned) plan(n);
				if (n.botMiss || !n.canBeHit || now < n.botTime) return;

				if (n.botWrong)
				{
					n.botWrong = false;
					pressWrong(lane, busy, now);
					// separuh sempat benerin, separuh jadi miss
					if (FlxG.random.bool(50)) n.botTime = now + FlxG.random.float(50, 90) * game.playbackRate;
					else n.botMiss = true;
					return;
				}

				hold(lane, now + FlxG.random.float(70, 140));
				game.goodNoteHit(n);
			});
		}

		for (lane in 0...4)
		{
			if (releaseAt[lane] < 0) continue;
			if (now >= releaseAt[lane])
			{
				releaseAt[lane] = -1;
				game.botInput = true;
				game.keyReleased(lane);
				game.botInput = false;
			}
			else held |= 1 << lane;
		}

		game.pressHit = held;
		if (held == 0 || game.endingSong) game.playerDance();
	}

	function plan(n:Note):Void
	{
		n.botPlanned = true;
		var gap:Float = Math.abs(n.strumTime - lastStrum);

		// chord dipencet barengan
		if (gap > 2)
		{
			var limit:Float = Conductor.safeZoneOffset * 0.6;
			var u:Float = FlxG.random.float(0.000001, 1);
			var v:Float = FlxG.random.float(0, 1);
			var gauss:Float = Math.sqrt(-2 * Math.log(u)) * Math.cos(2 * Math.PI * v);
			lastOffset = Math.max(-limit, Math.min(limit, gauss * TIMING_SPREAD)) * game.playbackRate;
		}
		lastStrum = n.strumTime;
		n.botTime = n.strumTime + ClientPrefs.data.ratingOffset + lastOffset;

		// hold note gak pernah sengaja dimiss, biar miss-nya gak beruntun
		if (++sinceMistake < MISS_COOLDOWN || n.sustainLength > 0) return;

		var mult:Float = gap < FAST_GAP ? 2 : 1;
		var roll:Float = FlxG.random.float(0, 1);
		if (roll < MISS_CHANCE * mult) n.botMiss = true;
		else if (roll < (MISS_CHANCE + WRONG_CHANCE) * mult) n.botWrong = true;
		else return;
		sinceMistake = 0;
	}

	function pressWrong(lane:Int, busy:Int, now:Float):Void
	{
		for (other in [lane ^ 1, lane ^ 2, lane ^ 3])
		{
			if ((busy & (1 << other)) != 0 || releaseAt[other] >= 0) continue;
			game.botInput = true;
			game.keyPressed(other); // ghost tapping OFF = kena miss
			game.botInput = false;
			releaseAt[other] = now + 90;
			return;
		}
	}

	inline function hold(lane:Int, until:Float):Void
		releaseAt[lane] = Math.max(releaseAt[lane], until);

	public function releaseAll():Void
	{
		for (lane in 0...4)
		{
			releaseAt[lane] = -1;
			var spr = game.playerStrums.members[lane];
			if (spr != null) spr.playAnim('static');
		}
	}
}

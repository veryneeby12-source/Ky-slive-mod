package backend;

#if ATSC_SUPPORT
import haxe.io.Bytes;
import lime.graphics.opengl.GL;
import lime.utils.UInt8Array;
import openfl.display.BitmapData;
import openfl.display3D.Context3DTextureFormat;

/** Uploads .astc files straight to the GPU. Call from the main thread only. */
@:access(openfl.display3D)
class ASTCLoader
{
	// Same order as the GL enums, starting at 0x93B0
	static final BLOCKS = ['4x4', '5x4', '5x5', '6x5', '6x6', '8x5', '8x6', '8x8',
		'10x5', '10x6', '10x8', '10x10', '12x10', '12x12'];

	static var supported:Null<Bool> = null;

	public static function isSupported():Bool
	{
		if (supported == null)
			supported = GL.getExtension('KHR_texture_compression_astc_ldr') != null;
		return supported;
	}

	/** Returns null if unsupported, missing or invalid, so the caller can fall back to PNG. */
	public static function load(path:String):Null<BitmapData>
	{
		if (!isSupported()) return null;
		var bytes = read(path);
		if (bytes == null || bytes.length < 16 || bytes.getInt32(0) != 0x5CA1AB13) return null;

		var bx = bytes.get(4), by = bytes.get(5);
		var format = BLOCKS.indexOf('${bx}x${by}');
		var width = bytes.get(7) | (bytes.get(8) << 8) | (bytes.get(9) << 16);
		var height = bytes.get(10) | (bytes.get(11) << 8) | (bytes.get(12) << 16);
		if (format < 0 || bytes.get(6) != 1 || width == 0 || height == 0) return null;

		var size = Std.int((width + bx - 1) / bx) * Std.int((height + by - 1) / by) * 16;
		if (bytes.length < 16 + size) return null;

		var context = FlxG.stage.context3D;
		var texture = context.createRectangleTexture(width, height, Context3DTextureFormat.BGRA, false);
		context.__bindGLTexture2D(texture.__textureID);
		GL.getError(); // clear older errors
		GL.compressedTexImage2D(GL.TEXTURE_2D, 0, 0x93B0 + format, width, height, 0, size,
			UInt8Array.fromBytes(bytes, 16, size));
		var error = GL.getError();
		context.__bindGLTexture2D(null);

		if (error != GL.NO_ERROR)
		{
			trace('ASTC upload failed ($error): $path');
			texture.dispose();
			return null;
		}
		return BitmapData.fromTexture(texture);
	}

	static function read(path:String):Null<Bytes>
	{
		#if OPENFL_LOOKUP
		if (!path.startsWith('mods') && openfl.utils.Assets.exists(path))
		{
			var data:Bytes = openfl.utils.Assets.getBytes(path);
			return data;
		}
		#end
		#if NATIVE_LOOKUP
		var real = mikolka.funkin.custom.NativeFileSystem.getPathLike(path);
		if (real != null) return sys.io.File.getBytes(real);
		#end
		return null;
	}
}
#end

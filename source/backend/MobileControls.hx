package backend;

import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup;
import flixel.text.FlxText;
import flixel.util.FlxColor;

/**
 * NoLaFare touch controls.
 * The overlay is only shown on mobile targets. Keyboard and gamepad input remain
 * available because Controls merges all three input sources.
 */
class MobileControls extends FlxSpriteGroup
{
	public static var current:MobileControls;
	public var gameplay:Bool;
	public var showHitboxes:Bool;
	private var buttons:Map<String, FlxSprite> = new Map<String, FlxSprite>();
	private var labels:Map<String, FlxText> = new Map<String, FlxText>();
	private var buttonSize:Int;
	private var gap:Int = 8;

	public function new(isGameplay:Bool = false)
	{
		super();
		gameplay = isGameplay;
		showHitboxes = ClientPrefs.data.mobileShowHitboxes;
		buttonSize = Std.int(Math.max(56, ClientPrefs.data.mobileButtonSize));
		current = this;

		#if mobile
		if (gameplay) buildGameplay(); else buildMenu();
		alpha = ClientPrefs.data.mobileButtonAlpha;
		#end
	}

	private function makeButton(action:String, x:Float, y:Float, color:FlxColor, caption:String, size:Int = -1):Void
	{
		var w:Int = size > 0 ? size : buttonSize;
		var button = new FlxSprite(x, y).makeGraphic(w, w, color);
		button.alpha = showHitboxes ? 0.78 : 0.58;
		button.scrollFactor.set();
		button.cameras = cameras;
		add(button);
		buttons.set(action, button);

		var label = new FlxText(x, y + w * 0.22, w, caption, Std.int(w * 0.34));
		label.setFormat(null, Std.int(w * 0.34), FlxColor.WHITE, CENTER);
		label.scrollFactor.set();
		label.cameras = cameras;
		add(label);
		labels.set(action, label);
	}

	private function buildGameplay():Void
	{
		var y:Float = FlxG.height - buttonSize - 22;
		var start:Float = (FlxG.width - (buttonSize * 4 + gap * 3)) / 2;
		makeButton('note_left', start, y, 0xFFC24B99, '←');
		makeButton('note_down', start + buttonSize + gap, y, 0xFF12FA05, '↓');
		makeButton('note_up', start + (buttonSize + gap) * 2, y, 0xFF00BFFF, '↑');
		makeButton('note_right', start + (buttonSize + gap) * 3, y, 0xFFF9393F, '→');
		makeButton('pause', FlxG.width - buttonSize - 18, 18, 0xFF333333, 'Ⅱ', Std.int(buttonSize * 0.72));
	}

	private function buildMenu():Void
	{
		var s:Int = Std.int(buttonSize * 0.72);
		var x:Float = 18;
		var y:Float = FlxG.height - s * 2 - 34;
		makeButton('ui_left', x, y + s + 8, 0xFF303030, '←', s);
		makeButton('ui_right', x + s * 2 + 8, y + s + 8, 0xFF303030, '→', s);
		makeButton('ui_up', x + s + 4, y, 0xFF303030, '↑', s);
		makeButton('ui_down', x + s + 4, y + s + 8, 0xFF303030, '↓', s);
		makeButton('accept', FlxG.width - s - 18, FlxG.height - s * 2 - 24, 0xFF2E7D32, 'OK', s);
		makeButton('back', FlxG.width - s - 18, FlxG.height - s - 12, 0xFF8B2020, '×', s);
	}

	private function contains(action:String, touch:Dynamic):Bool
	{
		var button = buttons.get(action);
		return button != null && touch.screenX >= button.x && touch.screenX <= button.x + button.width
			&& touch.screenY >= button.y && touch.screenY <= button.y + button.height;
	}

	public function pressed(action:String):Bool
	{
		#if mobile
		for (touch in FlxG.touches.list)
			if (touch.pressed && contains(action, touch)) return true;
		#end
		return false;
	}

	public function justPressed(action:String):Bool
	{
		#if mobile
		for (touch in FlxG.touches.list)
			if (touch.justPressed && contains(action, touch)) return true;
		#end
		return false;
	}

	public function justReleased(action:String):Bool
	{
		#if mobile
		for (touch in FlxG.touches.list)
			if (touch.justReleased && contains(action, touch)) return true;
		#end
		return false;
	}

	public static function isPressed(action:String):Bool
	{
		return current != null && current.pressed(action);
	}

	public static function isJustPressed(action:String):Bool
	{
		return current != null && current.justPressed(action);
	}

	public static function isJustReleased(action:String):Bool
	{
		return current != null && current.justReleased(action);
	}

	public function setHitboxVisibility(value:Bool):Void
	{
		showHitboxes = value;
		for (button in buttons)
			button.alpha = value ? 0.78 : 0.58;
	}

	override function destroy():Void
	{
		if (current == this) current = null;
		super.destroy();
	}
}

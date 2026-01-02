extends Control

@export var white_keys: Color
@export var black_keys: Color

@export var highlight_color: Color
@export var action_colors: Array[Color]

var keys: Array[ColorRect] = []

func _ready() -> void:
	ScaleManager.scale_changed.connect(_setup)
	keys = [$C/CColor, $CSharp/CSharpColor, $D/DColor, $DSharp/DSharpColor, $E/EColor, $F/FColor, $FSharp/FSharpColor, $G/GColor, $GSharp/GSharpColor, $A/AColor, $ASharp/ASharpColor, $B/BColor ]
	_setup(ScaleManager.scale)



func _setup(current_scale):
	for key in keys.size():
		if key <5:
			if key%2 == 0:
				keys[key].color= white_keys
			else:
				keys[key].color= black_keys
		else:
			if key%2 == 0:
				keys[key].color= black_keys
			else:
				keys[key].color= white_keys

	for i in current_scale.size():
		keys[current_scale[i]].color = action_colors[i]



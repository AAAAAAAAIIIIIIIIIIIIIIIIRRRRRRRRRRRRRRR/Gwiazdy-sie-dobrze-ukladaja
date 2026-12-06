extends TextureRect

'''

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
@onready var panelzdro = $zdorowie

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

var zdorpan= Input.is_action_pressed("zdorowiea")

func zdropanel():
	$zdorowie.visible =false
	if zdorpan== true:
		$zdorowie.visible =true
	else:
		$zdorowie.visible =false
'''

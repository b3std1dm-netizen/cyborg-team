extends StaticBody2D  # or whatever your enemy node type is

@onready var you_died_label = get_node("/root/Main/YouDiedLabel")

func _ready():
	$Area2D.connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	get_tree().paused = true
	you_died_label.visible = true
	you_died_label.text = "You Died"

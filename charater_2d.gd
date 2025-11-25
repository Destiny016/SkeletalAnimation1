extends Node2D

@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	# Start in idle animation
	anim_player.play("idle")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("anim_idle"):
		anim_player.play("idle")
	elif event.is_action_pressed("anim_walk"):
		anim_player.play("walk")

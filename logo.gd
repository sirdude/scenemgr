extends Control
@onready var animator: AnimationPlayer = $Animator
@onready var scenemgr: Control = $"."

func _ready() -> void:
	animator.animation_finished.connect(_on_animation_finished)

func _on_animation_finished(name: String) -> void:
	scenemgr.change_scene("menu")

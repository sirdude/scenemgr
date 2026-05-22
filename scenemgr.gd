extends Control
@onready var animator: AnimationPlayer = $Animator
@onready var scene: Node = $Scene

const SCENES = {
	'splash': "res://splash.tscn",
	'logo': "res://logo.tscn",
	'menu': "res://menu.tscn",
	'world': "res://world.tscn",
}

@onready var curscene

func _ready() -> void:
	_change_scene("splash")

func _process(delta: float) -> void:
	pass

func do_transition(anim_name: String) -> void:
	if (animator != null):
		animator.play(anim_name)

func ready_to_change_scene() -> void:
	pass

func _change_scene(scene_name: String) -> void:
	if !SCENES.has(scene_name):
		push_error("Scene '%s' not found in dictonary:", scene_name)
		return
	
	var scene_path = SCENES[scene_name]
	var packed_scene := load(scene_path)
	
	if packed_scene == null:
		push_error("Failed to load scene at path '%s'", scene_path)
		return
		
	var new_scene = packed_scene.instantiate()
	
	if curscene:
		curscene.queue_free()
	
	scene.add_child(new_scene)
	curscene = new_scene

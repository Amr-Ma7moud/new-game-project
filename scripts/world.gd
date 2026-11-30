extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	change_scene()

func _on_portal_body_entered(body: Node2D) -> void:
	if body.name=="player" :
		Global.transition = true

func change_scene():
	if Global.transition == true:
		if Global.current == "world":
			get_tree().change_scene_to_file("res://scences/world2.tscn")
			Global.transition = false
			Global.current = "world2"

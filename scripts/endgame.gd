extends CollisionShape2D

func _on_body_entered(body):
	if body.name == "player":  # Adjust to check for your specific player group/name
		get_tree().change_scene_to_file("res://Scenes/canvas_layer.tscn")

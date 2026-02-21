extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugadores"):
		get_tree().reload_current_scene()
		
func _on_ene_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugadores"):
		body.morir()

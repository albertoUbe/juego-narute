extends Area2D

func _ready():
	# Reproducimos la animación cuando está en nuestro mundo
	$animacion_moneda.play("default")


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugadores"):
		body.add_moneda()
		queue_free()

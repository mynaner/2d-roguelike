extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.name=="player":
		PlayerData.health -= 1;
	pass # Replace with function body.

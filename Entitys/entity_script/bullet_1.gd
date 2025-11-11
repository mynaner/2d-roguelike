extends Area2D

class_name Bullet1;

@export var speed = 50;
@export var direction = Vector2.RIGHT;



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	translate(direction*speed*delta);
	pass


func _on_body_entered(body: Node2D) -> void:
	queue_free();
	pass # Replace with function body.


func _on_visible_screen_exited() -> void:
	queue_free()
	pass # Replace with function body.

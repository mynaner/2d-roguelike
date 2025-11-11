extends CanvasLayer

var HEART_ROW_SIZE = 8;
var HEART_OFFSET = 16;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(PlayerData.health):
		var new_heart = Sprite2D.new();
		new_heart.texture = $heart.texture;
		new_heart.hframes = $heart.hframes;
		$heart.add_child(new_heart); 
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for heart:Sprite2D in $heart.get_children():
		var index =heart.get_index();
		var x = (index % HEART_ROW_SIZE) * HEART_OFFSET;
		var y = index / HEART_ROW_SIZE * HEART_OFFSET;
		 
		if index < PlayerData.health:
			heart.frame = 4;
		else:
			heart.frame = 0;
		heart.position = Vector2(x,y);
	$ammo_acount.text = str(PlayerData.ammo);
	pass

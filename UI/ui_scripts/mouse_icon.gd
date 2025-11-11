extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DisplayServer.mouse_set_mode(DisplayServer.MOUSE_MODE_HIDDEN);
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position = get_global_mouse_position(); 
	pass


func _notification(what: int) -> void:
	# 鼠标离开窗口,鼠标显示
	if what == NOTIFICATION_WM_MOUSE_EXIT:
		DisplayServer.mouse_set_mode(DisplayServer.MOUSE_MODE_VISIBLE);
		$Sprite2D.visible = false;
	# 鼠标移入窗口,鼠标隐藏
	elif what == NOTIFICATION_WM_MOUSE_ENTER:
		DisplayServer.mouse_set_mode(DisplayServer.MOUSE_MODE_HIDDEN);
		$Sprite2D.visible = true;
		
		

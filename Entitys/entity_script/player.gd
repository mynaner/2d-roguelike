extends CharacterBody2D

class_name Player;

var current_state=PlayerStates.DEAD;

enum PlayerStates{
	MOVE,
	DEAD,
}


@export var speed:int;
var input_movement = Vector2.ZERO;

var is_dead = false;
@onready var bullet_scene = preload("res://Entitys/scenes/bullets/bullet_1.tscn")
#
@onready var gun = $gun_handler;
@onready var gun_spr = $gun_handler/gun_sprite;
@onready var bullet_point =$gun_handler/bullet_point;
var pos;
var rot;

func _ready() -> void:
	pass;
	
func _process(delta: float) -> void:
	if PlayerData.health<=0:
		current_state = PlayerStates.DEAD;
	else:
		current_state = PlayerStates.MOVE;
	
	target_mouse()
	match current_state:
		PlayerStates.MOVE:
			movement(delta); 
			
			pass;
		PlayerStates.DEAD:
			dead();
			pass;
			
	
	
	pass
	
# 移动
func movement(delta:float):
	animation();
	input_movement = Input.get_vector("ui_left","ui_right","ui_up","ui_down");
	if input_movement!=Vector2.ZERO: 
		velocity = input_movement * speed;
	else:
		velocity = Vector2.ZERO; 
	if Input.is_action_just_pressed("ui_shoot") and PlayerData.ammo>0:
		PlayerData.ammo -=1;
		instance_bullet();
	move_and_slide();
	pass;

func dead():
	is_dead = true;
	velocity = Vector2.ZERO;
	gun.visible=false;
	$anim.play("Dead");
	await get_tree().create_timer(2,).timeout;
	if get_tree():
		get_tree().reload_current_scene();
		
		PlayerData.health = 4;
		is_dead = false;
	pass;

# 移动动画
func animation(): 
	if input_movement!=Vector2.ZERO: 
		$anim.play("Move");
		# 镜像反转
		#$Sprite2D.flip_h =input_movement.x<0
	else:
		$anim.play("Idle");
	move_and_slide();
	pass; 
func reset_state():
	current_state = PlayerStates.MOVE;


func target_mouse():
	if is_dead:
		return;
	var mouse_movement =get_global_mouse_position() ;
	pos =global_position;
	gun.look_at(mouse_movement);
	rot = rad_to_deg((mouse_movement - pos).angle())
	
	if rot >= -90 and rot <=90:
		gun_spr.flip_v = false;
		$Sprite2D.flip_h = false;
	else:
		gun_spr.flip_v = true;
		$Sprite2D.flip_h = true;
		
	pass;


func instance_bullet():
	
	
	var bullet:Bullet1 = bullet_scene.instantiate();
	bullet.direction = bullet_point.global_position -gun.global_position;
	bullet.global_position = bullet_point.global_position;
	get_tree().root.add_child(bullet);
	
	pass;

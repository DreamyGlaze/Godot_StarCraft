extends Camera2D

# 控制方式
@export var allow_mouse_controls : bool = true
@export var allow_keyboard_controls : bool = true

# 镜头移动与缩放参数
@export_range(100,1000,50) var move_speed : float = 300
@export_range(1.0, 10.0, 0.5) var zoom_speed : float = 2.0
@export var zoom_step : float = 0.2
# 移动边距
@export var move_margin : float = 10.0 





func _ready() -> void:
	get_window().mode = Window.MODE_FULLSCREEN
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED

func _physics_process(delta: float) -> void:
	"""
	方向属性应该是局部变量，避免影响后面的物理帧
	
	传引用修改方向变量，减少对象的实例化开销
	
	"""
	var diraction : Vector2 = Vector2.ZERO
	if allow_keyboard_controls :
		diraction = _get_diraction_from_key(diraction)
		
	if allow_mouse_controls :
		diraction = _get_diraction_from_mouse(diraction)
		
	_move_camera(diraction, delta)
	
	
func _get_diraction_from_key(diraction : Vector2) -> Vector2 :
	diraction.x = Input.get_axis("move_left","move_right")
	diraction.y = Input.get_axis("move_up","move_down")
	return diraction
	
	
func _get_diraction_from_mouse(diraction : Vector2) -> Vector2 :
	var viewport_size = get_viewport().get_visible_rect().size
	var mouse_position = get_viewport().get_mouse_position()
	
	if mouse_position.x <= move_margin :
		diraction.x = -1
	elif mouse_position.x >= viewport_size.x - move_margin :
		diraction.x = 1
		
	if mouse_position.y <= move_margin :
		diraction.y = -1
	elif mouse_position.y >= viewport_size.y - move_margin :
		diraction.y = 1
		
	return diraction
		
func _move_camera(diraction : Vector2, delta : float) :
	if diraction.length() > 1 :
		diraction = diraction.normalized()
	position += diraction * move_speed * delta
	
		
		
		
		
		
	
	
	
	

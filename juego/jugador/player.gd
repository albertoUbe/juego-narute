extends CharacterBody2D

@export var gravity = 2
@export var speed = 500
@export var acceleration = 600
@export var friction = 1500
@export var jump_force = -700
@export var air_acceleration = 2000

@onready var animation_player = $animation_player

# Referencia al contador
@onready var contador: Control = $CanvasLayer/contador

# Contador de monedas
var monedas: int = 0

func apply_gravity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta * gravity
	
func handle_acceleration(input_axis, delta):
	if not is_on_floor(): return
	if input_axis != 0:
		velocity.x = move_toward(velocity.x, speed*input_axis, acceleration*delta)

func handle_jump():
	if is_on_floor():
		if Input.is_action_pressed("saltar"):
			velocity.y = jump_force
		
func handle_air_acceleration(input_axis, delta):
	if is_on_floor(): return
	if input_axis != 0:
		velocity.x = move_toward(velocity.x, speed*input_axis, air_acceleration *delta)
			
func apply_friction(input_axis, delta):
	if input_axis==0 and is_on_floor():
		velocity.x = move_toward(velocity.x, 0, friction*delta)
		
func update_animation(input_axis):
	if input_axis !=0:
		# velocidad de la animación será dependiente de la velocidad
		animation_player.speed_scale = velocity.length()/100
		animation_player.flip_h = (input_axis<0)
		animation_player.play("run")
	elif not is_on_floor():
		animation_player.play("jump")
	else:
		animation_player.speed_scale=1
		animation_player.play("idle")

func _physics_process(delta: float) -> void:
	var input_axis = Input.get_axis("mover_izquierda","mover_derecha")
	apply_gravity(delta)
	handle_acceleration(input_axis, delta)
	apply_friction(input_axis, delta)
	handle_jump()
	handle_air_acceleration(input_axis, delta)
	update_animation(input_axis)
	move_and_slide()

# Agregamos al player al grupo de jugadores
func _ready() -> void:
	add_to_group("jugadores")
	contador.actualizar(0)
	

# Agrega una moneda al contador del jugador
func add_moneda():
	monedas+=1
	contador.actualizar(monedas)
	
func morir():
	get_tree().reload_current_scene()

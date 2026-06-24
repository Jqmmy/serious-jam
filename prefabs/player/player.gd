extends CharacterBody3D

@onready var pivot: Node3D = $pivot
@onready var spring_arm_3d: SpringArm3D = $pivot/SpringArm3D
@onready var camera: Camera3D = $pivot/SpringArm3D/camera
@onready var fat_boy: Node3D = $"fat boy"
@onready var fart_particles: GPUParticles3D = $"fat boy/fart particles"
@onready var propeller_2:= $"fat boy/Armature/Skeleton3D/propeller_2/propeller"
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var dash_timer: Timer = $"dash timer"

var speed = 2.5
const JUMP_VELOCITY = 3.5
var gravity:float = 9.8
var propeller_speed:float = 0.0
var last_forward:Vector3 = Vector3.FORWARD

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		pivot.rotate_y(-event.relative.x * Settings.sens)
		spring_arm_3d.rotate_x(-event.relative.y * Settings.sens)
	
	spring_arm_3d.rotation_degrees.x = clampf(spring_arm_3d.rotation_degrees.x, -90, 60)

func _ready() -> void:
	dash_timer.timeout.connect(func(): speed = 2.5)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		if Input.is_action_pressed("ui_accept"):
			gravity = 4.0
			propeller_speed = 50
		else:
			gravity = 9.8
			propeller_speed = move_toward(propeller_speed, 0, 2.5)
		velocity.y += -gravity * delta
		
	else:
		animation_tree.set("parameters/gound trans/transition_request", "on ground")
		propeller_speed = move_toward(propeller_speed, 0, 1)
		if !velocity.is_zero_approx():
			var tween:Tween = get_tree().create_tween()
			tween.tween_property(animation_tree, "parameters/walk mix/blend_amount", 1.0, 0.1)
		else:
			var tween:Tween = get_tree().create_tween()
			tween.tween_property(animation_tree, "parameters/walk mix/blend_amount", 0.0, 0.1)
	
	propeller_2.rotation.y += propeller_speed * delta
	

	if Input.is_action_just_pressed("dash") and dash_timer.is_stopped():
		dash_timer.start()
		speed = 5
		fart_particles.emitting = true
		animation_tree.set("parameters/fart/request", 1)
		get_tree().root.mode = Window.MODE_MINIMIZED

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		animation_tree.set("parameters/gound trans/transition_request", "in air")
		animation_tree.set("parameters/jump/request", 1)

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move left", "move right", "move forward", "move backward")
	var direction := (pivot.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		fat_boy.rotation.y = lerp_angle(fat_boy.rotation.y, atan2(velocity.x, velocity.z), 3 * delta)
		if not is_on_floor() and Input.is_action_pressed("ui_accept"):
			fat_boy.rotation_degrees.x = move_toward(fat_boy.rotation_degrees.x, 15, 0.5)
		else:
			fat_boy.rotation_degrees.x = move_toward(fat_boy.rotation_degrees.x, 0, speed)
			
		
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		fat_boy.rotation_degrees.x = move_toward(fat_boy.rotation_degrees.x, 0, 0.75)
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()

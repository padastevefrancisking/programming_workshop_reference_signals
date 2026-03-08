extends CharacterBody2D

enum State {
	IDLE,
	JUMP,
	RUN,
	FALL
}

signal state_switched(weight: int)

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var current_state: State = State.IDLE
var last_faced_direction: int = 1
@onready var sprite := $AnimatedSprite2D

func _process(delta: float) -> void:
	match(current_state):
		State.IDLE:
			play_idle_animation()
		State.RUN:
			play_run_animation()
		State.JUMP:
			play_jump_animation()
		State.FALL:
			play_fall_animation()
			

func play_idle_animation():
	sprite.flip_h = last_faced_direction == -1
	sprite.play("idle")

func play_run_animation():
	sprite.flip_h = last_faced_direction == -1
	sprite.play("run")

func play_jump_animation():
	sprite.flip_h = last_faced_direction == -1
	sprite.play("jump")
	
func play_fall_animation():
	sprite.flip_h = last_faced_direction == -1
	sprite.play("fall")
	
func _physics_process(delta: float) -> void:
	match(current_state):
		State.IDLE:
			play_idle_logic()
		State.RUN:
			play_run_logic()
		State.JUMP:
			play_jump_logic(delta)
		State.FALL:
			play_fall_logic(delta)
	move_and_slide()

func play_idle_logic():
	#IDLE TO WALK
	var current_direction = Input.get_axis("left", "right")
	if (current_direction != 0):
		current_state = State.RUN
		state_switched.emit(1)
		print("IDLE TO WALK")
		return
	
	#IDLE TO JUMP
	if (Input.is_action_just_pressed("jump")):
		current_state = State.JUMP
		state_switched.emit(2)
		velocity.y = JUMP_VELOCITY
		print("IDLE TO JUMP")
		return
	
	#IDLE TO FALL
	if (not is_on_floor()):
		current_state = State.FALL
		state_switched.emit(2)
		print("IDLE TO FALL")
		return
		
	#State Logic
	velocity.x = 0

func play_run_logic():
	#RUN TO IDLE
	var current_direction = Input.get_axis("left", "right")
	if (current_direction == 0):
		current_state = State.IDLE
		state_switched.emit(0)
		print("RUN TO IDLE")
		return
	
	#RUN TO JUMP
	if (Input.is_action_just_pressed("jump")):
		current_state = State.JUMP
		state_switched.emit(2)
		velocity.y = JUMP_VELOCITY
		return
	
	#RUN TO FALL
	if (not is_on_floor()):
		current_state = State.FALL
		state_switched.emit(2)
		return
	
	#State Logic
	velocity.x = SPEED * current_direction
	last_faced_direction = current_direction

func play_jump_logic(delta: float):
	#JUMP to IDLE
	var current_direction = Input.get_axis("left", "right")
	if(is_on_floor() and current_direction == 0):
		current_state = State.IDLE
		state_switched.emit(0)
		return
	
	#JUMP TO RUN
	if(is_on_floor() and current_direction != 0):
		current_state = State.RUN
		state_switched.emit(1)
		return
	
	#JUMP TO FALL
	if(velocity.y > 0):
		current_state = State.FALL
		state_switched.emit(2)
		return
	
	# State Logic
	velocity += get_gravity() * delta
	velocity.x = SPEED * current_direction
	if (current_direction != 0):
		last_faced_direction = current_direction

func play_fall_logic(delta: float):
	#FALL TO IDLE
	var current_direction = Input.get_axis("left", "right")
	if(is_on_floor() and current_direction == 0):
		current_state = State.IDLE
		state_switched.emit(0)
		return
	
	# FALL TO RUN
	if(is_on_floor() and current_direction != 0):
		current_state = State.RUN
		state_switched.emit(1)
		return
	
	# State Logic
	velocity += get_gravity() * delta
	velocity.x = SPEED * current_direction
	if (current_direction != 0):
		last_faced_direction = current_direction

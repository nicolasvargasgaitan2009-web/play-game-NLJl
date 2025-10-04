extends CharacterBody2D

@export var speed: float = 100
@export var jump_force: float = 225
@export var gravity: float = 900.0

var attacking: bool = false
@onready var animated_sprite = $AnimatedSprite2D

func _ready():
	# Nos aseguramos de que la animación de atacar no repita
	animated_sprite.sprite_frames.set_animation_loop("atacar", false)
	animated_sprite.animation_finished.connect(_on_animated_sprite_2d_animation_finished)

func _physics_process(delta):
	# --- 1. Gravedad y salto ---
	if not is_on_floor():
		velocity.y += gravity * delta
	elif Input.is_action_just_pressed("salto") and not attacking:
		velocity.y = -jump_force

	# --- 2. Movimiento horizontal ---
	var direction = Input.get_axis("izquierda", "derecha")
	velocity.x = direction * speed

	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	# --- 3. Animaciones ---
	if Input.is_action_just_pressed("atacar") and not attacking:
		attacking = true
		animated_sprite.play("atacar")

	
	elif not attacking:
		if direction != 0:
			if animated_sprite.animation != "caminar":
				animated_sprite.play("caminar")
		elif is_on_floor():
			if animated_sprite.animation != "quieto":
				animated_sprite.play("quieto")

	# --- 4. Mover ---
	move_and_slide()

# --- Señal: cuando termina la animación ---
func _on_animated_sprite_2d_animation_finished():
	if animated_sprite.animation == "atacar":
		attacking = false
		# Después de atacar, vuelve a caminar o quieto según el input
		var dir = Input.get_axis("izquierda", "derecha")
		if dir != 0:
			animated_sprite.play("caminar")
		else:
			animated_sprite.play("quieto")

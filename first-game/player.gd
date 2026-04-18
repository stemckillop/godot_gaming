extends Area2D

signal pickup
signal hurt

@export var speed = 350
@export var padding = 12
@export var paddingY = Vector2(6, 20)
var velocity = Vector2.ZERO
var screensize = Vector2(480, 720)

func start():
	set_process(true)
	position = screensize / 2
	$AnimatedSprite2D.animation = "Idle"
	
func die():
	$AnimationSprite2D.animation = "Hurt"
	set_process(false)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += velocity * speed * delta
	position.x = clamp(position.x, 0 + padding, screensize.x - padding)
	position.y = clamp(position.y, 0 + paddingY.x, screensize.y - paddingY.y)
	
	if velocity.length() > 0:
		$AnimatedSprite2D.animation = "Run"
	else:
		$AnimatedSprite2D.animation = "Idle"
		
	if velocity.x != 0:
		$AnimatedSprite2D.flip_h = velocity.x < 0		


func _on_area_entered(area: Area2D):
	if area.is_in_group("coins"):
		area.pickup()
		pickup.emit()
	if area.is_in_group("obstacles"):
		hurt.emit()
		die()

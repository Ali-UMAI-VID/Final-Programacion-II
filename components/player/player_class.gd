extends CharacterBody2D

## Controla el comportamiento del jugador.
##
## Este script administra el movimiento, las colisiones,
## las animaciones y las interacciones con los objetos del escenario.
class_name Player

## Sprite animado encargado de mostrar las animaciones del jugador.
@export var sprite : AnimatedSprite2D

## Velocidad de movimiento del jugador.
@export var velocidad : float = 200

## Dirección en la que se desplaza el jugador.
var direction: Vector2

## Máquina de estados encargada de controlar los diferentes estados del jugador.
@onready var maquina : MaquinaEstado = get_node("MaquinaEstado")

##Colisión dentro del area espada para moverla de posicion en X dependiendo de la variable direction.
@onready var colision_espada = $AreaEspada/Colision_Espada

func _physics_process(delta):
	if Globales.movimiento_lateral_activado:
		direction = Input.get_vector(
			"move_left",
			"move_right",
			"move_up",
			"move_down"
		)

		velocity = direction * velocidad

		if direction.x < 0:
			#sprite.play("caminando")
			sprite.flip_h = true
			colision_espada.position.x = -64
		elif direction.x > 0:
			#sprite.play("caminando")
			sprite.flip_h = false
			colision_espada.position.x = 64
		#if direction.y < 0:
		#	sprite.play("caminando")
		#elif direction.y > 0:
		#	sprite.play("caminando")
		maquina.estado.proceso(delta)
	else:
		velocity = Vector2.ZERO
	#print(direction.y)
	move_and_slide()

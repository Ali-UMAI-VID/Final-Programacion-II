extends CharacterBody2D

## Clase que representa al enemigo Mimico del juego.
##
## Administra la posición, el desplazamiento, la animación
## y el comportamiento del enemigo según el nivel en el que se encuentra.
## También permite esconder al enemigo como un objeto del escenario
## y eliminarlo cuando es derrotado por el jugador.
class_name Enemigo

## Referencia al AnimatedSprite2D encargado de reproducir
## las animaciones del Mimico.
@onready var animacion_mimico: AnimatedSprite2D = $AnimacionMimico

## Identificador del Mimico que permite relacionarlo
## con el nivel actual.
@export var numero_de_mimico: int = 0

## Velocidad de desplazamiento del Mimico.
@export var velo_mimico: int = 150

func _ready():
	if numero_de_mimico == 1:
		position = Vector2(716, 90)
	if numero_de_mimico == 2:
		position = Vector2(412, -596)
	if numero_de_mimico == 3:
		position = Vector2(99, -1275.0)

## Dirección de desplazamiento del enemigo.
var direccion : Vector2

## Esconde al Mimico y lo posiciona como un objeto del escenario.
##
## Determina la posición, el frame de animación y la escala
## según el identificador del enemigo.
## Espera a que finalice la animación de iluminación
## antes de modificar su animacion y posición.
func _esconder_mimico():
	var posicion_final : Vector2 = Vector2(0,0)
	
	if numero_de_mimico == 1:
		posicion_final = Vector2(973, 567)
	var frame : int
	if numero_de_mimico == 1:
		frame = 4
	var escala : float
	if numero_de_mimico == 1:
		escala = 0.7
	
	if numero_de_mimico == 2:
		posicion_final = Vector2(459, -214)
	if numero_de_mimico == 2:
		frame = 4
	if numero_de_mimico == 2:
		escala = 0.7
	
	if numero_de_mimico == 3:
		posicion_final = Vector2(459, -1171.0)
	if numero_de_mimico == 3:
		frame = 4
	if numero_de_mimico == 3:
		escala = 1.2
	
	direccion.y = 1
	print("Moviendo nivel %s" % numero_de_mimico)
	await Globales.nodo_animacion_luz.animation_finished
	print("Movido nivel %s" % numero_de_mimico)
	direccion.y = 0
	animacion_mimico.stop()
	animacion_mimico.animation = "mimico_objetos"
	animacion_mimico.frame = frame
	position = posicion_final
	scale = Vector2(escala,escala)

func _physics_process(delta):
	#cambia la skin del enemigo en relacion al nivel
	#var direction_enemigo: Vector2
	#if numero_de_mimico == Globales.estado_nivel:
		#if Globales.movimientoEnemigo == true:
			#direction_enemigo.y = 1
			#velocity = direction_enemigo * velo_mimico
			#move_and_slide()
		#else:
			#position = Vector2(973, 567)
			#animacion_mimico.animation = "mimico_objetos"
			#animacion_mimico.frame = 4
			#set_scale(Vector2(0.7,0.7))
	velocity = direccion * velo_mimico
	move_and_slide()
	if Globales.estado_nivel == numero_de_mimico:
		if Globales.enemigo_matado == true:
			queue_free()

## Se ejecuta cuando se emite la señal nivel_cambiado.
##
## Comprueba si el identificador del Mimico coincide
## con el nivel actual y, en caso afirmativo,
## ejecuta la función que lo esconde.
func _on_gameplay_niveles_nivel_cambiado():
	print(numero_de_mimico == Globales.estado_nivel)
	if numero_de_mimico == Globales.estado_nivel:
		_esconder_mimico()

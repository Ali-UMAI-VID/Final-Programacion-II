extends Node2D

## Clase que representa las puertas que permiten
## avanzar entre los niveles del juego.
##
## Controla la interacción del jugador con las puertas,
## la animación de apertura, la eliminación del cuerpo
## de la puerta y el acceso a la siguiente sala.
class_name PuertaNivel

## Indica si el jugador se encuentra dentro
## del área de interacción de la puerta.
var dentro_de_area : bool = false

## Identificador de la puerta relacionado
## con el nivel correspondiente.
@export var numero_puerta : int = 0

## Referencia al sprite encargado de reproducir
## la animación de la puerta.
@onready var sprite_puerta:AnimatedSprite2D = $SpritePuerta

## Referencia al cuerpo físico de la puerta,
## encargado de bloquear el paso del jugador.
@onready var cuerpo_puerta:StaticBody2D = $CuerpoPuerta

## Referencia al área que detecta la interacción
## con la animación de iluminación.
@onready var area_puerta_animacion_luz:Area2D = $AreaPuertaAnimacionLuz

func _physics_process(delta):
	if Input.is_action_just_pressed("accion") and dentro_de_area == true:
		Globales.movimiento_lateral_activado = false
		sprite_puerta.play("Moviendose")
		await sprite_puerta.animation_finished
		Globales.movimiento_lateral_activado = true
		if cuerpo_puerta: cuerpo_puerta.queue_free()
		print(Globales.estado_nivel)
		Globales.enemigo_matado = false
		dentro_de_area = false
		#print(Globales.enemigo_matado)




## Detecta el ingreso del jugador al área encargada
## de iniciar la transición hacia el siguiente nivel.
##
## Incrementa el nivel actual, ejecuta la transición
## de la escena de nivel y elimina el área de detección
## para evitar que se active nuevamente.
func _on_area_puerta_animacion_luz_area_entered(area):
	if area.is_in_group("Jugador"):
		Globales.estado_nivel += 1
		print(Globales.estado_nivel)
		Globales.nodo_nivel.pasaje_de_nivel()
		area_puerta_animacion_luz.queue_free()

## Detecta el ingreso del jugador al área de la puerta.
##
## Comprueba si el área pertenece al grupo "Jugador",
## si el enemigo fue derrotado y si el identificador
## de la puerta coincide con el nivel actual.
## En caso afirmativo, habilita la interacción con la puerta.
func _on_area_puerta_area_entered(area):
	if area.is_in_group("Jugador"):
		if Globales.enemigo_matado == true:
			if numero_puerta == Globales.estado_nivel:
				dentro_de_area = true

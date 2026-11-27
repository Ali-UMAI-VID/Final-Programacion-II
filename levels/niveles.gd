extends Node2D

## Clase que administra el funcionamiento y las transiciones
## entre los niveles del juego.
##
## Controla la cámara del jugador, las animaciones de iluminación,
## la inicialización del nivel y el pasaje entre las distintas salas.
## También emite una señal para notificar el cambio de nivel.
class_name Nivel

## Señal que se emite cuando se produce un cambio de nivel.
##
## Permite notificar a otros nodos que el nivel actual
## ha cambiado.
signal nivel_cambiado

## Referencia a la animación encargada de controlar
## la iluminación de la sala.
@onready var animacion_sala_luz = $Animacion_Sala_Luz

## Referencia al nodo principal de la escena de nivel.
@onready var gameplay_niveles = $"."

## Referencia a la cámara del jugador.
@onready var camera_sala_jug: Camera2D  = $Jugador/CameraSalaJug

## Referencia al nodo del jugador.
@onready var jugador = $Jugador

## Función que se ejecuta una solo vez al principio de la escena
func _ready():
	Globales.nodo_nivel = self
	Globales.nodo_animacion_luz = animacion_sala_luz
	print(Globales.nodo_nivel)
	Globales.estado_nivel += 1
	pasaje_de_nivel()

## Prepara el pasaje al nivel actual.
##
## Emite la señal nivel_cambiado, modifica la posición
## de la cámara según el nivel, reproduce la animación
## inicial de iluminación y ajusta la cámara al jugador.
## Durante la transición, deshabilita el movimiento lateral.
func pasaje_de_nivel():
	nivel_cambiado.emit()
	if Globales.estado_nivel == 1:
		camera_sala_jug.position.y -= 363.0
	if Globales.estado_nivel == 2:
		camera_sala_jug.position.y -= 1300.0
	if Globales.estado_nivel == 3:
		camera_sala_jug.position.y -= 1350.0
	if Globales.estado_nivel == 4:
		camera_sala_jug.position.y -= 3300.0

		
	camera_sala_jug.position.x = 1315.0
	animacion_sala_luz.play("Animacion_luz_inicial")
	camera_sala_jug.reparent(gameplay_niveles)
	camera_sala_jug.zoom.x = 1
	camera_sala_jug.zoom.y = 1
	#print(camera_sala_jug.position.x)
	#print(camera_sala_jug.position.y)
	Globales.movimiento_lateral_activado = false
	
	#Globales.apagar_luz_sala = true
	
	await animacion_sala_luz.animation_finished
	
	camera_sala_jug.reparent(jugador)
	camera_sala_jug.position.x = 0
	camera_sala_jug.position.y = 0
	camera_sala_jug.zoom.x = 3
	camera_sala_jug.zoom.y = 3
	Globales.movimiento_lateral_activado = true
	
	return

extends Node2D

## Clase que representa los objetos físicos del escenario.
##
## Permite determinar el tipo de objeto mediante una variable
## y modificar el frame del sprite correspondiente.
## También ajusta la escala y posición de determinados objetos.
class_name Objetos_reales

## Identificador del tipo de objeto que determina
## el frame correspondiente de su sprite.
@export var tipo_objeto : int

## Referencia a los frames del sprite del objeto,
## ubicado dentro del StaticBody2D.
@onready var frames_objetos = $StaticBody2D/FramesObjetos

func _physics_process(delta):
	frames_objetos.frame = tipo_objeto
	#frames_objetos.animation = "Tipos_objetos_" + str(numero_animacion)
	#cambia el tamaño por el frame
	if tipo_objeto == 3:
		scale = Vector2(0.5,0.5)
		position = Vector2(1188.0, 631)

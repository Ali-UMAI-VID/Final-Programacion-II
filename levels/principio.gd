extends Node2D

## Clase que controla el ingreso inicial al nivel.
##
## Detecta el ingreso del jugador a la puerta inicial
## y realiza el cambio hacia la escena del nivel
## mediante una PackedScene.
class_name PrincipioNivel


## Referencia al jugador que debe ingresar
## al nivel para activar el cambio de escena.
@export var jugador : Player

## Escena del nivel que se cargará al ingresar.
@export var niveles : PackedScene

## Detecta el ingreso del jugador al área de la puerta
## y realiza el cambio hacia la escena del nivel.
##
## Comprueba que el cuerpo que ingresó corresponda
## a un Player y, en caso afirmativo, carga la escena
## asignada en la variable niveles.
func _on_puerta_body_entered(body):
	if not body is Player: return
	get_tree().change_scene_to_packed(niveles)
	

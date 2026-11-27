extends Node

## Clase encargada de administrar los estados del jugador.
##
## Permite inicializar un estado, mantener una referencia
## al estado actual y realizar transiciones entre los distintos
## estados mediante sus funciones de entrada y salida.
class_name MaquinaEstado

## Estado que se asignará inicialmente a la máquina de estados.
@export var estado_inicial : Estado

## Estado que se encuentra activo actualmente.
@onready var estado : Estado = estado_inicial

## Referencia al nodo del jugador que utiliza esta máquina de estados asignandolo como padre.
@onready var player : Player = get_parent()

## Realiza una transición hacia otro estado.
##
## Obtiene el estado solicitado a partir de su nombre,
## ejecuta la función de salida del estado actual,
## asigna el nuevo estado y ejecuta su función de entrada.
##
## nombre del nodo correspondiente
## al estado al que se desea realizar la transición.
func transcicionar(nombre_estado : String):
	var nuevo_estado : Estado = get_node(nombre_estado)
	estado.salida()
	estado = nuevo_estado
	estado.entrada()

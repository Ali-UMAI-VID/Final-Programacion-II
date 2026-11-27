extends Node

## Clase base de los estados del jugador.
##
## Define la estructura general que deben implementar
## los estados del jugador, proporcionando las funciones
## de entrada y salida y una referencia a la máquina de estados.
class_name Estado

## Referencia a la máquina de estados que controla este estado.
@onready var maquina : MaquinaEstado = get_parent()

## Función que se ejecuta cuando el estado comienza.
##
## Se utiliza para inicializar las acciones que deben realizarse
## al ingresar a un estado específico.
func entrada():
	pass

## Función que se ejecuta cuando el estado termina.
##
## Se utiliza para finalizar o restablecer las acciones
## realizadas durante el estado.
func salida():
	pass

## Función que ejecuta la lógica del estado durante su procesamiento.
##
## Permite actualizar comportamientos y evaluar condiciones
## mientras el estado se encuentra activo.
func proceso(_delta):
	pass

#Estado -> entrada() -> salida() -> process()

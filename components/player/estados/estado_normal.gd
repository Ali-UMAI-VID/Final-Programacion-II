extends Estado

## Clase que representa el estado normal del jugador.
##
## Hereda de Estado y controla las animaciones de movimiento
## y quietud, además de detectar la acción de ataque
## para realizar una transición hacia otro estado.
class_name EstadoNormal

## Las animaciones del jugador.
@onready var animacion_jugador = $"../../AnimacionJugador"

## Referencia al nodo principal del jugador.
@onready var jugador = $"../.."

## Inicializa el estado normal del jugador.
##
## Habilita el movimiento lateral al ingresar a este estado.
func entrada():
	Globales.movimiento_lateral_activado = true

func proceso(_delta):
	if jugador.velocity.length() > 0:	#lenght es la distancia a diferencia de 0
		animacion_jugador.play("caminando")
	else:
		animacion_jugador.play("quieto")
	
	if Input.is_action_just_pressed("attack"):
		maquina.transcicionar("EstadoAtaque")
		return

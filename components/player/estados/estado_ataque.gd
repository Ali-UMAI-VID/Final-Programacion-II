extends Estado

## Clase que representa el estado de ataque del jugador.
##
## Hereda de Estado y se encarga de gestionar la animación
## de ataque, la detección de la espada, la durabilidad
## y las interacciones con los objetos y enemigos.
class_name EstadoAtaque

##Variable de animacion_jugador
@onready var animacion_jugador : AnimatedSprite2D = $"../../AnimacionJugador"

##Variable de area espada
@onready var area_espada : Area2D = $"../../AreaEspada"

##Variable de durabilidad del arma
## Variable para saber si perdio los tres intentos del jugador para saber la posicion del mimico
var durabilidad: int = 3

##Función donde al ingresar al al estado vuelve falso la variable global,
##reproduce la animacion de ataque y hasta que termine transiciona al estado normal
func entrada():
	Globales.movimiento_lateral_activado = false
	animacion_jugador.play("ataque")
	await animacion_jugador.animation_finished
	maquina.transcicionar("EstadoNormal")

func _physics_process(delta):
	#el area esta activa mientras este llamado el estadoAtaque
	area_espada.monitoring = maquina.estado == self

func proceso(_delta):
		if durabilidad <= 0:
			durabilidad = 0

##Funcion donde el area de la espada detecta si el area entrante pertenece a los grupos globales de "Objetos" o "Mimico"
func _on_area_espada_area_entered(area):
	if area.is_in_group("Objetos"):
		durabilidad -= 1
		if durabilidad <= 0:
			durabilidad = 0
		area.get_parent().queue_free()
		print(durabilidad)

	if area.is_in_group("Mimico"):
		Globales.enemigo_matado = true
		print("si mato enemigo")

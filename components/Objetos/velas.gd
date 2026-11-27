extends StaticBody2D

## Clase que representa los distintos tipos de fuentes
## de iluminación del escenario.
##
## Controla la intensidad de las luces, la apariencia
## de sus sprites y las interacciones del jugador
## con las velas y antorchas mediante interpolaciones Tween.
class_name TiposDeluz

## Referencia a la luz PointLight2D de la vela.
@onready var punto_de_luz_vela: PointLight2D = $PuntoDeLuzVela


## Intensidad de la luz de la vela.
@export var fuerza_vela : float = 0

## Referencia a la luz PointLight2D de la antorcha.
@onready var punto_de_luz_antorcha: PointLight2D = $PuntoDeLuzAntorcha

## Intensidad de la luz de la antorcha.
@export var fuerza_antorcha : float = 0

## Referencia al sprite animado que representa
## visualmente el estado de las luces.
@onready var sprite_luz: AnimatedSprite2D = $SpriteLuz

## Identificador del tipo de iluminación
## que determina qué luz puede interactuar.
@export var tipo_luz: int = 0

func _physics_process(delta):
	punto_de_luz_vela.energy = fuerza_vela
	punto_de_luz_antorcha.energy = fuerza_antorcha
	if fuerza_vela == 0:
		sprite_luz.frame = 0
	if fuerza_vela > 0:
		sprite_luz.frame = 1
	if fuerza_antorcha == 0 and tipo_luz >= 2:
		sprite_luz.frame = 2
	if fuerza_antorcha > 0 and tipo_luz >= 2:
		sprite_luz.frame = 3

func _on_area_antorcha_area_entered(area):
	if area.is_in_group("Jugador"):
		if tipo_luz == 2:
			var tween_luz = create_tween()
			tween_luz.set_trans(Tween.TRANS_CUBIC)
			tween_luz.tween_property(self,"fuerza_antorcha",1.8,0.5)
			if fuerza_antorcha >= 1.8:
				fuerza_antorcha= 1.8

func _on_area_antorcha_area_exited(area):
	if area.is_in_group("Jugador"):
		if sprite_luz.frame == 3:
			var tween_luz = create_tween()
			tween_luz.set_trans(Tween.TRANS_CUBIC)
			tween_luz.tween_property(self,"fuerza_antorcha",0.0,0.5)
			if fuerza_antorcha >= 0:
				fuerza_antorcha= 0

func _on_area_vela_area_entered(area):
	if area.is_in_group("Jugador"):
		if tipo_luz == 0:
			var tween_luz = create_tween()
			tween_luz.set_trans(Tween.TRANS_CUBIC)
			tween_luz.tween_property(self,"fuerza_vela",1.8,0.5)
			if fuerza_vela >= 1.8:
				fuerza_vela = 1.8


func _on_area_vela_area_exited(area):
	if area.is_in_group("Jugador"):
		if sprite_luz.frame == 1:
			var tween_luz = create_tween()
			tween_luz.set_trans(Tween.TRANS_CUBIC)
			tween_luz.tween_property(self,"fuerza_vela",0.0,0.5) #a que valor va a ir y cuanto tiempo
			if fuerza_vela <= 0:
				fuerza_vela = 0

extends Node

##Variable global para saber si la espada colisiono con el mimico durante el estado_espada del jugador.
## Si el jugador acierta golpeandole con la espada al mimico esta variable es verdadera. Al pasar por la puerta y borra la colision de la puerta esta variable vuelve a ser falsa.
var enemigo_matado = false

## Variable global para saber el nivel donde esta el jugador 
## Se suma 1 cuando entra en la escena del nivel y cuando se activa la animacion de la luz en la sala.
var estado_nivel: int = 0

## Variable que es la clase nivel para usar sus funciones dentro de otros nodos.
var nodo_nivel : Nivel

## Variable que es la animacion_sala_luz.
## Pregunta de enemigo si la animacion terminó para tener otro estado.
var nodo_animacion_luz : AnimationPlayer

## Variable para controlar si el jugador se puede mover o no
## Variable que se vuelve falsa al presionar para abrir la puerta, al atacar y sl iniciar la animacion de luz.
var movimiento_lateral_activado : bool = true

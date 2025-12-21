extends Node

var time = 0.0
var best_time = 0.0

var SPAWN_TIME = 0.4

var MAXSPEED = -600
var MINSPEED = -200

var MAXACCELERATION = -1
var MINACCELERATION = 1

var GRAVITY = 980.0
var JUMP_VELOCITY = -3000.0
var DRAG_COEFFICIENT = 0.005  

var QUICKSTART = true

signal Death

signal Rebirth

extends Area2D
@export var Pos: float
@onready var row_collision: CollisionShape2D = $RowCollision
@onready var line: ColorRect = $Line
@onready var line_2: ColorRect = $Line2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.Pos = global_position.x - row_collision.shape.size.x*2.5
	line.position.x -= Trackcontroller.EditorRowDistance
	line_2.position.x += Trackcontroller.EditorRowDistance

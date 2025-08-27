extends Node


func get_points() -> Array:
	return get_children().map(func(point: Marker2D): return point.position).filter(func(pos: Vector2): return pos.y > 150)  # Evita zona de UI

extends Control


@onready var anim = $Margin/VBox/logo/logoAnimation

func _ready():
	anim.play("fade_in")

func _on_play_pressed() -> void:
	get_tree().change_scene_to_packed(preload("res://main.tscn"))


func _on_quit_pressed() -> void:
	get_tree().quit()
	

	

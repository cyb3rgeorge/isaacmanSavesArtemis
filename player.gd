extends CharacterBody2D

var landingCount = 0

func _landingVisibility():
	if landingCount == 0:
		$"../LandedHLS1".visible = true
	elif landingCount == 1:
		$"../LandedHLS2".visible = true
	elif landingCount == 2: 
		$"../LandedHLS3".visible = true
	elif landingCount == 3: 
		$"../LandedHLS4".visible = true
	elif landingCount == 4: 
		$"../LandedHLS5".visible = true

func _physics_process(delta):
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * 400
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("hls") and not $CapturedHLS.visible:
		area.queue_free()
		$CapturedHLS.visible = true
	if area.is_in_group("landingSite") and $CapturedHLS.visible:
		$CapturedHLS.visible = false
		_landingVisibility()
		landingCount += 1
		$"../CanvasLayer/LandingCounter".text = "Landings: " +str(landingCount)
	if landingCount == 5:
		$"../CanvasLayer/MissionSuccess".visible = true
		$"../EndTimer".start()
	
func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")

extends Control

var target_scene_path

var loading_status : int
var progress : Array[float]
@onready var flag : bool = true
var _done : bool = false

@onready var progress_bar: ProgressBar = $MarginContainer/ProgressBar

func _ready() -> void:
	target_scene_path = String(Global.loading_scene_path)
	print(typeof(target_scene_path), " | ", typeof(Global.loading_scene_path))
	
	print("LOADING SCENE: ", target_scene_path)
	
	if !target_scene_path or target_scene_path == "":
		print("NO TARGET SCENE")
		return
	
	ResourceLoader.load_threaded_request(target_scene_path)

func _process(_delta: float) -> void:
	print("PATH IN PROCESS: ", target_scene_path)
	loading_status = ResourceLoader.load_threaded_get_status(target_scene_path, progress)
	loading()

func loading():
	if _done:
		return
	
	match loading_status:
		ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			progress_bar.value = progress[0] * 100
		
		ResourceLoader.THREAD_LOAD_LOADED:
			_done = true
			if flag:
				progress_bar.value = [96, 97, 98, 99, 100].pick_random()
				flag = false
			
			if not is_inside_tree():
				return
			
			await get_tree().create_timer(0.5).timeout
			
			if not is_inside_tree():
				return
			
			get_tree().change_scene_to_packed(ResourceLoader.load_threaded_get(target_scene_path))
		
		ResourceLoader.THREAD_LOAD_FAILED:
			print("LOADING ERROR")

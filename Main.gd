extends Node3D

var ball: MeshInstance3D
var player: MeshInstance3D
var camera_3d: Camera3D

func _ready():
	create_field()
	create_player()
	create_ball()
	create_camera()

func create_field():
	var field = MeshInstance3D.new()
	var mesh = BoxMesh.new()
	mesh.size = Vector3(30, 0.2, 20)
	field.mesh = mesh
	field.position.y = -0.1

	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color(0.48, 0.32, 0.18)
	field.material_override = mat
	add_child(field)

func create_player():
	player = MeshInstance3D.new()
	var mesh = CapsuleMesh.new()
	mesh.radius = 0.45
	mesh.height = 1.8
	player.mesh = mesh
	player.position = Vector3(0, 1, 3)

	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color(0.08, 0.08, 0.08)
	player.material_override = mat
	add_child(player)

func create_ball():
	ball = MeshInstance3D.new()
	var mesh = SphereMesh.new()
	mesh.radius = 0.35
	mesh.height = 0.7
	ball.mesh = mesh
	ball.position = Vector3(0, 0.4, 1.5)

	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color.WHITE
	ball.material_override = mat
	add_child(ball)

func create_camera():
	camera_3d = Camera3D.new()
	camera_3d.position = Vector3(0, 13, 17)
	camera_3d.look_at(Vector3(0, 0, 0))
	add_child(camera_3d)
	camera_3d.current = true

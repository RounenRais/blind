@tool
extends Node
## Drop this node into any scene that uses the kit. When the game runs, every
## StandardMaterial3D under the target node is swapped for the PSX shader
## (vertex snapping + affine texture warping). Tick apply_in_editor to preview it
## in the editor too (the swap is not saved into your scene).

@export var target_path: NodePath = ^".."
@export var snap_resolution := 160.0
@export_range(0.0, 1.0) var affine_amount := 1.0
@export var apply_in_editor := false

const LIT := preload("res://Godot/psx_lit.gdshader")
const CUT := preload("res://Godot/psx_cutout.gdshader")
var _cache := {}


func _ready() -> void:
	if Engine.is_editor_hint() and not apply_in_editor:
		return
	var root := get_node_or_null(target_path)
	if root:
		apply_to(root)


func apply_to(n: Node) -> void:
	if n is MeshInstance3D and n.mesh:
		for i in n.mesh.get_surface_count():
			var m = n.get_active_material(i)
			if m is StandardMaterial3D:
				n.set_surface_override_material(i, _convert(m))
	for c in n.get_children():
		apply_to(c)


func _convert(m: StandardMaterial3D) -> ShaderMaterial:
	if _cache.has(m):
		return _cache[m]
	var cut := m.transparency != BaseMaterial3D.TRANSPARENCY_DISABLED
	var s := ShaderMaterial.new()
	s.shader = CUT if cut else LIT
	s.set_shader_parameter("albedo_tex", m.albedo_texture)
	s.set_shader_parameter("albedo_color", m.albedo_color)
	s.set_shader_parameter("snap_resolution", snap_resolution)
	s.set_shader_parameter("affine_amount", affine_amount)
	if not cut and m.emission_enabled:
		var et: Texture2D = m.emission_texture if m.emission_texture else m.albedo_texture
		s.set_shader_parameter("emission_tex", et)
		s.set_shader_parameter("emission_color", m.emission)
		s.set_shader_parameter("emission_energy", max(m.emission_energy_multiplier, 1.0))
	_cache[m] = s
	return s

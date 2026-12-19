extends Node3D

func _ready() -> void:
var g := StaticBody3D.new()
var m := MeshInstance3D.new()
var b := BoxMesh.new()
b.size = Vector3(200, 1, 200)
m.mesh = b
g.add_child(m)
add_child(g)

var p := CharacterBody3D.new()
p.position = Vector3(0, 2, 0)
var pm := MeshInstance3D.new()
pm.mesh = CapsuleMesh.new()
p.add_child(pm)
var c := Camera3D.new()
c.position = Vector3(0, 5, 10)
c.look_at(Vector3.ZERO)
p.add_child(c)
add_child(p)

var hud := CanvasLayer.new()
var lbl := Label.new()
lbl.text = "GTA 3D"
hud.add_child(lbl)
add_child(hud)

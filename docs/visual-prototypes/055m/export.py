"""Blender background export of Hank.blend. Never save the temporary scene."""
import bpy
from collections import defaultdict
from mathutils import Matrix

ops = bpy.ops.object
ops.select_all(action='DESELECT')
for obj in bpy.data.collections["Hank | Foreman"].objects:
    if obj.type in {"MESH", "CURVE"}:
        obj.select_set(True)
bpy.context.view_layer.objects.active = bpy.context.selected_objects[0]
ops.convert(target='MESH')
groups = defaultdict(list)
for obj in bpy.context.selected_objects:
    name = obj.name.split(".")[0]
    group = obj.parent.name
    if group.startswith("Leg"):
        group = "Legs"
    elif name in {"Hand", "Thumb"}:
        group = group.replace("Arm", "Palm")
    elif name in {"Brow", "Smile", "Teeth", "Tongue"}:
        group = obj.name.replace(".001", "Left")
    group = group.replace(" -1", "Right").replace(" 1", "Left")
    groups[group].append(obj)
    mesh = obj.data
    colors = mesh.color_attributes.new(name="Color", type='BYTE_COLOR', domain='CORNER')
    for item in colors.data:
        item.color = obj.active_material.diffuse_color
    mesh.materials.clear()
    transform = obj.matrix_world.copy()
    obj.parent = None
    obj.matrix_world = Matrix.Identity(4)
    mesh.transform(Matrix.Scale(.252, 4) @ transform)

for name, members in groups.items():
    ops.select_all(action='DESELECT')
    for obj in members:
        obj.select_set(True)
    bpy.context.view_layer.objects.active = members[0]
    if len(members)>1:
        ops.join()
    obj = members[0]
    obj.name = obj.data.name = "Hank" + name
    ops.origin_set(type='ORIGIN_GEOMETRY', center='BOUNDS')
    obj.data.calc_loop_triangles()
    count = len(obj.data.loop_triangles)
    assert count < 20000
    print(obj.name, count, obj.location, obj.dimensions)
    groups[name] = obj
for obj in groups.values():
    obj.select_set(True)
bpy.ops.export_scene.fbx(filepath=bpy.path.abspath("//Hank.fbx"), use_selection=True,
    object_types={'MESH'}, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
    apply_scale_options='FBX_SCALE_UNITS', colors_type='SRGB', bake_anim=False)

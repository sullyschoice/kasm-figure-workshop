"""Build time: turn on the add-ons and save preferences and a millimeter scene as the session's defaults."""
import addon_utils
import bpy
import figure_tools

ADDONS = ("bl_ext.system.mcp", "bl_ext.system.click_joints", "bl_ext.system.print3d_toolbox",
          "bl_ext.system.ThreeMF_io", "rigify")
for name in ADDONS:
    bpy.ops.preferences.addon_enable(module=name)
    assert addon_utils.check(name) == (True, True), name

prefs = bpy.context.preferences
prefs.view.show_splash = False
# Blender calls anything on the network "online", even the connector's port on this computer
prefs.system.use_online_access = True
for repo in prefs.extensions.repos:
    repo.use_sync_on_startup = False
bpy.ops.wm.save_userpref()

for ob in list(bpy.data.objects):
    bpy.data.objects.remove(ob)
figure_tools.setup_scene()
for screen in bpy.data.screens:
    for area in screen.areas:
        if area.type == "VIEW_3D":
            view = area.spaces.active
            view.clip_start, view.clip_end = 0.1, 10000
            view.overlay.grid_scale = 10
            view.region_3d.view_distance = 450
            view.region_3d.view_location = (0, 0, 90)
            view.show_region_ui = True
bpy.ops.wm.save_homefile()

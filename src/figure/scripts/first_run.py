"""Runs in the user's Blender once, after 299 Tools was downloaded: turns it on and remembers it."""
import bpy

bpy.ops.preferences.addon_enable(module="addon_299_tools_7set")
bpy.ops.wm.save_userpref()

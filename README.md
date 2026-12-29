# Figure Workshop for Kasm Workspaces

A Kasm workspace for turning a sculpted or AI-generated character into a printable figure with working joints. It runs [Blender](https://www.blender.org/) next to [Claude Code](https://claude.com/product/claude-code), connected with Blender's own connector, so Claude can work in the scene while you watch.

## What's included

- Blender 5.2 LTS, set up in millimeters
- [Blender's connector](https://www.blender.org/lab/mcp-server/) for Claude, already connected
- [Click Joints](https://extensions.blender.org/add-ons/click-joints/): ball joints and pins, with a check for thin walls
- [3D Print Toolbox](https://extensions.blender.org/add-ons/print3d-toolbox/) and [3MF import and export](https://extensions.blender.org/add-ons/threemf-io/) with paint colors
- [299 Tools](https://299modelworks.com/en/tools/299-tools-for-blender/), downloaded from its author the first time Blender starts
- `figure_tools`, a small Python helper for the usual steps, which Claude uses
- Google Chrome, GIMP and nomacs

## Using it

1. Make a 3D model of the character with an image-to-3D tool such as TRELLIS.2 or Hunyuan3D, or use any STL, GLB, OBJ or 3MF.
2. Start the workspace. Blender opens on the left and Claude Code on the right.
3. Sign in to Claude Code with your own Claude account or API key.
4. Put the model in `~/Figures/my-figure/references` and tell Claude what you want, for example "make this a 200 mm figure with joints at the neck, shoulders and hips".

The parts are saved in `~/Figures/my-figure/exports`. No slicer is included; open them in Bambu Studio or OrcaSlicer. Print the joint test strip first, since the best clearance differs per printer. Use a persistent profile to keep your work.

The free version of Click Joints has no elbow or knee hinges. If you buy Click Joints Pro, install it in Blender's preferences and turn the free one off.

## Settings

| Variable | Default | Purpose |
|---|---|---|
| `FIGURE_PROJECT_DIR` | `~/Figures/my-figure` | Project folder to open |
| `GET_299_TOOLS` | `1` | Set to `0` to skip downloading 299 Tools |
| `DISABLE_CUSTOM_STARTUP` | not set | Set to any value to start with an empty desktop |

Give the workspace 4 CPU cores and 8 GB of memory. A GPU makes the 3D view smoother but isn't needed.

## Image tags

| Tag | Kasm version |
|---|---|
| `1.20.0-rolling` | 1.20 and newer |
| `1.19.0-rolling`, `latest` | 1.19 and older |

Images are rebuilt monthly. Blender and the included add-ons are free software under the GNU GPL. This is an unofficial image, not made or supported by the Blender Foundation or the add-on authors.

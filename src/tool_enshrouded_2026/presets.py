"""Named sample presets. Values are examples for the write-up."""

PRESETS = {
    'Shroud Route': 'Preset Shroud Route on the Enshrouded page.',
    'Craft Planner': 'Preset Craft Planner on the Enshrouded page.',
    'Base Planner': 'Preset Base Planner on the Enshrouded page.',
}


def names():
    return list(PRESETS)


def get(name):
    return PRESETS[name]
# duux-a7fb

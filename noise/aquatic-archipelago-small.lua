local presets = data.raw["map-gen-presets"].default

local archipelago_small = table.deepcopy(presets["mn-aquatic-archipelago"])
archipelago_small.order = "za"
archipelago_small.basic_settings.autoplace_controls["mn-aquatic-island-density"] = {
    frequency = 1.25, -- The frequency needs to be higher to show up in game lower. Don't ask me why, I don't know.
    size = 0.5
}

archipelago_small.basic_settings.autoplace_controls["mn-aquatic-island-start"] = {
    frequency = 0.3, -- The frequency needs to be higher to show up in game lower. Don't ask me why, I don't know.
    size = 1.5
}

presets["mn-aquatic-archipelago-small"] = archipelago_small
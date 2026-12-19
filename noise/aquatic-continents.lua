local presets = data.raw["map-gen-presets"].default

local continents = table.deepcopy(presets["mn-aquatic-archipelago"])
continents.order = "za"

continents.basic_settings.autoplace_controls["mn-aquatic-island-density"] = {
    frequency = 0.1, -- The frequency needs to be higher to show up in game lower. Don't ask me why, I don't know.
    size = 6
}

continents.basic_settings.autoplace_controls["mn-aquatic-spawner"] = {
    frequency = 1.5,
    size = 2
}

continents.basic_settings.autoplace_controls["enemy-base"] = {
    frequency = 2,
    size = 2
}

presets["mn-aquatic-continents"] = continents
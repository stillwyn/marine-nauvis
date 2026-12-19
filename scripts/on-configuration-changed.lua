local aquatic_enemy = require("aquatic-enemy")

local function fix_autoplace()
    local surface = game.surfaces["nauvis"]
    local mgs = surface.map_gen_settings

    local spawner = "mn-aquatic-spawner"

    mgs.autoplace_settings.entity.settings[spawner] =
        mgs.autoplace_settings.entity.settings[spawner] or {}

    mgs.autoplace_controls["mn-aquatic-spawner"] =
        mgs.autoplace_controls["mn-aquatic-spawner"] or {
            frequency = 1,
            size = 1
        }

    surface.map_gen_settings = mgs
end

local function handle_configuration_changed()
    fix_autoplace()

    aquatic_enemy.handle_aquatic_enemy()
end

script.on_configuration_changed(handle_configuration_changed)
require("prototypes.aquatic.aquatic-enemies-util")
require("prototypes.aquatic.aquatic-enemies")
require("prototypes.aquatic.aquatic-noise")
require("prototypes.aquatic.aquatic-tile")
require("prototypes.aquatic.aquatic-wall-iron")
require("prototypes.aquatic.aquatic-wall-plastic")
require("prototypes.entity.corpse")
require("prototypes.entity.decoratives")
require("prototypes.entity.nests")
require("prototypes.entity.projectiles")
require("prototypes.aquatic.aquatic-factoriopedia")

require("noise.aquatic-generation")

data:extend({
    {
        type = "autoplace-control",
        name = "mn-aquatic-spawner",
        category = "enemy",
        richness = false,
        order = "b"
    }
})

local nauvis = data.raw.planet.nauvis

nauvis.map_gen_settings.autoplace_controls["mn-aquatic-spawner"] = {
    frequency = 1,
    size = 1
}

local entity_settings = nauvis.map_gen_settings.autoplace_settings.entity
entity_settings.settings["mn-aquatic-spawner"] = {}
data:extend({
    {
        type = "autoplace-control",
        name = "mn-aquatic-island-density",
        category = "terrain",
        richness = false,
        order = "aa"
    },
    {
        type = "autoplace-control",
        name = "mn-aquatic-island-harbor",
        category = "terrain",
        richness = false,
        order = "ab"
    },
    {
        type = "autoplace-control",
        name = "mn-aquatic-island-start",
        category = "terrain",
        richness = false,
        order = "ac"
    }
})

local nauvis = data.raw.planet.nauvis
nauvis.map_gen_settings.autoplace_controls["mn-aquatic-island-density"] = {
    frequency = 1,
    size = 1
}
nauvis.map_gen_settings.autoplace_controls["mn-aquatic-island-harbor"] = {
    frequency = 1,
    size = 1
}
nauvis.map_gen_settings.autoplace_controls["mn-aquatic-island-start"] = {
    frequency = 1,
    size = 1
}
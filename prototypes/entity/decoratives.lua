data:extend{
  {
    name = "mn-aquatic-spawner-slime",
    type = "optimized-decorative",
    order = "XxX[decorative]-a[grass]-b[carpet]",
    collision_mask = {layers={ground_tile=true}, colliding_with_tiles_only=true}, -- allow on deeper water (which has doodad=true)
    collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
    render_layer = "decals",
    tile_layer = 10, -- above water tiles, blow land tiles
    -- opacity_over_water = decal_opacity_over_water,
    pictures =
    {
      {
        filename = "__marine-nauvis__/graphics/decorative/aquatic-spawner-slime/spawning-foam-0000.png",
        width = 768,
        height = 768,
        shift = util.by_pixel(0, 0),
        scale = 0.5
      },
      {
      filename = "__marine-nauvis__/graphics/decorative/aquatic-spawner-slime/spawning-foam-0001.png",
      width = 768,
      height = 768,
      shift = util.by_pixel(0, 0),
      scale = 0.5
    },
    {
      filename = "__marine-nauvis__/graphics/decorative/aquatic-spawner-slime/spawning-foam-0002.png",
      width = 768,
      height = 768,
      shift = util.by_pixel(0, 0),
      scale = 0.5
    },
    {
      filename = "__marine-nauvis__/graphics/decorative/aquatic-spawner-slime/spawning-foam-0003.png",
      width = 768,
      height = 768,
      shift = util.by_pixel(0, 0),
      scale = 0.5
    },
    {
      filename = "__marine-nauvis__/graphics/decorative/aquatic-spawner-slime/spawning-foam-0004.png",
      width = 768,
      height = 768,
      shift = util.by_pixel(0, 0),
      scale = 0.5
    },
    {
      filename = "__marine-nauvis__/graphics/decorative/aquatic-spawner-slime/spawning-foam-0005.png",
      width = 768,
      height = 768,
      shift = util.by_pixel(0, 0),
      scale = 0.5
    },
    {
      filename = "__marine-nauvis__/graphics/decorative/aquatic-spawner-slime/spawning-foam-0006.png",
      width = 768,
      height = 768,
      shift = util.by_pixel(0, 0),
      scale = 0.5
    },
    }
  },
}
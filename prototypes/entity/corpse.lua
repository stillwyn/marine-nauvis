data:extend{
  {
    type = "corpse",
    name = "mn-aquatic-spawner-corpse",
    hidden_in_factoriopedia = true,
    flags = {"placeable-neutral", "placeable-off-grid", "not-on-map"},
    icon = "__marine-nauvis__/graphics/icons/gleba-spawner.png",
    collision_box = {{-1.35, -1.35}, {1.35, 1.35}},
    collision_mask = {layers={}, colliding_with_tiles_only=true}, -- can go in water
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selectable_in_game = false,
    dying_speed = 0.015,
    time_before_removed = 15 * 60 * 60,
    subgroup="corpses",
    order = "c[corpse]-d[gleba-enemies-corpses]-a[spawner]",
    animation =
    {
      filename = "__marine-nauvis__/graphics/entity/aquatic-spawner/aquatic-spawner-corpse.png",
      frame_count = 1,
      direction_count = 1,
      width = 448,
      height = 448,
      scale = 2.7 -- 0.9, 2.7
    }
  },
  {
    type = "corpse",
    name = "mn-aquatic-spawner-corpse-medium",
    hidden_in_factoriopedia = true,
    flags = {"placeable-neutral", "placeable-off-grid", "not-on-map"},
    icon = "__marine-nauvis__/graphics/icons/gleba-spawner.png",
    collision_box = {{-1.35, -1.35}, {1.35, 1.35}},
    collision_mask = {layers={}, colliding_with_tiles_only=true}, -- can go in water
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selectable_in_game = false,
    dying_speed = 0.015,
    time_before_removed = 15 * 60 * 60,
    subgroup="corpses",
    order = "c[corpse]-d[gleba-enemies-corpses]-a[spawner]",
    animation =
    {
      filename = "__marine-nauvis__/graphics/entity/aquatic-spawner/aquatic-spawner-corpse.png",
      frame_count = 1,
      direction_count = 1,
      width = 448,
      height = 448,
      scale = 1.6
    }
  },
  {
    type = "corpse",
    name = "mn-aquatic-spawner-corpse-small",
    hidden_in_factoriopedia = true,
    flags = {"placeable-neutral", "placeable-off-grid", "not-on-map"},
    icon = "__marine-nauvis__/graphics/icons/gleba-spawner.png",
    collision_box = {{-1.35, -1.35}, {1.35, 1.35}},
    collision_mask = {layers={}, colliding_with_tiles_only=true}, -- can go in water
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selectable_in_game = false,
    dying_speed = 0.015,
    time_before_removed = 15 * 60 * 60,
    subgroup="corpses",
    order = "c[corpse]-d[gleba-enemies-corpses]-a[spawner]",
    animation =
    {
      filename = "__marine-nauvis__/graphics/entity/aquatic-spawner/aquatic-spawner-corpse.png",
      frame_count = 1,
      direction_count = 1,
      width = 448,
      height = 448,
      scale = 1.0
    },
  },
  {
    type = "corpse",
    name = "mn-aquatic-spawner-corpse-strafer-explosive",
    hidden_in_factoriopedia = true,
    flags = {"placeable-neutral", "placeable-off-grid", "not-on-map"},
    icon = "__marine-nauvis__/graphics/icons/biter-spawner.png",
    collision_box = {{-1.35, -1.35}, {1.35, 1.35}},
    collision_mask = {layers={}, colliding_with_tiles_only=true}, -- can go in water
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selectable_in_game = false,
    dying_speed = 0.015,
    time_before_removed = 15 * 60 * 60,
    subgroup="corpses",
    order = "c[corpse]-d[gleba-enemies-corpses]-a[spawner]",
    animation =
    {
      filename = "__marine-nauvis__/graphics/entity/aquatic-spawner/explosive/aquatic-spawner-corpse.png",
      frame_count = 1,
      direction_count = 1,
      width = 448,
      height = 448,
      scale = 2.7
    }
  },
  {
    type = "corpse",
    name = "mn-aquatic-spawner-corpse-strafer-rocket",
    hidden_in_factoriopedia = true,
    flags = {"placeable-neutral", "placeable-off-grid", "not-on-map"},
    icon = "__marine-nauvis__/graphics/icons/biter-spawner.png",
    collision_box = {{-1.35, -1.35}, {1.35, 1.35}},
    collision_mask = {layers={}, colliding_with_tiles_only=true}, -- can go in water
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selectable_in_game = false,
    dying_speed = 0.015,
    time_before_removed = 15 * 60 * 60,
    subgroup="corpses",
    order = "c[corpse]-d[gleba-enemies-corpses]-a[spawner]",
    animation =
    {
      filename = "__marine-nauvis__/graphics/entity/aquatic-spawner/explosive/aquatic-spawner-corpse.png",
      frame_count = 1,
      direction_count = 1,
      width = 448,
      height = 448,
      scale = 1.5
    }
  }
}
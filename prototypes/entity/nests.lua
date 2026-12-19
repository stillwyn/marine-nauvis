local mn_aquatic_enemy_autoplace = require("autoplace-utils")

local function handle_spawner(spawner_scale, path_addon)
  path_addon = path_addon or ""
  local original_path = "__marine-nauvis__/graphics/entity/aquatic-spawner/"
  local path = original_path .. path_addon
  return {
    animations =
    {
      {
        layers =
        {
          util.sprite_load(path .. "spawner-upper-1",
          {
            frame_count = 16,
            scale = spawner_scale,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            shift = util.by_pixel(12, -20)
          }),
          util.sprite_load(original_path .. "spawner-shadow-1",
          {
            frame_count = 16,
            scale = spawner_scale,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            draw_as_shadow = true,
            shift = util.by_pixel(12, -20)
          }),
        }
      },
      {
        layers =
        {
          util.sprite_load(path .. "spawner-upper-3",
          {
            frame_count = 16,
            scale = spawner_scale,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            shift = util.by_pixel(0, -8)
          }),
          util.sprite_load(original_path .. "spawner-shadow-3",
          {
            frame_count = 16,
            scale = spawner_scale,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            draw_as_shadow = true,
            shift = util.by_pixel(0, -8)
          }),
        }
      },
      {
        layers =
        {
          util.sprite_load(path .. "spawner-upper-4",
          {
            frame_count = 16,
            scale = spawner_scale,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            shift = util.by_pixel(28, 32)
          }),
          util.sprite_load(original_path .. "spawner-shadow-4",
          {
            frame_count = 16,
            scale = spawner_scale,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            draw_as_shadow = true,
            shift = util.by_pixel(28, 32)
          }),
        }
      },
    },
    underwater_animations =
    {
      util.sprite_load(path .. "spawner-patch-1",
      {
        frame_count = 16,
        scale = spawner_scale,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
          shift = util.by_pixel(12, -20)
      }),
      util.sprite_load(path .. "spawner-patch-3",
      {
        frame_count = 16,
        scale = spawner_scale,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
        shift = util.by_pixel(0, -8)
      }),
      util.sprite_load(path .. "spawner-patch-4",
      {
        frame_count = 16,
        scale = spawner_scale,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
        shift = util.by_pixel(28, 32)
      }),
    },
    water_effect_map_animations =
    {
      util.sprite_load(original_path .. "spawner-effect-map-1",
      {
        frame_count = 16,
        scale = spawner_scale,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
        shift = util.by_pixel(12, -20)
      }),
      util.sprite_load(original_path .. "spawner-effect-map-3",
      {
        frame_count = 16,
        scale = spawner_scale,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
        shift = util.by_pixel(0, -8)
      }),
      util.sprite_load(original_path .. "spawner-effect-map-4",
      {
        frame_count = 16,
        scale = spawner_scale,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
        shift = util.by_pixel(28, 32)
      }),
    }
  }
end

local function handle_spawner_small(spawner_scale, path_addon)
  path_addon = path_addon or "small/"
  local original_path = "__marine-nauvis__/graphics/entity/aquatic-spawner/"
  local path = original_path .. path_addon
  return {
    animations =
    {
      {
        layers =
        {
          util.sprite_load(path .. "spawner-upper-small-1",
          {
            frame_count = 16,
            scale = spawner_scale,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            shift = util.by_pixel(8, 0)
          }),
          util.sprite_load(path .. "spawner-shadow-small-1",
          {
            frame_count = 16,
            scale = spawner_scale,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            draw_as_shadow = true,
            shift = util.by_pixel(8, 0)
          })
        }
      },
      {
        layers =
        {
          util.sprite_load(path .. "spawner-upper-small-2",
          {
            frame_count = 16,
            scale = spawner_scale - 0.3,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
          }),
          util.sprite_load(path .. "spawner-shadow-small-2",
          {
            frame_count = 16,
            scale = spawner_scale - 0.3,
            animation_speed = 0.1,
            run_mode = "forward-then-backward",
            draw_as_shadow = true,
          })
        },
      },
    },
    underwater_animations =
    {
      util.sprite_load(path .. "spawner-patch-small-1",
      {
        frame_count = 16,
        scale = spawner_scale,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
        shift = util.by_pixel(8, 0)
      }),
      util.sprite_load(path .. "spawner-patch-small-2",
      {
        frame_count = 16,
        scale = spawner_scale - 0.3,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
      }),
    },
    water_effect_map_animations =
    {
      util.sprite_load(path .. "spawner-effect-map-small-1",
      {
        frame_count = 16,
        scale = spawner_scale,
        animation_speed = 0.1,
        run_mode = "forward-then-backward",
        shift = util.by_pixel(8, 0)
        --shift = util.by_pixel( -0.0, 64.0),
        --tint = tint,
        --flags = { "mask" },
        --y = variation * 230 * 2,
      })
      -- This doesn't work for the second sprite variation. Idk why, I'm assuming it got rushed
      -- util.sprite_load(path .. "spawner-effect-map-small-2",
      -- {
      --   frame_count = 16,
      --   scale = spawner_scale - 0.3,
      --   animation_speed = 0.1,
      --   run_mode = "forward-then-backward",
      --   --shift = util.by_pixel( -0.0, 64.0),
      --   --tint = tint,
      --   --flags = { "mask" },
      --   --y = variation * 230 * 2,
      -- })
    }
  }
end

data:extend{
  {
    type = "unit-spawner",
    name = "mn-aquatic-spawner",
    icon = "__marine-nauvis__/graphics/icons/gleba-spawner.png",
    flags = {"placeable-enemy", "not-repairable", "placeable-off-grid"},
    max_health = 5000,
    order="s-d-b",
    subgroup="enemies",
    force="aquatic-enemy",
    working_sound =
    {
      sound = {category = "enemy", filename = "__base__/sound/creatures/spawner-spitter.ogg", volume = 0.6, modifiers = volume_multiplier("main-menu", 0.7) },
      max_sounds_per_prototype = 3,
    },
    dying_sound = sound_variations("__base__/sound/creatures/spawner-death", 5, 0.7, volume_multiplier("main-menu", 1.21) ),
    impact_category = "organic",
    resistances =
    {
      {
        type = "poison",
        percent = 100
      },
      {
        type = "physical",
        decrease = 2,
        percent = 5
      },
      {
        type = "explosion",
        decrease = 5,
        percent = 5
      },
      {
        type = "fire",
        decrease = 3,
        percent = 50
      }
    },
    healing_per_tick = 100/60,
    map_generator_bounding_box = {{-20, -20}, {20, 20}}, -- stop shallows bias
    collision_box = {{-8, -8}, {8, 8}},
    collision_mask = {layers={ground_tile = true,is_object = true,trigger_target = true}}, -- can go in shallow water
    selection_box = {{-10, -10}, {10, 10}},
    hit_visualization_box = {{-8, -8}, {8, 8}},
    absorptions_per_second = { pollution = { absolute = 20, proportional = 0.01 } },
    corpse = "mn-aquatic-spawner-corpse",
    dying_explosion = "spitter-spawner-die",
    dying_sound =
    {
      variations = sound_variations(
        "__base__/sound/creatures/spawner-death",
        5,
        0.7,
        volume_multiplier("main-menu", 0.55)
      ),
      aggregation =
      {
        max_count = 2,
        remove = true,
        count_already_playing = true
      }
    },
    dying_trigger_effect =
    {
      {
        type = "create-pollution",
        amount = 1000
      },
      {
        type = "destroy-decoratives",
        radius = 30
      },
      {
        type = "create-entity",
        entity_name = "mn-aquatic-big-wriggler-pentapod-premature",
        as_enemy = false,
        offsets =
        {
          util.rotate_position({0,1}, 0.1),
          util.rotate_position({0,1}, 0.3),
          util.rotate_position({0,1}, 0.5),
          util.rotate_position({0,1}, 0.7),
          util.rotate_position({0,1}, 0.9),
          util.rotate_position({0,2}, 0.0),
          util.rotate_position({0,2}, 0.05),
          util.rotate_position({0,2}, 0.1),
          util.rotate_position({0,2}, 0.15),
          util.rotate_position({0,2}, 0.2),
          util.rotate_position({0,2}, 0.25),
          util.rotate_position({0,2}, 0.3),
          util.rotate_position({0,2}, 0.35),
          util.rotate_position({0,2}, 0.4),
          util.rotate_position({0,2}, 0.45),
          util.rotate_position({0,2}, 0.5),
          util.rotate_position({0,2}, 0.55),
          util.rotate_position({0,2}, 0.6),
          util.rotate_position({0,2}, 0.65),
          util.rotate_position({0,2}, 0.7),
          util.rotate_position({0,2}, 0.75),
          util.rotate_position({0,2}, 0.8),
          util.rotate_position({0,2}, 0.85),
          util.rotate_position({0,2}, 0.9),
          util.rotate_position({0,2}, 0.95),
        }
      }
    },
    damaged_trigger_effect = gleba_hit_effects(),
    max_count_of_owned_units = 40,
    max_count_of_owned_defensive_units = 10,
    max_friends_around_to_spawn = 60,
    max_defensive_friends_around_to_spawn = 60,
    graphics_set = handle_spawner(2.5),
    result_units =
    {
      -- 0.3
      {"mn-aquatic-small-wriggler-pentapod", {{0.0, 0.7}, {0.3, 0.5}}},
      {"mn-aquatic-medium-wriggler-pentapod", {{0.0, 0.3}, {0.3, 0.5}}},
      {"mn-aquatic-small-spitter", {{0.0, 0.05}, {0.3, 0.2}}},

      -- 0.3 > 0.6
      {"mn-aquatic-small-wriggler-pentapod", {{0.3, 0.5}, {0.6, 0.3}}},
      {"mn-aquatic-medium-wriggler-pentapod", {{0.3, 0.7}, {0.6, 0.5}}},
      {"mn-aquatic-big-wriggler-pentapod", {{0.3, 0.1}, {0.6, 0.3}}},
      {"mn-aquatic-small-spitter", {{0.3, 0.2}, {0.6, 0.4}}},
      {"mn-aquatic-medium-spitter", {{0.3, 0.0}, {0.6, 0.15}}},

      -- 0.6 > 0.8
      {"mn-aquatic-medium-wriggler-pentapod", {{0.6, 0.5}, {0.8, 0.4}}},
      {"mn-aquatic-big-wriggler-pentapod", {{0.6, 0.3}, {0.8, 0.4}}},
      {"mn-aquatic-small-spitter", {{0.6, 0.4}, {0.8, 0.4}}},
      {"mn-aquatic-medium-spitter", {{0.6, 0.15}, {0.8, 0.3}}},
      {"mn-aquatic-big-spitter", {{0.6, 0.05}, {0.8, 0.2}}},

      -- 0.8 > 1.0
      {"mn-aquatic-big-wriggler-pentapod", {{0.8, 0.4}, {1.0, 0.4}}},
      {"mn-aquatic-medium-spitter", {{0.8, 0.3}, {1.0, 0.4}}},
      {"mn-aquatic-big-spitter", {{0.8, 0.2}, {1.0, 0.3}}},
      {"mn-aquatic-behemoth-spitter", {{0.8, 0.05}, {1.0, 0.2}}},
    },
    -- With zero evolution the spawn rate is 3 seconds, with max evolution it is 1 second
    spawning_cooldown = {360, 60},
    spawning_radius = 200,
    spawning_spacing = 10,
    max_spawn_shift = 20,
    max_richness_for_spawn_shift = 100,
    call_for_help_radius = 100,
    spawn_decorations_on_expansion = true,
    spawn_decoration =
    {
      {
        decorative = "mn-aquatic-spawner-slime",
        spawn_min = 3,
        spawn_max = 3,
        spawn_min_radius = 0,
        spawn_max_radius = 6
      }
    },
    autoplace = mn_aquatic_enemy_autoplace.mn_aquatic_spawner_autoplace("mn_aquatic_enemy_base_probability", "b[enemy]-c[spawner]-b[small]"),
    -- loot = {{type = "item", name = "pentapod-egg", amount = 9}}
  },
  -- AQUA SPAWNER SMALL
  {
    type = "unit-spawner",
    name = "mn-aquatic-spawner-small",
    icon = "__marine-nauvis__/graphics/icons/gleba-spawner-small.png",
    flags = {"placeable-enemy", "not-repairable", "placeable-off-grid"},
    max_health = 1500,
    order="s-d-b",
    subgroup="enemies",
    force="aquatic-enemy",
    working_sound =
    {
      sound = {category = "enemy", filename = "__base__/sound/creatures/spawner-spitter.ogg", volume = 0.6, modifiers = volume_multiplier("main-menu", 0.7) },
      max_sounds_per_prototype = 3,
    },
    dying_sound = sound_variations("__base__/sound/creatures/spawner-death", 5, 0.7, volume_multiplier("main-menu", 1.21) ),
    impact_category = "organic",
    resistances =
    {
      {
        type = "poison",
        percent = 100
      },
      {
        type = "physical",
        decrease = 2,
        percent = 5
      },
      {
        type = "explosion",
        decrease = 5,
        percent = 5
      },
      {
        type = "fire",
        decrease = 3,
        percent = 50
      }
    },
    healing_per_tick = 10/60,
    map_generator_bounding_box = {{-5, -5}, {5, 5}}, -- stop shallows bias
    collision_box = {{-2.5, -2.5}, {2.5, 2.5}},
    collision_mask = {layers={ground_tile = true,is_object = true,trigger_target = true}}, -- can go in shallow water
    selection_box = {{-2, -2}, {2, 2}},
    hit_visualization_box = {{-0.5, -0.25}, {0.5, 0.25}},
    corpse = "mn-aquatic-spawner-corpse-small",
    dying_explosion = "spitter-spawner-die",
    dying_sound =
    {
      variations = sound_variations(
        "__base__/sound/creatures/spawner-death",
        5,
        0.7,
        volume_multiplier("main-menu", 0.55)
      ),
      aggregation =
      {
        max_count = 2,
        remove = true,
        count_already_playing = true
      }
    },
    dying_trigger_effect =
    {
      {
        type = "create-pollution",
        amount = 250
      },
      {
        type = "destroy-decoratives",
        radius = 30
      },
      {
        type = "create-entity",
        entity_name = "mn-aquatic-small-wriggler-pentapod-premature",
        as_enemy = false,
        offsets =
        {
          util.rotate_position({0,1}, 0.1),
          util.rotate_position({0,1}, 0.3),
          util.rotate_position({0,1}, 0.5),
          util.rotate_position({0,1}, 0.7),
          util.rotate_position({0,1}, 0.9),
        }
      }
    },
    damaged_trigger_effect = gleba_hit_effects(),
    max_count_of_owned_units = 5,
    max_friends_around_to_spawn = 20,
    graphics_set = handle_spawner_small(1.2),
    result_units =
    {
      -- Small wrigglers for early game
      {"mn-aquatic-small-wriggler-pentapod", {{0.0, 0.9}, {0.2, 0.9}, {0.4, 0.7}, {0.6, 0.4}, {0.9, 0.2}, {1.0, 0.1}}},

      -- Medium wrigglers for mid-game
      {"mn-aquatic-medium-wriggler-pentapod", {{0.0, 0.0}, {0.2, 0.1}, {0.4, 0.3}, {0.6, 0.6}, {0.9, 0.4}, {1.0, 0.2}}},

      -- Big wrigglers for late game
      {"mn-aquatic-big-wriggler-pentapod", {{0.0, 0.0}, {0.5, 0.0}, {0.7, 0.2}, {0.9, 0.5}, {1.0, 0.7}}},

      -- Small spitters with small wrigglers
      {"mn-aquatic-small-spitter", {{0.0, 0.15}, {0.2, 0.2}, {0.4, 0.3}, {0.6, 0.4}, {0.9, 0.5}, {1.0, 0.5}}},

      -- Medium spitters with medium wrigglers
      {"mn-aquatic-medium-spitter", {{0.0, 0.0}, {0.3, 0.0}, {0.5, 0.1}, {0.7, 0.25}, {0.9, 0.4}, {1.0, 0.5}}},
    },
    -- With zero evolution the spawn rate is 6 seconds, with max evolution it is 1 second
    spawning_cooldown = {360, 60},
    spawning_radius = 50,
    spawning_spacing = 5,
    max_spawn_shift = 10,
    max_richness_for_spawn_shift = 100,
    call_for_help_radius = 50,
    spawn_decorations_on_expansion = true,
    spawn_decoration =
    {
      {
        decorative = "mn-aquatic-spawner-slime",
        spawn_min = 2,
        spawn_max = 2,
        spawn_min_radius = 0,
        spawn_max_radius = 4
      }
    },
    autoplace = mn_aquatic_enemy_autoplace.mn_aquatic_spawner_autoplace("mn_aquatic_enemy_base_probability", "b[enemy]-c[spawner]-b[small]")
    -- loot = {{type = "item", name = "pentapod-egg", amount_min = 1, amount_max = 3}}
  },
}

local mn_aquatic_spawner = data.raw["unit-spawner"]["mn-aquatic-spawner"]
mn_aquatic_spawner.autoplace.force = "aquatic-enemy"

local mn_aquatic_spawner_small = data.raw["unit-spawner"]["mn-aquatic-spawner-small"]
mn_aquatic_spawner_small.autoplace.force = "aquatic-enemy"

local mn_aquatic_spawner_medium = table.deepcopy(data.raw["unit-spawner"]["mn-aquatic-spawner-small"])
mn_aquatic_spawner_medium.name = "mn-aquatic-spawner-medium"
mn_aquatic_spawner_medium.autoplace.force = "aquatic-enemy"
mn_aquatic_spawner_medium.max_health = 2750
mn_aquatic_spawner_medium.healing_per_tick = 100/60
mn_aquatic_spawner_medium.max_count_of_owned_units = 15
mn_aquatic_spawner_medium.max_count_of_owned_defensive_units = 5
mn_aquatic_spawner_medium.spawning_radius = 150
mn_aquatic_spawner_medium.corpse = "mn-aquatic-spawner-corpse-medium"
mn_aquatic_spawner_medium.collision_box = {{-4, -4}, {4, 4}}
mn_aquatic_spawner_medium.selection_box = {{-3, -3}, {3, 3}}
mn_aquatic_spawner_medium.hit_visualization_box = {{-3, -3}, {3, 3}}
mn_aquatic_spawner_medium.graphics_set = handle_spawner(1.2)

local mn_aquatic_spawner_strafer = table.deepcopy(data.raw["unit-spawner"]["mn-aquatic-spawner"])
mn_aquatic_spawner_strafer.name = "mn-aquatic-spawner-strafer"
mn_aquatic_spawner_strafer.autoplace.force = "aquatic-enemy"
mn_aquatic_spawner_strafer.max_count_of_owned_units = 7
mn_aquatic_spawner_strafer.max_count_of_owned_defensive_units = 2
mn_aquatic_spawner_strafer.max_friends_around_to_spawn = 60
mn_aquatic_spawner_strafer.max_defensive_friends_around_to_spawn = 25
mn_aquatic_spawner_strafer.result_units = {
  -- Small: 0.0–0.3
  {"mn-aquatic-small-strafer-pentapod", {{0.0, 0.85}, {0.1, 0.75}, {0.3, 0.70}}},

  -- Medium: 0.2–0.6
  {"mn-aquatic-medium-strafer-pentapod", {{0.2, 0.10}, {0.3, 0.85}, {0.4, 0.75}, {0.6, 0.70}}},

  -- Big: 0.5–1.0
  {"mn-aquatic-big-strafer-pentapod", {{0.5, 0.10}, {0.6, 0.85}, {0.7, 0.75}, {1.0, 0.70}}},
}

local mn_aquatic_spawner_strafer_explosive = table.deepcopy(mn_aquatic_spawner_strafer)
mn_aquatic_spawner_strafer_explosive.name = "mn-aquatic-spawner-strafer-explosive"
mn_aquatic_spawner_strafer_explosive.icon = "__marine-nauvis__/graphics/icons/biter-spawner.png"
mn_aquatic_spawner_strafer_explosive.corpse = "mn-aquatic-spawner-corpse-strafer-explosive"
mn_aquatic_spawner_strafer_explosive.spawn_decoration = nil
mn_aquatic_spawner_strafer_explosive.result_units = {
  -- 0.0–0.3
  {"mn-aquatic-strafer-pentapod-mortar",   {{0.0, 0.15}, {0.1, 0.20}, {0.2, 0.25}, {0.3, 0.30}}},
  {"mn-aquatic-strafer-pentapod-cluster",   {{0.0, 0.05}, {0.1, 0.10}, {0.2, 0.15}, {0.3, 0.20}}},
  {"mn-aquatic-strafer-pentapod-artillery", {{0.0, 0.01}, {0.1, 0.02}, {0.2, 0.03}, {0.3, 0.05}}},

  -- 0.3–0.7
  {"mn-aquatic-strafer-pentapod-mortar",   {{0.3, 0.30}, {0.4, 0.35}, {0.5, 0.35}, {0.6, 0.35}, {0.7, 0.35}}},
  {"mn-aquatic-strafer-pentapod-cluster",   {{0.3, 0.20}, {0.4, 0.25}, {0.5, 0.25}, {0.6, 0.25}, {0.7, 0.25}}},
  {"mn-aquatic-strafer-pentapod-artillery", {{0.3, 0.05}, {0.4, 0.07}, {0.5, 0.10}, {0.6, 0.15}, {0.7, 0.20}}},

  -- 0.7–1.0
  {"mn-aquatic-strafer-pentapod-mortar",   {{0.7, 0.25}, {0.8, 0.15}, {0.9, 0.1}, {1.0, 0.1}}},
  {"mn-aquatic-strafer-pentapod-cluster",   {{0.7, 0.45}, {0.8, 0.35}, {0.9, 0.3}, {1.0, 0.3}}},
  {"mn-aquatic-strafer-pentapod-artillery", {{0.7, 0.20}, {0.8, 0.30}, {0.9, 0.40}, {1.0, 0.40}}},
}

mn_aquatic_spawner_strafer_explosive.graphics_set = handle_spawner(2.5, "/explosive/")

local mn_aquatic_spawner_strafer_bullet = table.deepcopy(mn_aquatic_spawner_strafer_explosive)
mn_aquatic_spawner_strafer_bullet.name = "mn-aquatic-spawner-strafer-bullet"
mn_aquatic_spawner_strafer_bullet.result_units = {
  -- 0.0–0.3
  {"mn-aquatic-strafer-pentapod-shotgun", {{0.0, 0.10}, {0.7, 0.50}, {1.0, 0.30}}},
  {"mn-aquatic-strafer-pentapod-cannon", {{0.0, 0.10}, {0.7, 0.50}, {1.0, 0.70}}},
  {"mn-aquatic-strafer-pentapod-railgun", {{0.3, 0.10}, {0.7, 0.30}, {1.0, 0.50}}},
}

local mn_aquatic_spawner_strafer_rocket = table.deepcopy(mn_aquatic_spawner_strafer_explosive)
mn_aquatic_spawner_strafer_rocket.name = "mn-aquatic-spawner-strafer-rocket"
mn_aquatic_spawner_strafer_rocket.max_health = 1500
mn_aquatic_spawner_strafer_rocket.healing_per_tick = 100/60
mn_aquatic_spawner_strafer_rocket.max_count_of_owned_units = 2
mn_aquatic_spawner_strafer_rocket.max_count_of_owned_defensive_units = 1
mn_aquatic_spawner_strafer_rocket.corpse = "mn-aquatic-spawner-corpse-strafer-rocket"
mn_aquatic_spawner_strafer_rocket.collision_box = {{-6, -6}, {6, 6}}
mn_aquatic_spawner_strafer_rocket.selection_box = {{-5, -5}, {5, 5}}
mn_aquatic_spawner_strafer_rocket.hit_visualization_box = {{-5, -5}, {5, 5}}
mn_aquatic_spawner_strafer_rocket.result_units = {
  {"mn-aquatic-strafer-pentapod-rocket", {{0.0, 1}, {0.5, 0.3}, {1.0, 0.2}}},
  {"mn-aquatic-strafer-pentapod-rocket-explosive", {{0.5, 0.7}, {1.0, 0.8}}},
}

mn_aquatic_spawner_strafer_rocket.graphics_set = handle_spawner(1.5, "/explosive/")

data:extend({mn_aquatic_spawner, mn_aquatic_spawner_small, mn_aquatic_spawner_medium, mn_aquatic_spawner_strafer, mn_aquatic_spawner_strafer_explosive, mn_aquatic_spawner_strafer_bullet, mn_aquatic_spawner_strafer_rocket})
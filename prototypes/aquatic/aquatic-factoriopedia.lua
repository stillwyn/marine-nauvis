local simulations = {}

local make_enemy = function(name, zoom)
  return
    [[
    game.simulation.camera_zoom = ]]..zoom..[[
    game.simulation.camera_position = {0, 0}
    game.surfaces[1].build_checkerboard{{-40, -40}, {40, 40}}

    enemy = game.surfaces[1].create_entity{name = "]]..name..[[", position = {0, 0}}

    step_0 = function()
      if enemy.valid then
          game.simulation.camera_position = {enemy.position.x, enemy.position.y - 0.5}
      end

      script.on_nth_tick(1, function()
          step_0()
      end)
    end

    step_0()
  ]]
end

simulations.factoriopedia_mn_aquatic_small_strafer = { init = make_enemy("mn-aquatic-small-strafer-pentapod", 0.7) }
simulations.factoriopedia_mn_aquatic_medium_strafer = { init = make_enemy("mn-aquatic-medium-strafer-pentapod", 0.7) }
simulations.factoriopedia_mn_aquatic_big_strafer = { init = make_enemy("mn-aquatic-big-strafer-pentapod", 0.6) }
simulations.factoriopedia_mn_aquatic_rocket = { init = make_enemy("mn-aquatic-strafer-pentapod-rocket", 0.7) }
simulations.factoriopedia_mn_aquatic_rocket_explosive = { init = make_enemy("mn-aquatic-strafer-pentapod-rocket-explosive", 0.7) }
simulations.factoriopedia_mn_aquatic_artillery_mortar = { init = make_enemy("mn-aquatic-strafer-pentapod-mortar", 0.7) }
simulations.factoriopedia_mn_aquatic_artillery_cluster = { init = make_enemy("mn-aquatic-strafer-pentapod-cluster", 0.7) }
simulations.factoriopedia_mn_aquatic_artillery = { init = make_enemy("mn-aquatic-strafer-pentapod-artillery", 0.6) }
simulations.factoriopedia_mn_aquatic_shotgun = { init = make_enemy("mn-aquatic-strafer-pentapod-shotgun", 0.7) }
simulations.factoriopedia_mn_aquatic_cannon = { init = make_enemy("mn-aquatic-strafer-pentapod-cannon", 0.7) }
simulations.factoriopedia_mn_aquatic_railgun = { init = make_enemy("mn-aquatic-strafer-pentapod-railgun", 0.6) }

simulations.factoriopedia_mn_aquatic_small_wriggler = { init = make_enemy("mn-aquatic-small-wriggler-pentapod", 1.8) }
simulations.factoriopedia_mn_aquatic_medium_wriggler = { init = make_enemy("mn-aquatic-medium-wriggler-pentapod", 1.8) }
simulations.factoriopedia_mn_aquatic_big_wriggler = { init = make_enemy("mn-aquatic-big-wriggler-pentapod", 1.8) }
simulations.factoriopedia_mn_aquatic_small_wriggler_premature = { init = make_enemy("mn-aquatic-small-wriggler-pentapod-premature", 1.8) }
simulations.factoriopedia_mn_aquatic_medium_wriggler_premature = { init = make_enemy("mn-aquatic-medium-wriggler-pentapod-premature", 1.8) }
simulations.factoriopedia_mn_aquatic_big_wriggler_premature = { init = make_enemy("mn-aquatic-big-wriggler-pentapod-premature", 1.8) }

simulations.factoriopedia_mn_aquatic_small_spitter = { init = make_enemy("mn-aquatic-small-spitter", 1.5) }
simulations.factoriopedia_mn_aquatic_medium_spitter = { init = make_enemy("mn-aquatic-medium-spitter", 1.5) }
simulations.factoriopedia_mn_aquatic_big_spitter = { init = make_enemy("mn-aquatic-big-spitter", 1.5) }
simulations.factoriopedia_mn_aquatic_behemoth_spitter = { init = make_enemy("mn-aquatic-behemoth-spitter", 1.5) }

-- After writing this manually it only then dawned on me: Couldn't I just merge this all into the below function?
-- Alas, the spaghetti shall live on
local function handle_factoriopedia(prototype_type, prototype_name, simulation)
  local original_prototype = data.raw[prototype_type][prototype_name]

  original_prototype.factoriopedia_simulation = simulation

  data:extend{original_prototype}
end

handle_factoriopedia("spider-unit", "mn-aquatic-small-strafer-pentapod", simulations.factoriopedia_mn_aquatic_small_strafer)
handle_factoriopedia("spider-unit", "mn-aquatic-medium-strafer-pentapod", simulations.factoriopedia_mn_aquatic_medium_strafer)
handle_factoriopedia("spider-unit", "mn-aquatic-big-strafer-pentapod", simulations.factoriopedia_mn_aquatic_big_strafer)
handle_factoriopedia("spider-unit", "mn-aquatic-strafer-pentapod-rocket", simulations.factoriopedia_mn_aquatic_rocket)
handle_factoriopedia("spider-unit", "mn-aquatic-strafer-pentapod-rocket-explosive", simulations.factoriopedia_mn_aquatic_rocket_explosive)
handle_factoriopedia("spider-unit", "mn-aquatic-strafer-pentapod-mortar", simulations.factoriopedia_mn_aquatic_artillery_mortar)
handle_factoriopedia("spider-unit", "mn-aquatic-strafer-pentapod-cluster", simulations.factoriopedia_mn_aquatic_artillery_cluster)
handle_factoriopedia("spider-unit", "mn-aquatic-strafer-pentapod-artillery", simulations.factoriopedia_mn_aquatic_artillery)
handle_factoriopedia("spider-unit", "mn-aquatic-strafer-pentapod-shotgun", simulations.factoriopedia_mn_aquatic_shotgun)
handle_factoriopedia("spider-unit", "mn-aquatic-strafer-pentapod-cannon", simulations.factoriopedia_mn_aquatic_cannon)
handle_factoriopedia("spider-unit", "mn-aquatic-strafer-pentapod-railgun", simulations.factoriopedia_mn_aquatic_railgun)

handle_factoriopedia("unit", "mn-aquatic-small-wriggler-pentapod", simulations.factoriopedia_mn_aquatic_small_wriggler)
handle_factoriopedia("unit", "mn-aquatic-medium-wriggler-pentapod", simulations.factoriopedia_mn_aquatic_medium_wriggler)
handle_factoriopedia("unit", "mn-aquatic-big-wriggler-pentapod", simulations.factoriopedia_mn_aquatic_big_wriggler)
handle_factoriopedia("unit", "mn-aquatic-small-wriggler-pentapod-premature", simulations.factoriopedia_mn_aquatic_small_wriggler_premature)
handle_factoriopedia("unit", "mn-aquatic-medium-wriggler-pentapod-premature", simulations.factoriopedia_mn_aquatic_medium_wriggler_premature)
handle_factoriopedia("unit", "mn-aquatic-big-wriggler-pentapod-premature", simulations.factoriopedia_mn_aquatic_big_wriggler_premature)

handle_factoriopedia("unit", "mn-aquatic-small-spitter", simulations.factoriopedia_mn_aquatic_small_spitter)
handle_factoriopedia("unit", "mn-aquatic-medium-spitter", simulations.factoriopedia_mn_aquatic_medium_spitter)
handle_factoriopedia("unit", "mn-aquatic-big-spitter", simulations.factoriopedia_mn_aquatic_big_spitter)
handle_factoriopedia("unit", "mn-aquatic-behemoth-spitter", simulations.factoriopedia_mn_aquatic_behemoth_spitter)
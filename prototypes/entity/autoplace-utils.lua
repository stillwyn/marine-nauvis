local base_enemy_autoplace = require ("__base__.prototypes.entity.enemy-autoplace-utils")

local function mn_aquatic_spawner_autoplace(probability_expression, order)
  return base_enemy_autoplace.enemy_autoplace{
    force = "aquatic-enemy",
    control = "mn-aquatic-spawner",
    probability_expression = probability_expression,
    order = order or "b[enemy]-c[spawner]",
    tile_restriction = {
      "water",
      "deepwater",
      "water-green",
      "deepwater-green"
    }
  }
end

return
{
  mn_aquatic_spawner_autoplace = mn_aquatic_spawner_autoplace,
}
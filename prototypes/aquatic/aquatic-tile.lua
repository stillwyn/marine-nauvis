-- Plastic landfill
local mn_aquatic_tile_landfill_plastic = table.deepcopy(data.raw["tile"]["refined-concrete"])
mn_aquatic_tile_landfill_plastic.name = "mn-aquatic-tile-landfill-plastic"
mn_aquatic_tile_landfill_plastic.max_health = 500
mn_aquatic_tile_landfill_plastic.minable.result = "mn-aquatic-item-landfill-plastic"
mn_aquatic_tile_landfill_plastic.is_foundation = false
mn_aquatic_tile_landfill_plastic.layer = 61
mn_aquatic_tile_landfill_plastic.check_collision_with_entities = true
mn_aquatic_tile_landfill_plastic.variants.material_background.picture = "__marine-nauvis__/graphics/terrain/landfill-plastic.png"
mn_aquatic_tile_landfill_plastic.transitions[1].spritesheet = "__marine-nauvis__/graphics/terrain/water-transitions/landfill-plastic.png"

local mn_aquatic_item_landfill_plastic = table.deepcopy(data.raw["item"]["refined-concrete"])
mn_aquatic_item_landfill_plastic.name = "mn-aquatic-item-landfill-plastic"
mn_aquatic_item_landfill_plastic.icon = "__marine-nauvis__/graphics/icons/landfill-plastic.png"
mn_aquatic_item_landfill_plastic.icon_size = 64
mn_aquatic_item_landfill_plastic.stack_size = 500
mn_aquatic_item_landfill_plastic.weight = 1*kg
mn_aquatic_item_landfill_plastic.place_as_tile.result = mn_aquatic_tile_landfill_plastic.name
mn_aquatic_item_landfill_plastic.place_as_tile.condition = {layers={ground_tile=true}}
mn_aquatic_item_landfill_plastic.place_as_tile.tile_condition = {"water", "deepwater", "water-green", "deepwater-green", "water-shallow", "water-mud"}

local mn_aquatic_recipe_landfill_plastic = table.deepcopy(data.raw["recipe"]["landfill"])
mn_aquatic_recipe_landfill_plastic.name = "mn-aquatic-recipe-landfill-plastic"
mn_aquatic_recipe_landfill_plastic.ingredients = {{type = "item", name = "plastic-bar", amount = 50}, {type = "item", name = "steel-plate", amount = 10}, {type = "item", name = "iron-stick", amount = 4}}  -- 50/10 ratio
mn_aquatic_recipe_landfill_plastic.results = {{type = "item", name = mn_aquatic_item_landfill_plastic.name, amount = 10}}
mn_aquatic_recipe_landfill_plastic.energy_required = 5

-- Plastic landfill (Plain)
local mn_aquatic_tile_landfill_plastic_plain = table.deepcopy(mn_aquatic_tile_landfill_plastic)
mn_aquatic_tile_landfill_plastic_plain.name = "mn-aquatic-tile-landfill-plastic-plain"
mn_aquatic_tile_landfill_plastic_plain.minable.result = "mn-aquatic-item-landfill-plastic-plain"
mn_aquatic_tile_landfill_plastic_plain.variants.material_background.picture = "__marine-nauvis__/graphics/terrain/landfill-plastic-plain.png"

local mn_aquatic_item_landfill_plastic_plain = table.deepcopy(mn_aquatic_item_landfill_plastic)
mn_aquatic_item_landfill_plastic_plain.name = "mn-aquatic-item-landfill-plastic-plain"
mn_aquatic_item_landfill_plastic_plain.icon = "__marine-nauvis__/graphics/icons/landfill-plastic-plain.png"
mn_aquatic_item_landfill_plastic_plain.place_as_tile.result = mn_aquatic_tile_landfill_plastic_plain.name

local mn_aquatic_recipe_landfill_plastic_plain = table.deepcopy(mn_aquatic_recipe_landfill_plastic)
mn_aquatic_recipe_landfill_plastic_plain.name = "mn-aquatic-recipe-landfill-plastic-plain"
mn_aquatic_recipe_landfill_plastic_plain.ingredients = {{type = "item", name = "plastic-bar", amount = 50}, {type = "item", name = "steel-plate", amount = 10}}  -- 50/10 ratio
mn_aquatic_recipe_landfill_plastic_plain.results = {{type = "item", name = mn_aquatic_item_landfill_plastic_plain.name, amount = 10}}

data:extend({
    mn_aquatic_tile_landfill_plastic, mn_aquatic_tile_landfill_plastic_plain, 
    mn_aquatic_item_landfill_plastic, mn_aquatic_item_landfill_plastic_plain,
    mn_aquatic_recipe_landfill_plastic, mn_aquatic_recipe_landfill_plastic_plain
})

-- Iron landfill
local mn_aquatic_tile_landfill_iron = table.deepcopy(data.raw["tile"]["refined-concrete"])
mn_aquatic_tile_landfill_iron.name = "mn-aquatic-tile-landfill-iron"
mn_aquatic_tile_landfill_iron.max_health = 1000
mn_aquatic_tile_landfill_iron.minable.result = "mn-aquatic-item-landfill-iron"
mn_aquatic_tile_landfill_iron.is_foundation = false
mn_aquatic_tile_landfill_iron.layer = 62
mn_aquatic_tile_landfill_iron.check_collision_with_entities = true
mn_aquatic_tile_landfill_iron.variants.material_background.picture = "__marine-nauvis__/graphics/terrain/landfill-iron.png"
mn_aquatic_tile_landfill_iron.transitions[1].spritesheet = "__marine-nauvis__/graphics/terrain/water-transitions/landfill-iron.png"

local mn_aquatic_item_landfill_iron = table.deepcopy(data.raw["item"]["refined-concrete"])
mn_aquatic_item_landfill_iron.name = "mn-aquatic-item-landfill-iron"
mn_aquatic_item_landfill_iron.icon = "__marine-nauvis__/graphics/icons/landfill-iron.png"
mn_aquatic_item_landfill_iron.icon_size = 64
mn_aquatic_item_landfill_iron.stack_size = 50
mn_aquatic_item_landfill_iron.weight = 5*kg
mn_aquatic_item_landfill_iron.place_as_tile.result = mn_aquatic_tile_landfill_iron.name
mn_aquatic_item_landfill_iron.place_as_tile.condition = {layers={ground_tile=true}}
mn_aquatic_item_landfill_iron.place_as_tile.tile_condition = {"water", "deepwater", "water-green", "deepwater-green", "water-shallow", "water-mud"}

local mn_aquatic_recipe_landfill_iron = table.deepcopy(data.raw["recipe"]["landfill"])
mn_aquatic_recipe_landfill_iron.name = "mn-aquatic-recipe-landfill-iron"
mn_aquatic_recipe_landfill_iron.ingredients = {{type = "item", name = "iron-plate", amount = 10}, {type = "item", name = "steel-plate", amount = 5}} -- 10/5/1 ratio -- {type = "item", name = "battery", amount = 1}
mn_aquatic_recipe_landfill_iron.results = {{type = "item", name = mn_aquatic_item_landfill_iron.name, amount = 1}}
mn_aquatic_recipe_landfill_iron.energy_required = 15

-- Iron landfill (Untreated)
local mn_aquatic_tile_landfill_iron_untreated = table.deepcopy(mn_aquatic_tile_landfill_iron)
mn_aquatic_tile_landfill_iron_untreated.name = "mn-aquatic-tile-landfill-iron-untreated"
mn_aquatic_tile_landfill_iron_untreated.max_health = 500
mn_aquatic_tile_landfill_iron_untreated.minable.result = "mn-aquatic-item-landfill-iron-untreated"
mn_aquatic_tile_landfill_iron_untreated.variants.material_background.picture = "__marine-nauvis__/graphics/terrain/landfill-iron-untreated.png"

local mn_aquatic_item_landfill_iron_untreated = table.deepcopy(mn_aquatic_item_landfill_iron)
mn_aquatic_item_landfill_iron_untreated.name = "mn-aquatic-item-landfill-iron-untreated"
mn_aquatic_item_landfill_iron_untreated.icon = "__marine-nauvis__/graphics/icons/landfill-iron-untreated.png"
mn_aquatic_item_landfill_iron_untreated.stack_size = 200
mn_aquatic_item_landfill_iron_untreated.place_as_tile.result = mn_aquatic_tile_landfill_iron_untreated.name

local mn_aquatic_recipe_landfill_iron_untreated = table.deepcopy(mn_aquatic_recipe_landfill_iron)
mn_aquatic_recipe_landfill_iron_untreated.name = "mn-aquatic-recipe-landfill-iron-untreated"
mn_aquatic_recipe_landfill_iron_untreated.ingredients = {{type = "item", name = "iron-plate", amount = 5}, {type = "item", name = "steel-plate", amount = 1}} -- 5/1 ratio
mn_aquatic_recipe_landfill_iron_untreated.results = {{type = "item", name = mn_aquatic_item_landfill_iron_untreated.name, amount = 1}}
mn_aquatic_recipe_landfill_iron_untreated.energy_required = 5

data:extend({
    mn_aquatic_tile_landfill_iron, mn_aquatic_tile_landfill_iron_untreated, 
    mn_aquatic_item_landfill_iron, mn_aquatic_item_landfill_iron_untreated,
    mn_aquatic_recipe_landfill_iron, mn_aquatic_recipe_landfill_iron_untreated
})

-- Waterfill
data:extend({
    {
        type = "item",
        name = "mn-aquatic-item-waterfill",
        icon = "__marine-nauvis__/graphics/icons/barrel-water.png",
        icon_size = 64,
        subgroup = "terrain",
        order = "c[landfill]-a[dirt]",
        stack_size = 100,
        weight = 10*kg,
        place_as_tile =
        {
            result = "water",
            condition_size = 1,
            condition = {layers={water_tile=true}},
            tile_condition = {}
        }
    }
})

local mn_aquatic_item_waterfill = table.deepcopy(data.raw["item"]["mn-aquatic-item-waterfill"])

local land_tiles = {}
for name, tile in pairs(data.raw.tile) do
    if not tile.fluid then
        table.insert(land_tiles, name)
    end
end

mn_aquatic_item_waterfill.place_as_tile.tile_condition = land_tiles

local mn_aquatic_recipe_waterfill = table.deepcopy(data.raw["recipe"]["landfill"])
mn_aquatic_recipe_waterfill.name = "mn-aquatic-recipe-waterfill"
mn_aquatic_recipe_waterfill.ingredients = {{type = "item", name = "water-barrel", amount = 10}}
mn_aquatic_recipe_waterfill.results = {{type = "item", name = mn_aquatic_item_waterfill.name, amount = 10}}
-- mn_aquatic_recipe_waterfill.categories = {"crafting-with-fluid"}
mn_aquatic_recipe_waterfill.energy_required = 10

data:extend({mn_aquatic_item_waterfill, mn_aquatic_recipe_waterfill})

-- Hijacking landfill research to unlock our new recipes :(
local mn_aquatic_research_landfill = table.deepcopy(data.raw["technology"]["landfill"])

table.insert(mn_aquatic_research_landfill.effects, {
    type = "unlock-recipe",
    recipe = mn_aquatic_recipe_landfill_plastic.name
})

table.insert(mn_aquatic_research_landfill.effects, {
    type = "unlock-recipe",
    recipe = mn_aquatic_recipe_landfill_plastic_plain.name
})

table.insert(mn_aquatic_research_landfill.effects, {
    type = "unlock-recipe",
    recipe = mn_aquatic_recipe_landfill_iron.name
})

-- This is not in a state that I like unfortunately, so we'll leave it out
-- table.insert(mn_aquatic_research_landfill.effects, {
--     type = "unlock-recipe",
--     recipe = mn_aquatic_recipe_landfill_iron_untreated.name
-- })

table.insert(mn_aquatic_research_landfill.effects, {
    type = "unlock-recipe",
    recipe = mn_aquatic_recipe_waterfill.name
})

data:extend({mn_aquatic_research_landfill})
-- Runs on a NEW save OR when added to an EXISTING save
local aquatic_enemy = require("aquatic-enemy")

local function ensure_oil()
    local surface = game.surfaces["nauvis"]
    local position = game.forces["player"].get_spawn_position(surface)

    local oil = surface.find_entities_filtered{
        name = "crude-oil",
        position = position,
        radius = 128
    }

    if #oil > 0 then
        return
    end

    local min_distance = 64
    local max_distance = 128

    local angle = math.random() * math.pi * 2
    local distance = math.random(min_distance, max_distance)

    local search_position = {
        x = position.x + math.cos(angle) * distance,
        y = position.y + math.sin(angle) * distance
    }

    local oil_position = surface.find_non_colliding_position(
        "crude-oil",
        search_position,
        32,
        4,
        true
    )

    if not oil_position then
        log("[MN] Could not find a suitable location for starting oil.")
        return
    end

    for i = 1, 9 do
        local angle = math.random() * math.pi * 2
        local distance = math.random(3, 20)

        local search_position = {
            x = oil_position.x + math.cos(angle) * distance,
            y = oil_position.y + math.sin(angle) * distance
        }

        local resource_position = surface.find_non_colliding_position(
            "crude-oil",
            search_position,
            5,
            1,
            true
        )

        if resource_position then
            local dx = resource_position.x - position.x
            local dy = resource_position.y - position.y

            if dx * dx + dy * dy >= min_distance * min_distance then
                surface.create_entity{
                    name = "crude-oil",
                    position = resource_position,
                    amount = 50000
                }
            end
        end
    end
end

script.on_init(function()
    aquatic_enemy.handle_aquatic_enemy()

    local settings = game.surfaces["nauvis"].map_gen_settings

    local is_archipelago = settings.property_expression_names.elevation == "mn-aquatic-archipelago-elevation"

    -- Only ensure oil if the evolution is below 0.05
    local evolution = game.forces.enemy.get_evolution_factor(game.surfaces["nauvis"])
    log("[MN] [Init] Game evolution at create/load " .. evolution)
    if (evolution <= 0.05 and is_archipelago) then -- This is fairly jank, but... womp womp
        ensure_oil()
        log("[MN] [Init] Attempting to ensure oil on new create/load")
    end

    game.print("[Marine Nauvis] New Game Initialised.")
    log("[MN] [Init] New Game Initialised.")
end)
local SMALL_NEST = "mn-aquatic-spawner-small"
local MEDIUM_NEST = "mn-aquatic-spawner-medium"
local AA_NEST = "mn-aquatic-spawner-strafer-rocket"

local function return_evolution()
    local surface = game.surfaces["nauvis"]
    local evolution = game.forces.enemy.get_evolution_factor(surface)
    return evolution
end

local function evolution_chance(start_evo, end_evo, evolution)
    evolution = evolution or return_evolution()
    log("[MN] [Evolution] " .. evolution)
    return math.max(0, math.min(1,
        (evolution - start_evo) / (end_evo - start_evo)
    ))
end

local function choose_satellite_nest()
    local roll = math.random()

    if roll < 0.5 then
        log("[MN] [Evolution] Chose small nest " .. SMALL_NEST)
        return SMALL_NEST
    else
        log("[MN] [Evolution] Chose medium nest " .. MEDIUM_NEST)
        return MEDIUM_NEST
    end
end

local function create_satellite_nests(surface, nest)
    local placed_nests = {}
    if not nest.valid then return end

    local SATELLITE_COUNT_MIN = settings.global["mn-aquatic-satellite-count-min"].value
    local SATELLITE_COUNT_MAX = settings.global["mn-aquatic-satellite-count-max"].value
    local MIN_NEST_SEPARATION = settings.global["mn-aquatic-min-nest-separation"].value
    local MIN_DISTANCE = settings.global["mn-aquatic-min-distance"].value
    local MAX_DISTANCE = settings.global["mn-aquatic-max-distance"].value

    -- Fuck the guy that reminded me about this edge case
    if SATELLITE_COUNT_MIN > SATELLITE_COUNT_MAX then
        SATELLITE_COUNT_MAX = SATELLITE_COUNT_MIN
    end

    local position = {
        x = nest.position.x,
        y = nest.position.y
    }

    local force = nest.force
    local existing = surface.count_entities_filtered{
        name = {SMALL_NEST, MEDIUM_NEST},
        position = position,
        radius = MAX_DISTANCE + 5
    }

    if existing > 0 then return end

    -- Guarantee (not really, but try to add) one rocket (AA) satellite strafer nest, IF, the evolution is right
    local armed_nest_min = settings.global["mn-aquatic-armed-nest-min-evolution"].value
    local armed_nest_max = settings.global["mn-aquatic-armed-nest-max-evolution"].value
    local chance = evolution_chance(armed_nest_min, armed_nest_max)
    log("[MN] [Evolution] Chance for AA nest: " .. chance)
    if math.random() < chance then
        local rocket_position = {
            x = position.x + math.cos(math.random() * math.pi * 2) * math.random(MIN_DISTANCE, MAX_DISTANCE),
            y = position.y + math.sin(math.random() * math.pi * 2) * math.random(MIN_DISTANCE, MAX_DISTANCE)
        }

        local valid_position = surface.find_non_colliding_position(
            AA_NEST,
            rocket_position,
            8,
            1
        )

        if valid_position then
            local created = surface.create_entity{
                name = AA_NEST,
                position = valid_position,
                force = force,
                direction = math.random(0, 7)
            }

            if created then
                table.insert(placed_nests, {
                    x = created.position.x,
                    y = created.position.y
                })
            end
        end
    end

    local count = math.random(
        SATELLITE_COUNT_MIN,
        SATELLITE_COUNT_MAX
    )

    for i = 1, count do
        local angle = math.random() * math.pi * 2
        local distance = math.random(MIN_DISTANCE, MAX_DISTANCE)

        local target = {
            x = position.x + math.cos(angle) * distance,
            y = position.y + math.sin(angle) * distance
        }

        local nest_type = choose_satellite_nest()

        local valid_position = surface.find_non_colliding_position(
            nest_type,
            target,
            8,
            1
        )

        if valid_position then
            local too_close = false

            for _, placed in pairs(placed_nests) do
                local dx = valid_position.x - placed.x
                local dy = valid_position.y - placed.y

                if math.sqrt(dx * dx + dy * dy) < MIN_NEST_SEPARATION then
                    too_close = true
                    break
                end
            end

            if not too_close then
                local created = surface.create_entity{
                    name = nest_type,
                    position = valid_position,
                    force = force,
                    direction = math.random(0, 7)
                }

                if created then
                    table.insert(placed_nests, {
                        x = created.position.x,
                        y = created.position.y
                    })
                end
            end
        end
    end
end

return {
    evolution_chance = evolution_chance,
    choose_satellite_nest = choose_satellite_nest,
    create_satellite_nests = create_satellite_nests
}
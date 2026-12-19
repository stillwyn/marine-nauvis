local aquatic_colony = require("aquatic-colony")

local BASIC_NEST = "mn-aquatic-spawner"
local STRAFER_NEST = "mn-aquatic-spawner-strafer"
local STRAFER_NEST_EXPLOSIVE = "mn-aquatic-spawner-strafer-explosive"
local STRAFER_NEST_BULLET = "mn-aquatic-spawner-strafer-bullet"

local function handle_chunk_generation(event)
    local surface = event.surface

    local nests = surface.find_entities_filtered{
        name = BASIC_NEST,
        area = event.area
    }

    for _, nest in pairs(nests) do
        local replacement_name = nil
        local roll = math.random()
        local reaver_chance = settings.global["mn-aquatic-reaver-nest-chance"].value

        if roll < reaver_chance then
            local reaver_nests = {
                STRAFER_NEST
            }

            -- If the evolution is generally advancing; add the ability for armed nests to appear
            local armed_nest_min = settings.global["mn-aquatic-armed-nest-min-evolution"].value
            local armed_nest_max = settings.global["mn-aquatic-armed-nest-max-evolution"].value
            local chance = aquatic_colony.evolution_chance(armed_nest_min, armed_nest_max)
            log("[MN] [Evolution] Chance for Armed nests: " .. chance)
            if math.random() < chance then
                table.insert(reaver_nests, STRAFER_NEST_EXPLOSIVE)
                table.insert(reaver_nests, STRAFER_NEST_BULLET)
            end

            replacement_name = reaver_nests[math.random(#reaver_nests)]
        end

        aquatic_colony.create_satellite_nests(surface, nest)

        if replacement_name then
            local replacement = surface.create_entity{
                name = replacement_name,
                position = nest.position,
                force = nest.force,
                direction = nest.direction
            }

            if replacement then
                nest.destroy()
            end
            
            return -- Exit here incase we want to run other functions *specifically* on non-reaver colonies after
        end
    end
end

script.on_event(defines.events.on_chunk_generated, function(event)
    handle_chunk_generation(event)
end)
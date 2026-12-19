local PLATFORM_TILES = {
    ["mn-aquatic-tile-landfill-plastic"] = true,
    ["mn-aquatic-tile-landfill-plastic-plain"] = true,
    ["landfill"] = true,
    ["concrete"] = true,
    ["hazard-concrete"] = true,
    ["refined-concrete"] = true,
    ["refined-hazard-concrete"] = true,
    ["ice-platform"] = true,
    -- ["mn-aquatic-tile-landfill-iron"] = true,
}

local REPLACEMENT_TILE = "water"

-- Please excuse this spaghetti :)
-- The idea here is to destroy critical infrastructure but not necessarily punish the players platform for just... existing
local PLATFORM_BUILDINGS = {
    -- Marine Nauvis
    ["mn-aquatic-plastic-wall"] = true,
    ["mn-aquatic-iron-wall"] = true,

    -- Factorissimo
    ["factory-1"] = true,
    ["factory-2"] = true,
    ["factory-3"] = true,

    -- Dredgeworks
    ["seafloor-drill"] = true,

    -- Cargo Ships
    ["oil_rig"] = true,
    ["ship-loading-pump"] = true,
    ["ship-unloading-pump"] = true,
    ["floating-electric-pole"] = true,
    ["port"] = true,

    -- Factorio Base + Space Age
    ["offshore-pump"] = true,
    ["stone-furnace"] = true,
    ["steel-furnace"] = true,
    ["electric-furnace"] = true,
    ["boiler"] = true,
    ["steam-engine"] = true,
    ["steam-turbine"] = true,
    ["solar-panel"] = true,
    ["accumulator"] = true,
    ["nuclear-reactor"] = true,
    ["heat-exchanger"] = true,
    ["heat-pipe"] = true,
    ["assembling-machine-1"] = true,
    ["assembling-machine-2"] = true,
    ["assembling-machine-3"] = true,
    ["oil-refinery"] = true,
    ["chemical-plant"] = true,
    ["centrifuge"] = true,
    ["lab"] = true,
    ["beacon"] = true,
    ["storage-tank"] = true,
    ["rocket-silo"] = true,
    ["cargo-landing-pad"] = true,
    ["cargo-bay"] = true,
    ["radar"] = true,
    ["pump"] = true,
    -- Defenses
    ["gate"] = true,
    ["stone-wall"] = true,
    ["gun-turret"] = true,
    ["laser-turret"] = true,
    ["flamethrower-turret"] = true,
    ["artillery-turret"] = true,
    ["rocket-turret"] = true,
    ["tesla-turret"] = true,
    ["railgun-turret"] = true,
    -- Electricity
    -- ["small-electric-pole"] = true,
    -- ["medium-electric-pole"] = true,
    ["big-electric-pole"] = true,
    ["substation"] = true,
    -- Trains (who would ever do this?!)
    ["rail"] = true,
    ["rail-ramp"] = true,
    ["rail-support"] = true,
    ["train-stop"] = true,
    ["locomotive"] = true,
    ["cargo-wagon"] = true,
    ["fluid-wagon"] = true,
    ["artillery-wagon"] = true,
    -- Robots
    ["logistic-robot"] = true,
    ["construction-robot"] = true,
    ["active-provider-chest"] = true,
    ["passive-provider-chest"] = true,
    ["storage-chest"] = true,
    ["requester-chest"] = true,
    ["buffer-chest"] = true,
    ["roboport"] = true,
}

local function damage_platform_area(surface, position, radius)
    local tiles_to_set = {}

    local min_x = math.floor(position.x - radius)
    local max_x = math.floor(position.x + radius)
    local min_y = math.floor(position.y - radius)
    local max_y = math.floor(position.y + radius)

    for x = min_x, max_x do
        for y = min_y, max_y do
            local dx = x + 0.5 - position.x
            local dy = y + 0.5 - position.y

            if dx * dx + dy * dy <= radius * radius then
                local tile = surface.get_tile(x, y)

                if PLATFORM_TILES[tile.name] then
                    tiles_to_set[#tiles_to_set + 1] = {
                        name = REPLACEMENT_TILE,
                        position = {x, y}
                    }
                end
            end
        end
    end

    if #tiles_to_set > 0 then
        surface.set_tiles(tiles_to_set, true)
    end
end

script.on_event(defines.events.on_post_entity_died, function(event)
    if not PLATFORM_BUILDINGS[event.prototype.name] then
        return
    end

    if not settings.global["mn-aquatic-tile-destruction"].value then
        return
    end

    local surface = game.surfaces[event.surface_index]
    if not surface then
        return
    end

    local box = event.prototype.collision_box
    local width = 0
    local height = 0

    log("[MN] [LAND DAMAGE] Entity died: " .. event.prototype.name .. " at position: " .. serpent.line(event.position) .. " with collision box: " .. serpent.line(box))
    
    local width = box.right_bottom.x - box.left_top.x
    local height = box.right_bottom.y - box.left_top.y

    local footprint_radius = math.sqrt(
        (width / 2) ^ 2 +
        (height / 2) ^ 2
    )

    local destruction_radius = footprint_radius + 2

    damage_platform_area(
        surface,
        event.position,
        destruction_radius
    )
end)
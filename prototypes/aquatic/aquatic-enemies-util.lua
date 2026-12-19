local function mn_prefix()
    return "mn-aquatic-"
end

local function exists(value)
    return value ~= nil
end

local function replace_tint(prototype, custom_tint, leg)
    if type(prototype) ~= "table" then return end
    local leg = leg or nil

    for key, child in pairs(prototype) do

        if type(child) == "table" then
            replace_tint(child, custom_tint, leg)
        end

    end

    if prototype.filename or prototype.filenames or prototype.stripes then
        prototype.tint = custom_tint
        prototype.tint_as_overlay = custom_tint ~= nil and true or nil

        -- log("[MN] [TINT] Found tint, set to: " .. serpent.block(custom_tint, {comment = false, compact = true}))

        if leg == nil then return end

        log ("[MN] [TINT] Leg: " .. leg)

        local leg_prototype = data.raw["spider-leg"][leg]

        if leg_prototype then
            replace_tint(leg_prototype, custom_tint)
        else
            log("[MN] [WARNING] Could not find leg prototype: " .. strafer_leg)
        end
    end
end

local function replace_graphics_paths(value)
    if type(value) ~= "table" then return end

    -- Removes gleba sprite tinting
    value.tint = nil
    value.tint_as_overlay = nil
    
    for key, child in pairs(value) do

        if type(child) == "table" then
            replace_graphics_paths(child, custom_tint)

        elseif type(child) == "string" then

            local original = child

            if child:match("^__space%-age__/graphics/entity/") or
               child:match("^__space%-age__/graphics/icons/") or
               child:match("^__base__/graphics/entity/") or
               child:match("^__base__/graphics/icons/") then

                if (child:match("biter")) then return end -- Weird half measure to make spitters work. If I ever want aquatic biters... rip

                local should_preserve =
                    child:match("/entity/spitter/") or
                    child:match("/entity/wriggler/")

                local is_unused_asset =
                    child:match("%-shadow") or
                    child:match("%-mask") or
                    child:match("%-tint") or
                    child:match("%-map") or
                    child:match("%-reflection") or
                    child:match("blood%-puddle")

                if should_preserve and is_unused_asset then
                    goto continue
                end

                child = child:gsub(
                    "^__space%-age__/graphics/",
                    "__marine-nauvis__/graphics/"
                )

                child = child:gsub(
                    "^__base__/graphics/",
                    "__marine-nauvis__/graphics/"
                )

                child = child:gsub(
                    "(/entity/)([^/]+)(/)",
                    "%1aquatic-%2%3"
                )

                if original ~= child then
                    -- log("[MN] " .. original .. " -> " .. child)
                    value[key] = child
                end
            end
        end
        ::continue::
    end
end

local function get_leg_hit_the_ground_trigger(scale)
  return {
    {
        type = "create-particle",
        particle_name = "glass-particle-small",
        probability = 1,
        affects_target = false,
        show_in_tooltip = false,
        apply_tile_tint = "secondary",
        offset_deviation = { { -0.0, -0.0 }, { 0.0, 0.0 } },
        initial_height = 0,
        initial_height_deviation = 0,

        frame_speed = 0.1,
        frame_speed_deviation = 0,
        initial_vertical_speed = 0.05,
        initial_vertical_speed_deviation = 0.10,

        speed_from_center = 0.1,
        speed_from_center_deviation = 0.08,

        tail_width = 100 * scale,
        tail_length = 50 * scale,
        tail_length_deviation = 5,
    }
  }
end

local function handle_strafer_projectile(prototype, new_projectile, projectile_cooldown, projectile_range, projectile_type, projectile_deviation, projectile_sound, projectile_speed, projectile_max_range)
    projectile_cooldown = projectile_cooldown or 600 -- 10 seconds by default
    projectile_range = projectile_range or 150
    projectile_max_range = projectile_max_range or projectile_range
    projectile_type = projectile_type or "projectile"
    projectile_deviation = projectile_deviation or 0.01
    projectile_sound = projectile_sound or prototype.attack_parameters.sound
    projectile_speed = projectile_speed or 0.2
    projectile_audible_modifier = projectile_sound ~= prototype.attack_parameters.sound and 2.5 or 5
    log("[MN] [STRAFER PROJECTILE] Changed projectile for " .. prototype.name .. " -> " .. new_projectile)
    return
    {
        type = projectile_type,
        ammo_category = "biological",
        cooldown = projectile_cooldown, 
        range = projectile_range,
        use_shooter_direction = true,
        sound = projectile_sound,
        audible_distance_modifier = projectile_audible_modifier,
        ammo_type =
        {
            action =
            {
                type = "direct",
                action_delivery =
                {
                    type = projectile_type,
                    projectile = new_projectile,
                    direction_deviation = projectile_deviation,
                    -- projectile = "blue-laser", LMAO, a part of me likes this idea
                    starting_speed = projectile_speed,
                    max_range = projectile_max_range
                }
            }
        }
    }
end

local function handle_strafer_projectile_stream(prototype, projectile_cooldown, projectile_range)
    projectile_cooldown = projectile_cooldown or 100
    projectile_range = projectile_range or 25
    
    local spitter_attack_params = (table.deepcopy(data.raw["unit"]["big-spitter"])).attack_parameters
    spitter_attack_params.cooldown = projectile_cooldown
    spitter_attack_params.range = projectile_range

    return spitter_attack_params
end

return {
    replace_tint = replace_tint,
    replace_graphics_paths = replace_graphics_paths,
    get_leg_hit_the_ground_trigger = get_leg_hit_the_ground_trigger,
    handle_strafer_projectile = handle_strafer_projectile,
    handle_strafer_projectile_stream = handle_strafer_projectile_stream,
    mn_prefix = mn_prefix,
    exists = exists
}
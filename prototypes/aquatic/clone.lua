local aquatic_enemies_util = require("aquatic-enemies-util")

local function clone_corpse(prototype_type, prototype_name, new_corpse)
    local original_prototype = data.raw[prototype_type][prototype_name]
    assert(original_prototype, "Could not find prototype: " .. prototype_name)

    local new_prototype = table.deepcopy(original_prototype)
    new_prototype.name = new_corpse

    aquatic_enemies_util.replace_graphics_paths(new_prototype)

    data:extend({new_prototype})

    log("[MN] [CORPSE] Cloned " .. prototype_name .. " -> " .. new_corpse)
end

local function clone_legs(prototype, original_legs, new_leg, scale)
    local new_legs = {}

    -- Add hit ground effects to the legs, use retextured legs
    for i, original_leg in ipairs(original_legs) do
        new_legs[i] = {
            leg = new_leg,
            mount_position = original_leg.mount_position,
            ground_position = original_leg.ground_position,
            walking_group = original_leg.walking_group,
            leg_hit_the_ground_trigger = aquatic_enemies_util.get_leg_hit_the_ground_trigger(scale)
        }
    end

    prototype.spider_engine = {
        walking_group_overlap = 0.6,
        legs = new_legs
    }

    return prototype
end

local function handle_spider_leg(leg_prototype, speed_multiplier, acceleration_multiplier)
    speed_multiplier = speed_multiplier or 0.5
    acceleration_multiplier = acceleration_multiplier or 0.15

    if aquatic_enemies_util.exists(leg_prototype.initial_movement_speed) then
        leg_prototype.initial_movement_speed =
            leg_prototype.initial_movement_speed * speed_multiplier
    end

    if aquatic_enemies_util.exists(leg_prototype.movement_acceleration) then
        leg_prototype.movement_acceleration =
            leg_prototype.movement_acceleration * acceleration_multiplier
    end

    return leg_prototype
end

local function handle_spider_unit(prototype, prefix, subtype)
    for _, leg_prototype in pairs(prototype.spider_engine.legs) do
        leg_prototype.leg = leg_prototype.leg:gsub(
            "^",
            aquatic_enemies_util.mn_prefix()
        )
    end

    local scales = {
        small = 0.9,
        medium = 1.2,
        big = 1.6
    }

    local scale = scales[prefix]

    prototype.dying_trigger_effect =
    {
        {
            type = "create-entity",
            entity_name = aquatic_enemies_util.mn_prefix() .. prefix .. "-wriggler-pentapod-premature",
            offsets =
            {
                util.rotate_position({0,1}, 0.1),
                util.rotate_position({0,1}, 0.3),
                util.rotate_position({0,1}, 0.5),
                util.rotate_position({0,1}, 0.7),
                util.rotate_position({0,1}, 0.9),
            }
        }
    }

    prototype.buildable_entities = {"mn-aquatic-spawner-small", "mn-aquatic-spawner-medium", "mn-aquatic-spawner"}

    -- prototype.attack_parameters = aquatic_enemies_util.handle_strafer_projectile(prototype, "mn-aquatic-poison-capsule")
    prototype.attack_parameters = aquatic_enemies_util.handle_strafer_projectile_stream(prototype, 120, 50)
    prototype.height = prototype.height * 1.3 -- I didn't want these to be too much taller, but enough
    prototype.torso_rotation_speed = 1
    prototype.vision_distance = 40
    prototype.max_pursue_distance = 110
    -- prototype.ai_settings.join_attacks = false

    -- Logic: I wanted these to be a bit more "antisocial" than normal strafers lol
    prototype.ai_settings.strafe_settings = {
        max_distance = 50,
        ideal_distance = 25,
        ideal_distance_tolerance = 2.5,
        ideal_distance_variance = 1,
        ideal_distance_importance = 0.25,
        ideal_distance_importance_variance = 0.1,
        face_target = true
    }

    -- Reconstruct strafer leg prototype name
    local strafer_leg = aquatic_enemies_util.mn_prefix() .. prefix .. "-" .. subtype .. "-pentapod-leg"
    local original_legs = table.deepcopy(prototype.spider_engine.legs)

    prototype = clone_legs(prototype, original_legs, strafer_leg, scale)

    return prototype
end

local function handle_spitter(prototype)
    -- Slow spitter down, divide by 3 to counteract the * 2 we do earlier (is that how it works? Lmao)
    prototype.movement_speed = prototype.movement_speed / 3

    prototype.attack_parameters = aquatic_enemies_util.handle_strafer_projectile(
        prototype,
        "mn-aquatic-poison-capsule",
        -- "mn-aquatic-tesla",
        360, -- 6 seconds
        50, -- range
        nil,
        nil,
        nil,
        0.1 -- speed
    )

    return prototype
end

local function handle_prototype(prototype, prefix)
    prototype.collision_mask = {
        layers = {
            -- ground_tile = true, -- makes it water only
            is_object = true,
            train = true
        },
        not_colliding_with_itself = true
    }

    prototype.resistances =
    {
        {
            type = "poison",
            percent = 100
        },
        {
            type = "fire",
            decrease = 2,
            percent = 30
        }
    }

    if aquatic_enemies_util.exists(prototype.movement_speed) then
        local original_speed = prototype.movement_speed
        local new_speed = original_speed * 2
        log("[MN] [MOVEMENT] Patching " .. prototype.name .. " || " .. original_speed .. " > " .. new_speed)
        prototype.movement_speed = new_speed
    end

    if aquatic_enemies_util.exists(prototype.corpse) then
        local new_corpse = aquatic_enemies_util.mn_prefix() .. prototype.corpse

        clone_corpse("corpse", prototype.corpse, new_corpse)

        prototype.corpse = new_corpse
    end

    return prototype
end

local function clone_enemy(prototype_type, prototype_name, new_name)
    local original_prototype = data.raw[prototype_type][prototype_name]
    local prefix, subtype = original_prototype.name:match("^(%w+)-(%w+)-")
    local new_name = new_name or aquatic_enemies_util.mn_prefix() .. prototype_name

    -- This is a jank measure for spitters that don't have the same formatting as the regex
    if not aquatic_enemies_util.exists(prefix) or not aquatic_enemies_util.exists(subtype) then
        prefix = ""
        subtype = ""
    end

    assert(original_prototype, "Could not find prototype: " .. prototype_name)

    local new_prototype = table.deepcopy(original_prototype)
    new_prototype.name = new_name

    aquatic_enemies_util.replace_graphics_paths(new_prototype)

    if prototype_type == "spider-leg" then
        log("[MN] [SPIDER-LEG] Found spider-leg at " .. original_prototype.name)

        new_prototype = handle_spider_leg(new_prototype)
    end

    if prototype_type == "spider-unit" then
        log("[MN] [SPIDER-UNIT] Found spider-unit at " .. original_prototype.name)

        new_prototype = handle_spider_unit(new_prototype, prefix, subtype)
    end

    if string.find(prototype_name, "spitter") then
        new_prototype = handle_spitter(new_prototype)
    end

    new_prototype = handle_prototype(new_prototype, prefix)

    new_prototype.absorptions_to_join_attack = {
        pollution = 4
    }

    new_prototype.force = "aquatic-enemy"

    log("[MN] [ENEMY] Cloned " .. original_prototype.name .. " -> " .. new_prototype.name)

    data:extend({new_prototype})
end

local function create_special_strafer(config)
    clone_enemy(
        "spider-leg",
        config.base_leg,
        config.new_leg
    )

    clone_corpse(
        "corpse",
        config.base_corpse,
        config.new_corpse
    )

    local strafer = table.deepcopy(
        data.raw["spider-unit"][config.base_unit]
    )

    strafer.name = config.name
    strafer.icon = "__marine-nauvis__/graphics/icons/" .. config.icon
    strafer.corpse = config.new_corpse
    strafer.height = config.height or 1.5

    strafer.attack_parameters = aquatic_enemies_util.handle_strafer_projectile(
        strafer,
        config.projectile,
        config.cooldown,
        config.range,
        config.projectile_type,
        config.projectile_deviation,
        config.projectile_sound,
        config.projectile_speed,
        config.projectile_max_range
    )

    strafer.resistances =
    {
        -- These are explosive units, they should not be fire resistant
        {
            type = "poison",
            percent = 100
        }
    }

    strafer.dying_trigger_effect =
    {
        -- Again, these are explosive reavers
        {
            type = "create-pollution",
            amount = 100
        },
        {
            type = "create-explosion",
            entity_name = "massive-explosion"
        },
        {
            type = "create-fire",
            entity_name = "fire-flame",
            repeat_count = 10
        },
        {
            type = "create-smoke",
            entity_name = "acid-cloud-visual-dummy",
            initial_height = 0,
            speed_from_center = 0.2,
            repeat_count = 20
        },
        {
            type = "nested-result",
            action = {
                type = "area",
                radius = 12,
                action_delivery = {
                    type = "instant",
                    target_effects = {
                        {
                            type = "damage",
                            damage = {
                                amount = 500,
                                type = "explosion"
                            }
                        },
                        {
                            type = "damage",
                            damage = {
                                amount = 500,
                                type = "physical"
                            }
                        }
                    }
                }
            }
        },
        {
            type = "damage-tile",
            radius = 8,
            damage = {
                amount = 500,
                type = "explosion"
            }
        },
        {
            type = "push-back",
            distance = 10
        }
    }

    strafer.ai_settings.strafe_settings = {
        max_distance = config.range * 1.2,
        ideal_distance = (config.range) - 1, -- The -1 is for ammo like the cannon, that will explode *just* before, dealing no damage
        ideal_distance_tolerance = 2.5,
        ideal_distance_variance = 0.3,
        ideal_distance_importance = 0.75,
        ideal_distance_importance_variance = 0.1,
        face_target = true
    }

    strafer.vision_distance = 100
    strafer.max_pursue_distance = config.range * 3

    local strafer_leg = clone_legs(
        strafer,
        strafer.spider_engine.legs,
        config.new_leg,
        config.leg_scale or 1.6
    )

    handle_spider_leg(strafer_leg, 0.25, 0.05)

    aquatic_enemies_util.replace_tint(
        strafer,
        config.tint,
        config.new_leg
    )

    aquatic_enemies_util.replace_tint(
        data.raw["corpse"][config.new_corpse],
        config.tint
    )

    return strafer
end

return {
    clone_legs = clone_legs,
    clone_corpse = clone_corpse,
    clone_enemy = clone_enemy,
    create_special_strafer = create_special_strafer
}
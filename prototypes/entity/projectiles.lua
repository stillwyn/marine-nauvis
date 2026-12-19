local function get_explosion(new_radius, new_damage) 
    return
    {
        type = "nested-result",
        action =
        {
            type = "area",
            radius = new_radius,
            action_delivery =
            {
                type = "instant",
                target_effects =
                {
                    {
                        type = "damage",
                        damage = {amount = new_damage, type = "physical"}
                    },
                    {
                        type = "damage",
                        damage = {amount = new_damage, type = "explosion"}
                    }
                }
            }
        }
    }
end

local mn_aquatic_poison_cloud = table.deepcopy(data.raw["smoke-with-trigger"]["poison-cloud"])
mn_aquatic_poison_cloud.name = "mn-aquatic-poison-cloud"
mn_aquatic_poison_cloud.force = "aquatic-enemy"
mn_aquatic_poison_cloud.action = 
{
    type = "direct",
    action_delivery =
    {
        type = "instant",
        target_effects =
        {
            type = "nested-result",
            action =
            {
                type = "area",
                force = "enemy",
                radius = 5,
                entity_flags = {"breaths-air", "not-repairable", "player-creation"},
                action_delivery =
                {
                    type = "instant",
                    target_effects =
                    {
                        type = "damage",
                        damage = {amount = 2, type = "poison"}
                    },
                    force_condition = "enemy"
                }
            }
        }
    }
}

local mn_aquatic_laser = table.deepcopy(data.raw["projectile"]["blue-laser"])
local mn_aquatic_poison_capsule = table.deepcopy(data.raw["projectile"]["poison-capsule"])
mn_aquatic_poison_capsule.name = "mn-aquatic-poison-capsule"
mn_aquatic_poison_capsule.force = "aquatic-enemy"
mn_aquatic_poison_capsule.max_speed = 0.4
mn_aquatic_poison_capsule.acceleration = 0.2
mn_aquatic_poison_capsule.turn_speed = 0.01
mn_aquatic_poison_capsule.turning_speed_increases_exponentially_with_projectile_speed = false
mn_aquatic_poison_capsule.animation = mn_aquatic_laser.animation
mn_aquatic_poison_capsule.action = 
{
    {
        type = "direct",
        force = "enemy",
        action_delivery =
        {
            type = "instant",
            target_effects =
            {
                {
                    type = "create-smoke",
                    show_in_tooltip = true,
                    entity_name = "mn-aquatic-poison-cloud",
                    initial_height = 0
                },
                {
                    type = "create-particle",
                    particle_name = "poison-capsule-metal-particle",
                    repeat_count = 8,
                    initial_height = 1,
                    initial_vertical_speed = 0.1,
                    initial_vertical_speed_deviation = 0.05,
                    offset_deviation = {{-0.1, -0.1}, {0.1, 0.1}},
                    speed_from_center = 0.05,
                    speed_from_center_deviation = 0.01
                }
            }
        }
    }
}

local mn_aquatic_strafer_rocket = table.deepcopy(data.raw["projectile"]["rocket"])
mn_aquatic_strafer_rocket.name = "mn-aquatic-strafer-rocket"
mn_aquatic_strafer_rocket.force = "aquatic-enemy"
mn_aquatic_strafer_rocket.force_condition = "enemy"
-- mn_aquatic_strafer_rocket.direction_only = true -- we want homing rockets, actually
mn_aquatic_strafer_rocket.max_speed = 0.8
mn_aquatic_strafer_rocket.acceleration = 0.2
mn_aquatic_strafer_rocket.collision_box = {{-0.01, -0.01}, {0.01, 0.01}}
mn_aquatic_strafer_rocket.hit_collision_mask = {
    layers={player=true, train=true, is_object=true}, not_colliding_with_itself=true
}

mn_aquatic_strafer_rocket.action =
{
    type = "direct",
    force = "enemy",
    action_delivery =
    {
        type = "instant",
        target_effects =
        {
            {
                type = "create-entity",
                entity_name = "big-explosion",
                only_when_visible = true
            },
            {
                type = "damage",
                damage = {amount = 200, type = "explosion"}
            },
            {
                type = "create-entity",
                entity_name = "medium-scorchmark-tintable",
                check_buildability = true
            },
            {
                type = "invoke-tile-trigger",
                repeat_count = 1
            },
            {
                type = "destroy-decoratives",
                from_render_layer = "decorative",
                to_render_layer = "object",
                include_soft_decoratives = true, -- soft decoratives are decoratives with grows_through_rail_path = true
                include_decals = false,
                invoke_decorative_trigger = true,
                decoratives_with_trigger_only = false, -- if true, destroys only decoratives that have trigger_effect set
                radius = 3.5 -- large radius for demostrative purposes
            },
            {
                type = "nested-result",
                action =
                {
                    type = "area",
                    force = "enemy",
                    radius = 10,
                    action_delivery =
                    {
                        type = "instant",
                        target_effects =
                        {
                            {
                                type = "damage",
                                damage = {amount = 200, type = "explosion"}
                            },
                            {
                                type = "create-entity",
                                entity_name = "explosion",
                                only_when_visible = true
                            }
                        }
                    }
                }
            }
        }
    }
}

local mn_aquatic_strafer_rocket_explosive = table.deepcopy(data.raw["projectile"]["explosive-rocket"])
mn_aquatic_strafer_rocket_explosive.name = "mn-aquatic-strafer-rocket-explosive"
mn_aquatic_strafer_rocket_explosive.force = "aquatic-enemy"
mn_aquatic_strafer_rocket_explosive.force_condition = "enemy"
mn_aquatic_strafer_rocket_explosive.max_speed = 1.0
mn_aquatic_strafer_rocket_explosive.acceleration = 0.3
mn_aquatic_strafer_rocket_explosive.collision_box = {{-0.01, -0.01}, {0.01, 0.01}}
mn_aquatic_strafer_rocket_explosive.hit_collision_mask = {
    layers={player=true, train=true, is_object=true}, not_colliding_with_itself=true
}

mn_aquatic_strafer_rocket_explosive.action =
{
    type = "direct",
    force = "enemy",
    action_delivery =
    {
        type = "instant",
        target_effects =
        {
            {
                type = "create-entity",
                entity_name = "massive-explosion",
                only_when_visible = true
            },
            {
                type = "damage",
                damage = {amount = 400, type = "explosion"}
            },
            {
                type = "create-entity",
                entity_name = "medium-scorchmark-tintable",
                check_buildability = true
            },
            {
                type = "invoke-tile-trigger",
                repeat_count = 1
            },
            {
                type = "destroy-decoratives",
                from_render_layer = "decorative",
                to_render_layer = "object",
                include_soft_decoratives = true, -- soft decoratives are decoratives with grows_through_rail_path = true
                include_decals = false,
                invoke_decorative_trigger = true,
                decoratives_with_trigger_only = false, -- if true, destroys only decoratives that have trigger_effect set
                radius = 3.5 -- large radius for demostrative purposes
            },
            {
                type = "nested-result",
                action =
                {
                    type = "area",
                    force = "enemy",
                    radius = 10,
                    action_delivery =
                    {
                        type = "instant",
                        target_effects =
                        {
                            {
                                type = "damage",
                                damage = {amount = 400, type = "explosion"}
                            },
                            {
                                type = "create-entity",
                                entity_name = "explosion",
                                only_when_visible = true
                            }
                        }
                    }
                }
            }
        }
    }
}

local mn_aquatic_strafer_artillery = table.deepcopy(data.raw["artillery-projectile"]["artillery-projectile"])
local mn_aquatic_strafer_cannon = table.deepcopy(data.raw["projectile"]["cannon-projectile"])
mn_aquatic_strafer_cannon.name = "mn-aquatic-strafer-cannon"
mn_aquatic_strafer_cannon.force = "aquatic-enemy"
mn_aquatic_strafer_cannon.force_condition = "enemy"
mn_aquatic_strafer_cannon.direction_only = true
mn_aquatic_strafer_cannon.max_speed = 0.6
mn_aquatic_strafer_cannon.acceleration = 0.01
mn_aquatic_strafer_cannon.collision_box = {{-0.01, -0.01}, {0.01, 0.01}}
mn_aquatic_strafer_cannon.hit_collision_mask = {layers={player=true, train=true, is_object=true}, not_colliding_with_itself=true}
mn_aquatic_strafer_cannon.animation = mn_aquatic_strafer_artillery.picture
mn_aquatic_strafer_cannon.action = {
    type = "direct",
    action_delivery = {
        type = "instant",
        target_effects = {
            {
                type = "nested-result",
                action = {
                    type = "area",
                    force = "enemy",
                    radius = 2.0,
                    action_delivery = {
                        type = "instant",
                        target_effects = {
                            {
                                type = "damage",
                                damage = {amount = 100, type = "physical"}
                            },
                            {
                                type = "damage",
                                damage = {amount = 100, type = "explosion"}
                            },
                            {
                                type = "create-entity",
                                entity_name = "explosion"
                            }
                        }
                    }
                }
            }
        }
    }
}

local mn_aquatic_strafer_explosive_cannon = table.deepcopy(data.raw["projectile"]["explosive-cannon-projectile"])
-- This is actually meant to be an artillery cannon, but since spider-units can't fire artillery-projectile we're janking this
mn_aquatic_strafer_explosive_cannon.name = "mn-aquatic-strafer-explosive-cannon"
mn_aquatic_strafer_explosive_cannon.direction_only = true
mn_aquatic_strafer_explosive_cannon.max_speed = 0.7
mn_aquatic_strafer_explosive_cannon.acceleration = 0.1
mn_aquatic_strafer_explosive_cannon.final_action = mn_aquatic_strafer_artillery.final_action
mn_aquatic_strafer_explosive_cannon.animation = mn_aquatic_strafer_artillery.picture

mn_aquatic_strafer_explosive_cannon.hit_collision_mask = {
    layers={}, not_colliding_with_itself=true -- We want to rely solely on the max_range attack param to detonate the shell, not collisions
}

mn_aquatic_strafer_artillery.action.action_delivery.target_effects[1] = get_explosion(12, 1000)
mn_aquatic_strafer_explosive_cannon.action = mn_aquatic_strafer_artillery.action

data:extend({mn_aquatic_strafer_explosive_cannon})

local mn_aquatic_strafer_railgun = table.deepcopy(data.raw["projectile"]["mn-aquatic-strafer-explosive-cannon"])
mn_aquatic_strafer_railgun.name = "mn-aquatic-strafer-railgun"
mn_aquatic_strafer_railgun.max_speed = 2
mn_aquatic_strafer_railgun.acceleration = 1
mn_aquatic_strafer_railgun.animation = mn_aquatic_strafer_artillery.picture
mn_aquatic_strafer_railgun.action.action_delivery.target_effects[1] = get_explosion (5, 10000)
mn_aquatic_strafer_railgun.hit_collision_mask = {layers={player=true, train=true, is_object=true}, not_colliding_with_itself=true}

local mn_aquatic_strafer_machinegun = table.deepcopy(data.raw["projectile"]["shotgun-pellet"])
mn_aquatic_strafer_machinegun.name = "mn-aquatic-strafer-machinegun"
mn_aquatic_strafer_machinegun.force = "aquatic-enemy"
mn_aquatic_strafer_machinegun.force_condition = "enemy"
mn_aquatic_strafer_machinegun.action =
{
    type = "direct",
    force = "enemy",
    action_delivery =
    {
        type = "instant",
        target_effects =
        {
            {
                type = "activate-impact",
                deliver_category = "bullet"
            },
            {
                type = "damage",
                damage = {amount = 20, type = "physical"}
            },
            {
                type = "create-entity",
                entity_name = "small-explosion-hit"
            },
            {
                type = "create-sticker",
                sticker = "shotgun-impact-sticker"
            }
        }
    }
}

local mn_aquatic_strafer_grenade = table.deepcopy(data.raw["projectile"]["grenade"])
mn_aquatic_strafer_grenade.name = "mn-aquatic-strafer-grenade"
mn_aquatic_strafer_grenade.force = "aquatic-enemy"
mn_aquatic_strafer_grenade.force_condition = "enemy"
mn_aquatic_strafer_grenade.direction_only = true
mn_aquatic_strafer_grenade.action = {
    {
        type = "direct",
        force = "enemy",
        action_delivery =
        {
            type = "instant",
            target_effects =
            {
                {
                    type = "create-entity",
                    entity_name = "grenade-explosion"
                },
                {
                    type = "create-entity",
                    entity_name = "small-scorchmark-tintable",
                    check_buildability = true
                },
                {
                    type = "invoke-tile-trigger",
                    repeat_count = 1
                },
                {
                    type = "destroy-decoratives",
                    from_render_layer = "decorative",
                    to_render_layer = "object",
                    include_soft_decoratives = true, -- soft decoratives are decoratives with grows_through_rail_path = true
                    include_decals = false,
                    invoke_decorative_trigger = true,
                    decoratives_with_trigger_only = false, -- if true, destroys only decoratives that have trigger_effect set
                    radius = 2.25 -- large radius for demostrative purposes
                }
            }
        }
    },
    {
        type = "area",
        force = "enemy",
        radius = 15,
        action_delivery =
        {
            type = "instant",
            target_effects =
            {
                {
                    type = "damage",
                    damage = {amount = 200, type = "explosion"}
                },
                {
                    type = "create-entity",
                    entity_name = "explosion"
                }
            }
        }
    }
}

local mn_aquatic_strafer_grenade_cluster = table.deepcopy(data.raw["projectile"]["grenade"])
mn_aquatic_strafer_grenade_cluster.name = "mn-aquatic-strafer-grenade-cluster"
mn_aquatic_strafer_grenade_cluster.force = "aquatic-enemy"
mn_aquatic_strafer_grenade_cluster.force_condition = "enemy"
mn_aquatic_strafer_grenade_cluster.action = {
    {
        type = "direct",
        force = "enemy",
        action_delivery =
        {
            type = "instant",
            target_effects =
            {
                {
                    type = "create-entity",
                    entity_name = "grenade-explosion"
                },
                {
                    type = "create-entity",
                    entity_name = "small-scorchmark-tintable",
                    check_buildability = true
                },
                {
                    type = "invoke-tile-trigger",
                    repeat_count = 1
                },
                {
                    type = "destroy-decoratives",
                    from_render_layer = "decorative",
                    to_render_layer = "object",
                    include_soft_decoratives = true, -- soft decoratives are decoratives with grows_through_rail_path = true
                    include_decals = false,
                    invoke_decorative_trigger = true,
                    decoratives_with_trigger_only = false, -- if true, destroys only decoratives that have trigger_effect set
                    radius = 2.25 -- large radius for demostrative purposes
                }
            }
        }
    },
    {
        type = "area",
        force = "enemy",
        radius = 15,
        action_delivery =
        {
            type = "instant",
            target_effects =
            {
                {
                    type = "damage",
                    damage = {amount = 50, type = "explosion"}
                },
                {
                    type = "create-entity",
                    entity_name = "explosion"
                }
            }
        }
    }
}

data:extend({mn_aquatic_strafer_grenade, mn_aquatic_strafer_grenade_cluster}) -- we need to extend here to use in the mortar prototype. Well, we don't *need* to but womp womp

local mn_aquatic_strafer_cluster = table.deepcopy(data.raw["projectile"]["cluster-grenade"])
mn_aquatic_strafer_cluster.name = "mn-aquatic-strafer-mortar"
mn_aquatic_strafer_cluster.force = "aquatic-enemy"
mn_aquatic_strafer_cluster.force_condition = "enemy"
mn_aquatic_strafer_cluster.direction_only = true
mn_aquatic_strafer_cluster.hit_collision_mask = {
    layers={}, not_colliding_with_itself=true -- We want to rely solely on the max_range attack param to detonate the shell, not collisions
}

mn_aquatic_strafer_cluster.action =
{
    {
        type = "direct",
        force = "enemy",
        action_delivery =
        {
            type = "instant",
            target_effects =
            {
                {
                    type = "create-entity",
                    entity_name = "grenade-explosion"
                },
                {
                    type = "create-entity",
                    entity_name = "small-scorchmark-tintable",
                    check_buildability = true
                }
            }
        }
    },
    {
        type = "cluster",
        force = "enemy",
        cluster_count = 10,
        distance = 8,
        distance_deviation = 2,
        action_delivery =
        {
            type = "projectile",
            projectile = "mn-aquatic-strafer-grenade-cluster",
            force = "enemy",
            direction_deviation = 0.4,
            starting_speed = 0.25,
            starting_speed_deviation = 0.3
        }
    }
}

require("projectiles-tesla")

data:extend({
    mn_aquatic_poison_cloud,
    mn_aquatic_poison_capsule,
    mn_aquatic_strafer_rocket,
    mn_aquatic_strafer_rocket_explosive,
    mn_aquatic_strafer_cannon,
    mn_aquatic_strafer_railgun,
    mn_aquatic_strafer_machinegun,
    mn_aquatic_strafer_cluster
})
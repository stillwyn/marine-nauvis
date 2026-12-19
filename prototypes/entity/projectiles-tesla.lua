local mn_aquatic_tesla_beam_start = table.deepcopy(data.raw["beam"]["chain-tesla-gun-beam-start"])
local mn_aquatic_tesla_beam_start_sound = mn_aquatic_tesla_beam_start.action.action_delivery.target_effects[5].sound
mn_aquatic_tesla_beam_start.name = "mn-aquatic-tesla-beam-start"
mn_aquatic_tesla_beam_start.action =
{
    type = "direct",
    force = "enemy",
    action_delivery =
    {
        type = "instant",
        target_effects =
        {
            {
                type = "damage",
                damage = { amount = 30, type = "electric"}
            },
            {
                type = "push-back",
                distance = 0.5
            },
            {
                type = "create-sticker",
                sticker = "tesla-turret-stun"
            },
            {
                type = "create-sticker",
                sticker = "tesla-turret-slow"
            },
            {
                type = "play-sound",
                sound = mn_aquatic_tesla_beam_start_sound
            }
        }
    }
}

local mn_aquatic_tesla_beam_bounce = table.deepcopy(data.raw["beam"]["chain-tesla-gun-beam-bounce"])
mn_aquatic_tesla_beam_bounce.name = "mn-aquatic-tesla-beam-bounce"
mn_aquatic_tesla_beam_bounce.action =
{
    type = "direct",
    force = "enemy",
    action_delivery =
    {
        type = "instant",
        target_effects =
        {
            {
                type = "damage",
                damage = { amount = 30, type = "electric"}
            },
            {
                type = "push-back",
                distance = 0.25
            },
            {
                type = "create-sticker",
                sticker = "tesla-turret-stun"
            },
            {
                type = "create-sticker",
                sticker = "tesla-turret-slow"
            }
        }
    }
}

local mn_aquatic_tesla_chain = table.deepcopy(data.raw["chain-active-trigger"]["chain-tesla-gun-chain"])
mn_aquatic_tesla_chain.name = "mn-aquatic-tesla-chain"
mn_aquatic_tesla_chain.max_jumps = 0
mn_aquatic_tesla_chain.action =
{
    type = "direct",
    force = "enemy",
    action_delivery =
    {
        type = "beam",
        beam = "mn-aquatic-tesla-beam-bounce",
        max_length = 12 + 0.5,
        duration = 30,
        add_to_shooter = false,
        destroy_with_source_or_target = false,
        source_offset = {0, 0}, -- should match beam's target_offset
    }
}

data:extend({mn_aquatic_tesla_beam_start, mn_aquatic_tesla_beam_bounce, mn_aquatic_tesla_chain})

local mn_aquatic_tesla = table.deepcopy(data.raw["projectile"]["blue-laser"])
mn_aquatic_tesla.name = "mn-aquatic-tesla"
mn_aquatic_tesla.force = "aquatic-enemy"
mn_aquatic_tesla.max_speed = 0.4
mn_aquatic_tesla.acceleration = 0.2
mn_aquatic_tesla.turn_speed = 0.01
mn_aquatic_tesla.turning_speed_increases_exponentially_with_projectile_speed = false
mn_aquatic_tesla.direction_only = true
mn_aquatic_tesla.collision_box = {{-0.2, -0.2}, {0.2, 0.2}}
mn_aquatic_tesla.hit_collision_mask = {layers={player=true, train=true, is_object=true}, not_colliding_with_itself=true}
mn_aquatic_tesla.action =
{
    type = "direct",
    action_delivery =
    {
        type = "instant",
        target_effects =
        {
            -- Chain effect must go first in case the beam kills the target
            {
                type = "nested-result",
                force = "enemy",
                action =
                {
                    type = "direct",
                    action_delivery =
                    {
                        type = "chain",
                        chain = "mn-aquatic-tesla-chain",
                    }
                }
            },
            {
                type = "nested-result",
                force = "enemy",
                action =
                {
                    type = "direct",
                    action_delivery =
                    {
                        type = "beam",
                        beam = "mn-aquatic-tesla-beam-start",
                        source_offset = {0, -1.31439 },
                        max_length = 30,
                        duration = 30,
                        add_to_shooter = false,
                        destroy_with_source_or_target = false
                    }
                }
            }
        }
    }
}

data:extend({mn_aquatic_tesla})
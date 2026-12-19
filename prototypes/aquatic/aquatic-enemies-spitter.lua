function return_spitter_run(scale)
  return
  {
    layers=
    {
      util.sprite_load("__marine-nauvis__/graphics/entity/aquatic-spitter/spitter-run",
        {
          slice = 6,
          frame_count = 16,
          direction_count = 16,
          scale = scale * 0.5,
          multiply_shift = scale,
          allow_forced_downscale = true,
          surface = "nauvis",
          usage = "enemy"
        }
      ),
      util.sprite_load("__base__/graphics/entity/spitter/spitter-run-shadow",
        {
          slice = 6,
          frame_count = 16,
          direction_count = 16,
          scale = scale * 0.5,
          draw_as_shadow = true,
          multiply_shift = scale,
          allow_forced_downscale = true,
          surface = "nauvis",
          usage = "enemy"
        }
      )
    }
  }
end


function return_spitter_attack(scale)
  return
  {
    layers=
    {
      util.sprite_load("__marine-nauvis__/graphics/entity/aquatic-spitter/spitter-attack",
        {
          slice = 6,
          frame_count = 14,
          direction_count = 16,
          scale = scale * 0.5,
          run_mode = "forward-then-backward",
          animation_speed = 0.4,
          multiply_shift = scale,
          allow_forced_downscale = true,
          surface = "nauvis",
          usage = "enemy"
        }
      ),
      util.sprite_load("__base__/graphics/entity/spitter/spitter-attack-shadow",
        {
          slice = 6,
          frame_count = 14,
          direction_count = 16,
          scale = scale * 0.5,
          run_mode = "forward-then-backward",
          animation_speed = 0.4,
          draw_as_shadow = true,
          multiply_shift = scale,
          allow_forced_downscale = true,
          surface = "nauvis",
          usage = "enemy"
        }
      )
    }
  }
end

-- Could I do this spaghetti better? Abso-fuckin-lutely. Will I? No :)
local mn_aquatic_small_spitter = table.deepcopy(data.raw["unit"]["mn-aquatic-small-spitter"])
mn_aquatic_small_spitter.run_animation = return_spitter_run(0.5)
mn_aquatic_small_spitter.attack_parameters.animation = return_spitter_attack(0.5)

local mn_aquatic_medium_spitter = table.deepcopy(data.raw["unit"]["mn-aquatic-medium-spitter"])
mn_aquatic_medium_spitter.run_animation = return_spitter_run(0.7)
mn_aquatic_medium_spitter.attack_parameters.animation = return_spitter_attack(0.7)

local mn_aquatic_big_spitter = table.deepcopy(data.raw["unit"]["mn-aquatic-big-spitter"])
mn_aquatic_big_spitter.run_animation = return_spitter_run(1.0)
mn_aquatic_big_spitter.attack_parameters.animation = return_spitter_attack(1.0)

local mn_aquatic_behemoth_spitter = table.deepcopy(data.raw["unit"]["mn-aquatic-behemoth-spitter"])
mn_aquatic_behemoth_spitter.run_animation = return_spitter_run(1.2)
mn_aquatic_behemoth_spitter.attack_parameters.animation = return_spitter_attack(1.2)

data:extend({
  mn_aquatic_small_spitter,
  mn_aquatic_medium_spitter,
  mn_aquatic_big_spitter,
  mn_aquatic_behemoth_spitter
})
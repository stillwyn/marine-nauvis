local clone = require("clone")
local aquatic_enemies_util = require("aquatic-enemies-util")
local sounds = require("__base__.prototypes.entity.sounds")

local clone_enemy = clone.clone_enemy

clone_enemy("unit", "small-wriggler-pentapod")
clone_enemy("unit", "medium-wriggler-pentapod")
clone_enemy("unit", "big-wriggler-pentapod")

clone_enemy("unit", "small-wriggler-pentapod-premature")
clone_enemy("unit", "medium-wriggler-pentapod-premature")
clone_enemy("unit", "big-wriggler-pentapod-premature")

clone_enemy("spider-leg", "small-strafer-pentapod-leg")
clone_enemy("spider-leg", "medium-strafer-pentapod-leg")
clone_enemy("spider-leg", "big-strafer-pentapod-leg")
clone_enemy("spider-unit", "small-strafer-pentapod")
clone_enemy("spider-unit", "medium-strafer-pentapod")
clone_enemy("spider-unit", "big-strafer-pentapod")

-- Special strafer: Rocket | AA
local mn_aquatic_strafer_pentapod_rocket = clone.create_special_strafer({
  name = "mn-aquatic-strafer-pentapod-rocket",
  icon = "rocket-strafer.png",

  base_unit = "mn-aquatic-medium-strafer-pentapod",
  base_leg = "medium-strafer-pentapod-leg",
  base_corpse = "mn-aquatic-medium-strafer-corpse",

  new_leg = "mn-aquatic-strafer-pentapod-rocket-leg",
  new_corpse = "mn-aquatic-strafer-rocket-corpse",

  projectile = "mn-aquatic-strafer-rocket",
  projectile_max_range = 300, 
  projectile_deviation = 0.03,
  projectile_speed = 0.5,
  cooldown = 600, -- 10 seconds
  range = 50, -- We want the rocket to fire *close* to the player, but be able to *chase* the player (e.g aircraft)

  tint = {111, 156, 87, 255}
})

-- Special strafer: Explosive Rocket | AA
local mn_aquatic_strafer_pentapod_rocket_explosive = clone.create_special_strafer({
  name = "mn-aquatic-strafer-pentapod-rocket-explosive",
  icon = "rocket-strafer.png",

  base_unit = "mn-aquatic-big-strafer-pentapod",
  base_leg = "big-strafer-pentapod-leg",
  base_corpse = "mn-aquatic-big-strafer-corpse",

  new_leg = "mn-aquatic-strafer-pentapod-rocket-explosive-leg",
  new_corpse = "mn-aquatic-strafer-rocket-explosive-corpse",

  projectile = "mn-aquatic-strafer-rocket-explosive",
  projectile_max_range = 500, 
  projectile_deviation = 0.01,
  projectile_speed = 0.6,
  cooldown = 600, -- 10 seconds
  range = 50, -- We want the rocket to fire *close* to the player, but be able to *chase* the player (e.g aircraft).

  tint = {111, 156, 87, 255}
})

mn_aquatic_strafer_pentapod_rocket.ai_settings.join_attacks = false

-- Special strafer: Mortar | Artillery
local mn_aquatic_strafer_pentapod_mortar = clone.create_special_strafer({
  name = "mn-aquatic-strafer-pentapod-mortar",
  icon = "artillery-strafer.png",

  base_unit = "mn-aquatic-small-strafer-pentapod",
  base_leg = "small-strafer-pentapod-leg",
  base_corpse = "mn-aquatic-small-strafer-corpse",

  new_leg = "mn-aquatic-strafer-pentapod-mortar-leg",
  new_corpse = "mn-aquatic-strafer-mortar-corpse",

  projectile = "mn-aquatic-strafer-grenade",
  projectile_deviation = 0.1,
  projectile_speed = 0.2,
  cooldown = 300, -- 5 seconds
  range = 50,

  tint = {192, 77, 50, 255}
})

-- Special strafer: Cluster Mortar | Artillery
local mn_aquatic_strafer_pentapod_cluster = clone.create_special_strafer({
  name = "mn-aquatic-strafer-pentapod-cluster",
  icon = "artillery-strafer.png",

  base_unit = "mn-aquatic-medium-strafer-pentapod",
  base_leg = "medium-strafer-pentapod-leg",
  base_corpse = "mn-aquatic-medium-strafer-corpse",

  new_leg = "mn-aquatic-strafer-pentapod-cluster-leg",
  new_corpse = "mn-aquatic-strafer-cluster-corpse",

  projectile = "mn-aquatic-strafer-mortar",
  projectile_deviation = 0.2,
  projectile_speed = 0.1,
  cooldown = 360, -- 6 seconds
  range = 70,

  tint = {192, 77, 50, 255}
})

-- Special strafer: Artillery | Artillery
local mn_aquatic_strafer_pentapod_artillery = clone.create_special_strafer({
  name = "mn-aquatic-strafer-pentapod-artillery",
  icon = "artillery-strafer.png",

  base_unit = "mn-aquatic-big-strafer-pentapod",
  base_leg = "big-strafer-pentapod-leg",
  base_corpse = "mn-aquatic-big-strafer-corpse",

  new_leg = "mn-aquatic-strafer-pentapod-artillery-leg",
  new_corpse = "mn-aquatic-strafer-artillery-corpse",

  projectile = "mn-aquatic-strafer-explosive-cannon",
  projectile_deviation = 0.5,
  projectile_sound = "__base__/sound/fight/artillery-shoots-1.ogg",
  cooldown = 600, -- 10 seconds
  range = 150,

  tint = {192, 77, 50, 255}
})

-- Special strafer: Machinegun | Bullet, uses a shotgun based projectile
local mn_aquatic_strafer_pentapod_shotgun = clone.create_special_strafer({
  name = "mn-aquatic-strafer-pentapod-shotgun",
  icon = "cannon-strafer.png",

  base_unit = "mn-aquatic-small-strafer-pentapod",
  base_leg = "small-strafer-pentapod-leg",
  base_corpse = "mn-aquatic-small-strafer-corpse",

  new_leg = "mn-aquatic-strafer-pentapod-shotgun-leg",
  new_corpse = "mn-aquatic-strafer-shotgun-corpse",

  projectile = "mn-aquatic-strafer-machinegun",
  projectile_deviation = 0.1,
  projectile_speed = 1,
  projectile_sound = sounds.gun_turret_gunshot,
  cooldown = 10, -- 0.1 seconds
  range = 15,

  tint = {182, 106, 53, 255}
})

-- Special strafer: Cannon | Bullet
local mn_aquatic_strafer_pentapod_cannon = clone.create_special_strafer({
  name = "mn-aquatic-strafer-pentapod-cannon",
  icon = "cannon-strafer.png",

  base_unit = "mn-aquatic-medium-strafer-pentapod",
  base_leg = "medium-strafer-pentapod-leg",
  base_corpse = "mn-aquatic-medium-strafer-corpse",

  new_leg = "mn-aquatic-strafer-pentapod-cannon-leg",
  new_corpse = "mn-aquatic-strafer-cannon-corpse",

  projectile = "mn-aquatic-strafer-cannon",
  projectile_deviation = 0.05,
  projectile_speed = 0.5,
  projectile_sound = "__base__/sound/fight/tank-cannon.ogg",
  cooldown = 60, -- 1 second
  range = 35,

  tint = {182, 106, 53, 255}
})

-- Special strafer: Railgun | Bullet
local mn_aquatic_strafer_pentapod_railgun = clone.create_special_strafer({
  name = "mn-aquatic-strafer-pentapod-railgun",
  icon = "cannon-strafer.png",

  base_unit = "mn-aquatic-big-strafer-pentapod",
  base_leg = "big-strafer-pentapod-leg",
  base_corpse = "mn-aquatic-big-strafer-corpse",

  new_leg = "mn-aquatic-strafer-pentapod-railgun-leg",
  new_corpse = "mn-aquatic-strafer-railgun-corpse",

  projectile = "mn-aquatic-strafer-railgun",
  projectile_deviation = 0.05,
  projectile_speed = 0.5,
  projectile_sound = "__base__/sound/fight/tank-cannon.ogg",
  cooldown = 900, -- 15 seconds
  range = 100,

  tint = {182, 106, 53, 255}
})

data:extend({
  mn_aquatic_strafer_pentapod_rocket, -- Medium | AA
  mn_aquatic_strafer_pentapod_rocket_explosive, -- Big | AA
  mn_aquatic_strafer_pentapod_mortar, -- Small | Artillery
  mn_aquatic_strafer_pentapod_cluster, -- Medium | Artillery
  mn_aquatic_strafer_pentapod_artillery, -- Big | Artillery
  mn_aquatic_strafer_pentapod_shotgun, -- Small | Bullet
  mn_aquatic_strafer_pentapod_cannon, -- Medium | Bullet
  mn_aquatic_strafer_pentapod_railgun -- Big | Bullet
})

clone_enemy("unit", "small-spitter")
clone_enemy("unit", "medium-spitter")
clone_enemy("unit", "big-spitter")
clone_enemy("unit", "behemoth-spitter")

require("aquatic-enemies-spitter")

-- clone_enemy("spider-leg", "small-stomper-pentapod-leg")
-- clone_enemy("spider-leg", "medium-stomper-pentapod-leg")
-- clone_enemy("spider-leg", "big-stomper-pentapod-leg")
-- clone_enemy("spider-unit", "small-stomper-pentapod")
-- clone_enemy("spider-unit", "medium-stomper-pentapod")
-- clone_enemy("spider-unit", "big-stomper-pentapod")
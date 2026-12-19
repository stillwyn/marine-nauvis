local function handle_aquatic_enemy()
    local aquatic_force = game.forces["aquatic-enemy"]

    if not aquatic_force then
        aquatic_force = game.create_force("aquatic-enemy")
    end

    aquatic_force.ai_controllable = true

    local enemy = game.forces["enemy"]
    local aquatic_enemy = aquatic_force

    -- Handle friendly forces
    aquatic_force.set_friend(aquatic_force, true)
    aquatic_force.set_cease_fire(aquatic_force, true)

    -- Handle enemy friendships
    enemy.set_friend(aquatic_enemy, false)
    aquatic_enemy.set_friend(enemy, false)

    -- Handle enemy cease fires
    enemy.set_cease_fire(aquatic_enemy, false)
    aquatic_enemy.set_cease_fire(enemy, false)

    log("[MN] [FORCE] Aquatic friendly with itself: " .. tostring(aquatic_enemy.get_friend(aquatic_enemy)))
    log("[MN] [FORCE] Aquatic ceasefire with itself: " .. tostring(aquatic_enemy.get_cease_fire(aquatic_enemy)))
end

return {
    handle_aquatic_enemy = handle_aquatic_enemy
}
data:extend({

    -- Aqua-nest frequency
    {
        type = "noise-expression",
        name = "mn_aquatic_enemy_base_frequency",

        expression =
            "(0.00005 + 0.000001 * enemy_base_intensity) *" ..
            "var('control:mn-aquatic-spawner:frequency') * 0.6 *" ..
            "sqrt(var('control:water:frequency')) / 2"
    },

    -- (frequency * pi * radius^2) never exceeds mn_aquatic_max_coverage
    {
        type = "noise-expression",
        name = "mn_aquatic_enemy_base_radius",

        expression =
            "min(mn_aquatic_radius_raw," ..
            "    (mn_aquatic_max_coverage / (pi * mn_aquatic_enemy_base_frequency)) ^ 0.5)",

        local_expressions = {

            mn_aquatic_radius_raw =
                "(10 * enemy_base_intensity) *" ..
                "var('control:mn-aquatic-spawner:size') * 0.95 *" ..
                "(var('control:water:frequency') ^ 0.25) / 2",

            -- Roughly the share of ocean that nests may cover
            mn_aquatic_max_coverage = "0.03"
        }
    }
})

local mn_aquatic_probability = table.deepcopy(
    data.raw["noise-expression"]["enemy_base_probability"]
)

mn_aquatic_probability.name = "mn_aquatic_enemy_base_probability"

mn_aquatic_probability.expression =
    mn_aquatic_probability.expression
        :gsub("enemy_base_frequency", "mn_aquatic_enemy_base_frequency")
        :gsub("enemy_base_radius", "mn_aquatic_enemy_base_radius")

for name, expression in pairs(mn_aquatic_probability.local_expressions) do
    mn_aquatic_probability.local_expressions[name] =
        expression
            :gsub("enemy_base_frequency", "mn_aquatic_enemy_base_frequency")
            :gsub("enemy_base_radius", "mn_aquatic_enemy_base_radius")
end

data:extend({
    mn_aquatic_probability
})
data:extend({
    -- (our) Platform destruction upon building destruction
    {
        type = "bool-setting",
        name = "mn-aquatic-tile-destruction",
        setting_type = "runtime-global",
        default_value = true,
        order = "a"
    },

    -- Satellite nest count
    {
        type = "int-setting",
        name = "mn-aquatic-satellite-count-min",
        setting_type = "runtime-global",
        default_value = 3,
        minimum_value = 1,
        maximum_value = 15,
        order = "a-a"
    },
    {
        type = "int-setting",
        name = "mn-aquatic-satellite-count-max",
        setting_type = "runtime-global",
        default_value = 10,
        minimum_value = 1,
        maximum_value = 30,
        order = "a-b"
    },

    -- Nest spacing
    {
        type = "int-setting",
        name = "mn-aquatic-min-nest-separation",
        setting_type = "runtime-global",
        default_value = 10,
        minimum_value = 1,
        maximum_value = 50,
        order = "b-a"
    },
    {
        type = "int-setting",
        name = "mn-aquatic-min-distance",
        setting_type = "runtime-global",
        default_value = 20,
        minimum_value = 1,
        maximum_value = 100,
        order = "b-b"
    },
    {
        type = "int-setting",
        name = "mn-aquatic-max-distance",
        setting_type = "runtime-global",
        default_value = 40,
        minimum_value = 1,
        maximum_value = 200,
        order = "b-c"
    },

    -- Nest probabilities
    {
        type = "double-setting",
        name = "mn-aquatic-armed-nest-min-evolution",
        setting_type = "runtime-global",
        default_value = 0.1,
        minimum_value = 0,
        maximum_value = 1,
        order = "c-a"
    },
    {
        type = "double-setting",
        name = "mn-aquatic-armed-nest-max-evolution",
        setting_type = "runtime-global",
        default_value = 0.7,
        minimum_value = 0,
        maximum_value = 1,
        order = "c-b"
    },
    {
        type = "double-setting",
        name = "mn-aquatic-reaver-nest-chance",
        setting_type = "runtime-global",
        default_value = 0.3,
        minimum_value = 0,
        maximum_value = 1,
        order = "c-c"
    }
})
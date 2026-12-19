------------------------------------------------------
-- HARBOUR GENERATOR
-- Lua builds the repeated per-harbour expressions
-- ("@" in a template becomes e.g. "mn_aa_h2_").
------------------------------------------------------

-- Not going to lie, this preset was a claude extraordinare. I did not have a single fucking clue how to make this myself,
-- so I had to make an exception in my beliefs against AI. No human was using their creative brain to make this lmao.

local HARBOUR_THRESHOLDS = { 0.25, 1.25, 1.75 }
local HARBOUR_ROTATIONS  = { { 1, 0 }, { -0.5, 0.866 }, { -0.5, -0.866 } }

-- A pseudo-random number in 0..1, fixed per map seed.
local function rnd(i, k)
    return string.format(
        "clamp(0.5 + 1.2 * basis_noise{ x = %.2f, y = %.2f, seed0 = map_seed, seed1 = %d, input_scale = 1 }, 0, 1)",
        0.31 + i * 2.17 + k * 0.53,
        0.73 + i * 1.31 + k * 0.89,
        100 + i * 10 + k
    )
end

-- The start island's own coastline noise (same seeds and octaves as
-- mn_aa_start_edge_noise), evaluated at any point. Used to find where
-- the real coast is along a harbour's axis. If you change the octaves
-- in the first prototype, change them here too.
local function edge_noise_at(px, py)
    local octaves = {
        { 40, 220, 35 }, { 41, 85, 14 }, { 42, 36, 9 }, { 43, 14, 5 }, { 44, 6, 2.5 },
    }
    local parts = {}
    for _, o in ipairs(octaves) do
        parts[#parts + 1] = string.format(
            "basis_noise{ x = %s, y = %s, seed0 = map_seed, seed1 = %d, input_scale = 1 / %d, output_scale = %s }",
            px, py, o[1], o[2], o[3]
        )
    end
    return "mn_aa_rugged * (" .. table.concat(parts, " + ") .. ")"
end

local harbour_templates = {
    -- orientation (u = along the harbour axis, v = sideways)
    jit   = "0.9 * mn_aa_variety * (@r_jit - 0.5)",
    axr   = "@rx - @jit * @ry",
    ayr   = "@ry + @jit * @rx",
    alen  = "(@axr * @axr + @ayr * @ayr + 0.0001) ^ 0.5",
    ax    = "@axr / @alen",
    ay    = "@ayr / @alen",
    u     = "x * @ax + y * @ay",
    v     = "y * @ax - x * @ay",

    -- Where the real coast is along this axis. The noise moves the
    -- shoreline by tens of tiles, so refine the nominal radius twice.
    n0    = edge_noise_at("(@ax * mn_aa_coast_c0)", "(@ay * mn_aa_coast_c0)"),
    c1    = "mn_aa_coast_c0 - @n0",
    n1    = edge_noise_at("(@ax * @c1)", "(@ay * @c1)"),
    coast = "mn_aa_coast_c0 - @n1",

    -- Land available between the start-area limit and the coast
    strip = "22 + 12 * mn_aa_variety * @r_depth",   -- land left between basin and sea
    avail = "max(@coast - @strip - mn_aa_inner_min, 40)",
    frac  = "clamp(0.5 * mn_aa_hsize * (1 + 2 * mn_aa_size_var * (@r_size - 0.5)), 0.3, 1)",

    -- Sizes: the basin always fits inside the available land
    len    = "max(@avail * 0.5 * @frac, 20)",
    aspect = "clamp(1 + 0.7 * mn_aa_variety * (@r_wid - 0.5), 0.55, 1.6)",
    wid    = "max(@len * @aspect, 18)",
    mouth  = "clamp(mn_aa_R * (0.07 + 0.06 * @r_mouth) * (0.6 + 0.4 * @frac), 9, 0.5 * min(@len, @wid))",
    -- Basin-only enlargement. The mouth and channel still use len/wid above.
    blen   = "min(@len * mn_aa_basin_scale, @avail * 0.5 + 12)",
    bwid   = "@wid * mn_aa_basin_scale",
    cb     = "@coast - @strip - @blen",     -- basin centre along the axis
    mend   = "@coast + mn_aa_R * 0.8",     -- channel runs well out to sea

    -- basin (approximate signed distance, negative inside)
    be    = "((@u - @cb) / @blen) * ((@u - @cb) / @blen) + (@v / @bwid) * (@v / @bwid)",
    basin = "(@be ^ 0.5 - 1) * min(@blen, @bwid)",

    -- channel, drifting sideways as it leaves the basin
    vch   = "@v - @wig * clamp((@u - @cb) / (mn_aa_R * 0.5), 0, 1)",
    cdu   = "@u - clamp(@u, @cb, @mend)",
    chan  = "(@cdu * @cdu + @vch * @vch) ^ 0.5 - @mouth",

    -- Rough shores. The channel keeps the fine octaves (so it is jagged
    -- like the coast) but only 35% of the coarse ones, so it can't close.
    water = [[
        min(
            @basin + mn_aa_water_coarse + mn_aa_water_fine,
            @chan + 0.35 * mn_aa_water_coarse + mn_aa_water_fine
        ) + (1 - @on) * 100000
    ]],
}

local function harbour_locals(i)
    local p = "mn_aa_h" .. i .. "_"
    local rot = HARBOUR_ROTATIONS[i]
    local t = {}

    local randoms = { "r_jit", "r_size", "r_len", "r_wid", "r_mouth", "r_depth", "r_side", "r_shift" }
    for k, name in ipairs(randoms) do
        t[p .. name] = rnd(i, k)
    end

    -- this harbour's axis = base axis rotated by a fixed angle
    t[p .. "rx"] = string.format("mn_aa_base_x * (%.3f) - mn_aa_base_y * (%.3f)", rot[1], rot[2])
    t[p .. "ry"] = string.format("mn_aa_base_x * (%.3f) + mn_aa_base_y * (%.3f)", rot[2], rot[1])

    -- on/off from the harbour-count slider
    t[p .. "on"] = string.format("clamp((mn_aa_hcount - (%.2f)) * 20, 0, 1)", HARBOUR_THRESHOLDS[i])

    -- sideways drift of the channel
    t[p .. "wig"] = string.format(
        "mn_aa_variety * (14 * basis_noise{ x = x, y = y, seed0 = map_seed, seed1 = %d, input_scale = 1 / 80 }"
        .. " + 6 * basis_noise{ x = x, y = y, seed0 = map_seed, seed1 = %d, input_scale = 1 / 33 })",
        300 + i * 2, 301 + i * 2
    )

    for name, expr in pairs(harbour_templates) do
        t[p .. name] = (expr:gsub("@", p))
    end
    return t
end

local start_locals = {

    mn_aa_R = "starting_area_radius",

    -- same ruggedness slider as the first prototype
    mn_aa_rugged = [[
        clamp(var("control:mn-aquatic-island-start:size"), 0, 1.4)
    ]],

    --------------------------------------------------
    -- SETTINGS
    --------------------------------------------------

    mn_aa_hsize = [[
        2 ^ (1.25 - clamp(var("control:mn-aquatic-island-harbor:frequency"), 0, 3))
    ]],

    mn_aa_hcount = [[
        clamp(var("control:mn-aquatic-island-harbor:size"), 0, 2)
    ]],

    -- how much harbour SHAPES differ from seed to seed (0 = all alike)
    mn_aa_variety = "2",

    -- how much harbour SIZES differ (0.6 = roughly 0.7x to 1.3x)
    mn_aa_basin_scale = "1.25",
    mn_aa_size_var = "0.6",

    -- The basin's inner edge never goes closer to the start than this.
    -- Lower = bigger harbours, but they may clip starting ore.
    mn_aa_inner_min = "mn_aa_R * 0.77",

    -- Land radius as a multiple of R: 2.0 at 0, 1.15 at 1 (current), 1.0 at 2.
    -- It can't go below 1.0, so the starting area never ends up underwater.
    mn_aa_land_factor = [[
        1.15
        + 0.85 * clamp(1 - var("control:mn-aquatic-island-start:frequency"), 0, 1)
        - 0.15 * clamp(var("control:mn-aquatic-island-start:frequency") - 1, 0, 1)
    ]],

    mn_aa_land_edge = "mn_aa_R * mn_aa_land_factor",

    -- nominal coast radius (land ends where g reaches ~33)
    mn_aa_coast_c0 = "mn_aa_land_edge + 33",

    -- Original island, now with adjustable size
    mn_aa_g_main = [[
        var("mn-aquatic-archipelago-starting-distance") - mn_aa_land_edge
    ]],

    --------------------------------------------------
    -- BASE AXIS (random direction per seed; the start is assumed
    -- to be at (0, 0)). To force it, replace with fixed numbers.
    --------------------------------------------------

    mn_aa_base_raw_x = [[
        basis_noise{ x = 0.37, y = 0.61, seed0 = map_seed, seed1 = 50, input_scale = 1 }
    ]],

    mn_aa_base_raw_y = [[
        basis_noise{ x = 0.61, y = 0.37, seed0 = map_seed, seed1 = 51, input_scale = 1 }
    ]],

    mn_aa_base_len = [[
        (mn_aa_base_raw_x * mn_aa_base_raw_x
         + mn_aa_base_raw_y * mn_aa_base_raw_y
         + 0.0001) ^ 0.5
    ]],

    mn_aa_base_x = "mn_aa_base_raw_x / mn_aa_base_len",
    mn_aa_base_y = "mn_aa_base_raw_y / mn_aa_base_len",

    --------------------------------------------------
    -- SHORE NOISE FOR THE HARBOUR (same style as the island coast)
    --------------------------------------------------

    mn_aa_water_coarse = [[
        basis_noise{
            x = x, y = y,
            seed0 = map_seed, seed1 = 57,
            input_scale = 1 / 60,
            output_scale = 5
        }
    + basis_noise{
            x = x, y = y,
            seed0 = map_seed, seed1 = 58,
            input_scale = 1 / 26,
            output_scale = 4
        }
    ]],

    mn_aa_water_fine = [[
        basis_noise{
            x = x, y = y,
            seed0 = map_seed, seed1 = 59,
            input_scale = 1 / 13,
            output_scale = 4
        }
    + basis_noise{
            x = x, y = y,
            seed0 = map_seed, seed1 = 60,
            input_scale = 1 / 6,
            output_scale = 2.5
        }
    + basis_noise{
            x = x, y = y,
            seed0 = map_seed, seed1 = 61,
            input_scale = 1 / 3.5,
            output_scale = 1.2
        }
    ]],

    --------------------------------------------------
    -- COMBINE ALL HARBOURS
    --------------------------------------------------

    mn_aa_water_all = "min(mn_aa_h1_water, min(mn_aa_h2_water, mn_aa_h3_water))",

    -- Pure carve: no land is ever added. Where the water shape is
    -- negative, g goes above the shore value (33).
    mn_aa_g_carved = "max(mn_aa_g_main, 33 - mn_aa_water_all)",
}

for i = 1, 3 do
    for name, expr in pairs(harbour_locals(i)) do
        start_locals[name] = expr
    end
end

data:extend({

    ------------------------------------------------------
    -- STARTING ISLAND DISTANCE
    -- Irregular coastline, with a protected centre.
    ------------------------------------------------------

    {
        type = "noise-expression",
        name = "mn-aquatic-archipelago-starting-distance",

        expression = [[
            mn_aa_start_distance_raw
            + mn_aa_start_edge_noise * mn_aa_start_edge_fade * mn_aa_rugged
        ]],

        local_expressions = {

            -- coastline ruggedness slider
            mn_aa_rugged = [[
                clamp(var("control:mn-aquatic-island-start:size"), 0, 1.4)
            ]],

            mn_aa_start_distance_raw = [[
                distance_from_nearest_point{
                    x = x,
                    y = y,
                    points = starting_positions
                }
            ]],

            mn_aa_start_edge_noise = [[
                basis_noise{
                    x = x, y = y,
                    seed0 = map_seed, seed1 = 40,
                    input_scale = 1 / 220,
                    output_scale = 35
                }
            + basis_noise{
                    x = x, y = y,
                    seed0 = map_seed, seed1 = 41,
                    input_scale = 1 / 85,
                    output_scale = 14
                }
            + basis_noise{
                    x = x, y = y,
                    seed0 = map_seed, seed1 = 42,
                    input_scale = 1 / 36,
                    output_scale = 9
                }
            + basis_noise{
                    x = x, y = y,
                    seed0 = map_seed, seed1 = 43,
                    input_scale = 1 / 14,
                    output_scale = 5
                }
            + basis_noise{
                    x = x, y = y,
                    seed0 = map_seed, seed1 = 44,
                    input_scale = 1 / 6,
                    output_scale = 2.5
                }
            ]],

            mn_aa_start_edge_fade = [[
                clamp(
                    (mn_aa_start_distance_raw - starting_area_radius * 0.45)
                    / (starting_area_radius * 0.75),
                    0,
                    1
                )
            ]]
        }
    },

    ------------------------------------------------------
    -- START ISLAND SHAPE: NATURAL HARBOURS
    -- Output "g" has the same meaning as before:
    --   g = (distance from start) - land radius
    -- Land where g < ~33, water above. Used by elevation,
    -- the moat around the start island, and cliffiness.
    ------------------------------------------------------

    {
        type = "noise-expression",
        name = "mn-aquatic-archipelago-start-g",

        expression = "mn_aa_g_carved",

        local_expressions = start_locals
    },

    ------------------------------------------------------
    -- MAIN ARCHIPELAGO ELEVATION
    ------------------------------------------------------

    {
        type = "noise-expression",
        name = "mn-aquatic-archipelago-elevation",
        intended_property = "elevation",

        expression = "max(mn_aa_island_elevation, mn_aa_starting_floor)",

        local_expressions = {

            --------------------------------------------------
            -- START ISLAND
            --------------------------------------------------

            mn_aa_start_g = [[
                var("mn-aquatic-archipelago-start-g")
            ]],

            mn_aa_starting_floor = [[
                1.2 - 2.2 * clamp(mn_aa_start_g / 60, 0, 1)
            ]],

            --------------------------------------------------
            -- SLIDERS (both arrive interpolated: 0 .. 1 .. 2)
            -- :size      -> coverage (how many islands)
            -- :frequency -> island size (inverted: higher = smaller)
            --------------------------------------------------

            -- BASE MULTIPLIERS: the two numbers to tune by hand.
            mn_aa_size_base  = "0.7",   -- island size at slider = 1
            mn_aa_count_base = "1",     -- the spot numbers below are now literal

            mn_aa_large_radius  = "250 * mn_aa_size_mult",   -- unchanged
            mn_aa_medium_radius = "115 * mn_aa_size_mult",   -- was 100
            mn_aa_small_radius  = "50 * mn_aa_size_mult",    -- was 35

            -- Islands per 2048x2048 area at slider = 1 (rough counts)
            mn_aa_large_spots  = "2",
            mn_aa_medium_spots = "10",
            mn_aa_small_spots  = "20",

            -- 0 = no islands, 1 = default, 2 = double (times the base).
            mn_aa_coverage = [[
                clamp(var("control:mn-aquatic-island-density:size"), 0, 2)
                * mn_aa_count_base
            ]],

            -- Size slider: 2x at 0, 1x at 1, 0.5x at 2, times the base.
            mn_aa_size_mult = [[
                mn_aa_size_base
                * 2 ^ (1 - clamp(var("control:mn-aquatic-island-density:frequency"), 0, 2))
            ]],

            -- Cone volume = the quantity of one island
            mn_aa_large_quantity  = "pi * mn_aa_large_radius ^ 2 * 2.4 / 3",
            mn_aa_medium_quantity = "pi * mn_aa_medium_radius ^ 2 * 2.4 / 3",
            mn_aa_small_quantity  = "pi * mn_aa_small_radius ^ 2 * 2.4 / 3",

            --------------------------------------------------
            -- COORDINATE WARPING
            -- To test without warping, set warped_x/y to plain x/y.
            --------------------------------------------------

            mn_aa_warp_x = [[
                multioctave_noise{
                    x = x,
                    y = y,
                    persistence = 0.5,
                    seed0 = map_seed,
                    seed1 = 11,
                    octaves = 2,
                    input_scale = 1 / 650,
                    output_scale = 55
                }
            ]],

            mn_aa_warp_y = [[
                multioctave_noise{
                    x = x,
                    y = y,
                    persistence = 0.5,
                    seed0 = map_seed,
                    seed1 = 12,
                    octaves = 2,
                    input_scale = 1 / 650,
                    output_scale = 55
                }
            ]],

            mn_aa_fine_warp_x = [[
                basis_noise{
                    x = x,
                    y = y,
                    seed0 = map_seed,
                    seed1 = 13,
                    input_scale = 1 / 190,
                    output_scale = 15
                }
            ]],

            mn_aa_fine_warp_y = [[
                basis_noise{
                    x = x,
                    y = y,
                    seed0 = map_seed,
                    seed1 = 14,
                    input_scale = 1 / 190,
                    output_scale = 15
                }
            ]],

            mn_aa_warped_x = "x + mn_aa_warp_x + mn_aa_fine_warp_x",
            mn_aa_warped_y = "y + mn_aa_warp_y + mn_aa_fine_warp_y",

            --------------------------------------------------
            -- COASTLINE SHAPE DISTORTION
            -- Split in two: coarse octaves shape the island and
            -- scale naturally with its size. Detail octaves get
            -- boosted on small islands (see the boosts below), so
            -- their shorelines stay jagged.
            --------------------------------------------------

            mn_aa_wobble_coarse = [[
                0.50 * basis_noise{
                    x = mn_aa_warped_x, y = mn_aa_warped_y,
                    seed0 = map_seed, seed1 = 30,
                    input_scale = 1 / 160
                }
            + 0.40 * basis_noise{
                    x = mn_aa_warped_x, y = mn_aa_warped_y,
                    seed0 = map_seed, seed1 = 31,
                    input_scale = 1 / 64
                }
            ]],

            mn_aa_wobble_detail = [[
                0.30 * basis_noise{
                    x = mn_aa_warped_x, y = mn_aa_warped_y,
                    seed0 = map_seed, seed1 = 32,
                    input_scale = 1 / 28
                }
            + 0.25 * basis_noise{
                    x = mn_aa_warped_x, y = mn_aa_warped_y,
                    seed0 = map_seed, seed1 = 33,
                    input_scale = 1 / 12
                }
            + 0.12 * basis_noise{
                    x = mn_aa_warped_x, y = mn_aa_warped_y,
                    seed0 = map_seed, seed1 = 35,
                    input_scale = 1 / 6
                }
            ]],

            -- Detail boost = ref / radius, between 1 and the cap.
            -- At ref = 100, an island gets the same shoreline detail
            -- in tiles as a 100-tile island, however small it is.
            mn_aa_detail_ref = "100",
            mn_aa_detail_cap = "3",

            mn_aa_large_detail  = "clamp(mn_aa_detail_ref / mn_aa_large_radius,  1, mn_aa_detail_cap)",
            mn_aa_medium_detail = "clamp(mn_aa_detail_ref / mn_aa_medium_radius, 1, mn_aa_detail_cap)",
            mn_aa_small_detail  = "clamp(mn_aa_detail_ref / mn_aa_small_radius,  1, mn_aa_detail_cap)",

            --------------------------------------------------
            -- LARGE ISLANDS
            --------------------------------------------------

            mn_aa_large_islands = [[
                spot_noise{
                    x = mn_aa_warped_x,
                    y = mn_aa_warped_y,

                    density_expression =
                        mn_aa_large_spots * mn_aa_coverage
                        * mn_aa_large_quantity / (2048 * 2048),

                    spot_quantity_expression = mn_aa_large_quantity,
                    spot_radius_expression = mn_aa_large_radius,
                    spot_favorability_expression = 1,

                    seed0 = map_seed,
                    seed1 = 20,

                    region_size = 2048,
                    candidate_point_count = 300,
                    suggested_minimum_candidate_point_spacing = 1000,

                    hard_region_target_quantity = 0,
                    basement_value = -1000,
                    maximum_spot_basement_radius = 512
                }
            ]],

            mn_aa_large_shape = [[
                mn_aa_large_islands
                + (mn_aa_wobble_coarse + mn_aa_wobble_detail * mn_aa_large_detail)
                * clamp(mn_aa_large_islands / 0.5, 0, 1)
            ]],

            --------------------------------------------------
            -- MEDIUM ISLANDS
            --------------------------------------------------

            mn_aa_medium_islands = [[
                spot_noise{
                    x = mn_aa_warped_x,
                    y = mn_aa_warped_y,

                    density_expression =
                        mn_aa_medium_spots * mn_aa_coverage
                        * mn_aa_medium_quantity / (2048 * 2048),

                    spot_quantity_expression = mn_aa_medium_quantity,
                    spot_radius_expression = mn_aa_medium_radius,
                    spot_favorability_expression = 1,

                    seed0 = map_seed,
                    seed1 = 21,

                    region_size = 2048,
                    candidate_point_count = 300,
                    suggested_minimum_candidate_point_spacing = 500,

                    hard_region_target_quantity = 0,
                    basement_value = -1000,
                    maximum_spot_basement_radius = 256
                }
            ]],

            mn_aa_medium_shape = [[
                mn_aa_medium_islands
                + (mn_aa_wobble_coarse + mn_aa_wobble_detail * mn_aa_medium_detail)
                * clamp(mn_aa_medium_islands / 0.5, 0, 1)
            ]],

            --------------------------------------------------
            -- SMALL ISLANDS
            --------------------------------------------------

            mn_aa_small_islands = [[
                spot_noise{
                    x = mn_aa_warped_x,
                    y = mn_aa_warped_y,

                    density_expression =
                        mn_aa_small_spots * mn_aa_coverage
                        * mn_aa_small_quantity / (2048 * 2048),

                    spot_quantity_expression = mn_aa_small_quantity,
                    spot_radius_expression = mn_aa_small_radius,
                    spot_favorability_expression = 1,

                    seed0 = map_seed,
                    seed1 = 22,

                    region_size = 2048,
                    candidate_point_count = 300,
                    suggested_minimum_candidate_point_spacing = 250,

                    hard_region_target_quantity = 0,
                    basement_value = -1000,
                    maximum_spot_basement_radius = 128
                }
            ]],

            mn_aa_small_shape = [[
                mn_aa_small_islands
                + (mn_aa_wobble_coarse + mn_aa_wobble_detail * mn_aa_small_detail)
                * clamp(mn_aa_small_islands / 0.5, 0, 1)
            ]],

            --------------------------------------------------
            -- STEPPING STONES NEAR THE CENTRE
            -- Extra small/medium islands that shrink and vanish with
            -- distance from the start island: full size until
            -- g = 700, gone by g = 2200.
            --------------------------------------------------

            mn_aa_inner_radius   = "75 * mn_aa_size_mult",
            mn_aa_inner_quantity = "pi * mn_aa_inner_radius ^ 2 * 2.4 / 3",
            mn_aa_inner_spots    = "1.2",   -- per 1024x1024 region at slider = 1

            mn_aa_inner_near = "700",
            mn_aa_inner_far  = "2200",

            mn_aa_inner_t = [[
                clamp(
                    (mn_aa_start_g - mn_aa_inner_near)
                    / (mn_aa_inner_far - mn_aa_inner_near),
                    0, 1
                )
            ]],

            mn_aa_inner_islands = [[
                spot_noise{
                    x = mn_aa_warped_x,
                    y = mn_aa_warped_y,

                    density_expression =
                        mn_aa_inner_spots * mn_aa_coverage
                        * mn_aa_inner_quantity / (1024 * 1024),

                    spot_quantity_expression = mn_aa_inner_quantity,
                    spot_radius_expression = mn_aa_inner_radius,
                    spot_favorability_expression = 1,

                    seed0 = map_seed,
                    seed1 = 23,

                    region_size = 1024,
                    candidate_point_count = 300,
                    suggested_minimum_candidate_point_spacing = 200,

                    hard_region_target_quantity = 0,
                    basement_value = -1000,
                    maximum_spot_basement_radius = 160
                }
            ]],

            mn_aa_inner_detail = "clamp(mn_aa_detail_ref / mn_aa_inner_radius, 1, mn_aa_detail_cap)",

            -- The cone is lowered with distance, so islands shrink and
            -- then disappear instead of being cut off abruptly.
            mn_aa_inner_raw = "mn_aa_inner_islands - 2.4 * mn_aa_inner_t",

            -- The wobble fades with the taper, so you don't get specks
            -- and ribbons where the islands vanish.
            mn_aa_inner_shape = [[
                mn_aa_inner_raw
                + (mn_aa_wobble_coarse + mn_aa_wobble_detail * mn_aa_inner_detail)
                * (1 - mn_aa_inner_t)
                * clamp(mn_aa_inner_raw / 0.5, 0, 1)
            ]],

            --------------------------------------------------
            -- FINAL ELEVATION
            --------------------------------------------------

            mn_aa_coastline_noise = [[
                multioctave_noise{
                    x = mn_aa_warped_x,
                    y = mn_aa_warped_y,
                    persistence = 0.65,
                    seed0 = map_seed,
                    seed1 = 34,
                    octaves = 3,
                    input_scale = 1 / 45,
                    output_scale = 0.22
                }
            ]],

            mn_aa_island_base = [[
                max(
                    max(mn_aa_large_shape, mn_aa_medium_shape),
                    max(mn_aa_small_shape, mn_aa_inner_shape)
                )
            ]],

            -- The last term pushes archipelago land underwater near
            -- the start island (and its headland), leaving a moat so
            -- nothing fuses to it.
            mn_aa_island_elevation = [[
                mn_aa_island_base
                - 0.65
                + mn_aa_coastline_noise * clamp(mn_aa_island_base / 0.5, 0, 1)
                - 10 * (1 - clamp((mn_aa_start_g - 65) / 50, 0, 1))
            ]]
        }
    },

    ------------------------------------------------------
    -- CLIFF PROTECTION NEAR STARTING AREA
    ------------------------------------------------------

    {
        type = "noise-expression",
        name = "mn-aquatic-archipelago-cliffiness",
        intended_property = "cliffiness",

        expression = [[
            cliffiness_basic *
            clamp(
                (var("mn-aquatic-archipelago-start-g") - 60) / 110,
                0,
                1
            )
        ]]
    }

})

data.raw["map-gen-presets"].default["mn-aquatic-archipelago"] = {
    order = "z",

    basic_settings = {
        property_expression_names = {
            elevation = "mn-aquatic-archipelago-elevation",
            moisture = "moisture_basic",
            aux = "aux_basic",
            cliffiness = "mn-aquatic-archipelago-cliffiness",
            cliff_elevation = "cliff_elevation_from_elevation",
            trees_forest_path_cutout = 1
        },

        cliff_settings = {
            cliff_smoothing = 1,
            -- cliff_elevation_interval = 0,
            -- cliff_elevation_0 = 0
        },

        autoplace_controls = {
            ["mn-aquatic-island-density"] = {
                frequency = 1,
                size = 1
            },

            ["mn-aquatic-island-harbor"] = {
                frequency = 0.3,
                size = 1
            },

            ["mn-aquatic-spawner"] = {
                frequency = 1.5,
                size = 1.5
            },

            ["iron-ore"] = {
                frequency = 3,
                size = 3,
                richness = 1
            },

            ["copper-ore"] = {
                frequency = 3,
                size = 2,
                richness = 1
            },

            ["coal"] = {
                frequency = 3,
                size = 2,
                richness = 1
            },

            ["stone"] = {
                frequency = 2,
                size = 2,
                richness = 1
            },

            ["uranium-ore"] = {
                frequency = 1.5,
                size = 1,
                richness = 1.5
            },

            ["crude-oil"] = {
                frequency = 1,
                size = 2,
                richness = 3
            },

            ["enemy-base"] = {
                frequency = 5, -- to account for (at default) more water
                size = 1.5,
            }
        }
    }
}

-- Test Map String
-- >>>eNp1VM2LFEcUr3Iz7uzshxMzhmyQzQiehF52N9GAyE4bCEFC/BcqNTXVM0W6q8b6GB1zcA85+nXwklziNQa85T4QCAl4ECU3D4Zc4sFgIOhFWKu6u3q6Z9aCqn71fu+9eu/33swhAME6aABwsokvGRYLRKTpUSRYDMBex+/3clBEkRoIOYcvEhwTpmlZ9y6hcqxQQvUAc4oYqaDHM5QzLUWfciQZGaCEcSpxrCpP54aGxBRLpIjEwzL+DhHY5gJCr2gQMRxSGdg0y+qltLAgTRzk3mHYoJwm46CLlcvOGk9SaDWKjZA2GzSiXJefW41M3BcSIxKzKCojRzzCVIx5r1LEcj+m3QN8mpk+TQLlSRTgSgYObTR9UDSlBacH6C9jTWVZX2dS8Fk+VmOmB8wkqOvqLJuvJVjiK4qpgNhyKn1eT3hgRwFrRoKszKBHuWJ6/PO9U7ue2KMlKzXEl3k1nRWOzYipeTZW/HgFM+NVk4J8U6GgNjcH7yuNpWa8j7CkGCWCKW0krTpljE1JaCkTR8bOHsKE9VCfjlU115qWlFZeXtGG95W2Iyuq0ZeNxNwSmhE9yfWTzurIxARzYwsWVTaPFshIOIGppPL2XCMBXP7zwYW97zaA2/vXQHt/320rPbVluQ3gXmYNrTJfjQVsrizZ7UaMkSMp8YjGdGRbJPjGzB1FUiTTayOF7YwodaLUWCzJgA1pjPsimFo0ieD2Fx2fta+d7TKsloKtzdNbbh0rQ5GklwzlZFzf2tw+Y9enBew7l7pbeCf1/nAOng+xVOTcfkuihUHdh1nzQsbNB2m/UWR7qDQaYj1AxGhhNNx2TLbP2/3ZtB0Qftu6/8VfV+90YEb1ZpgLL3LNpOs1F7xwMXwrdLLkDuGN57/cffXbw134+qf/Hn3V/boDtz9v/fti5/6uBWuu1wvuOFxIme9Tn0w9nNVY4Yfv3XrWyQI0pm7tEN69bm+TLxcArC9aqblmj1TXPl6Y7fqgrRBG6XrZgR+n628vPJ7LwBZ2zj214Y7f3VGbvgxCW08m3Aph+JFH16cm1n8HlHPouVtWyx/+2V9L788kUhD7SXhAHTOawrheElKmesXxz0KZ74eL/hb+GKa9AM7qf5h3BmR/Olmo7NsMYct+POpaXp0cJ7ggt588uPkGa8Lo6g==<<<
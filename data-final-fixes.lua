-- I don't know if this will have unintended consequences,
-- but the idea is to "fix" mods that add new ocean resources yet allows landfill based prototypes to overwrite them
for _, resource in pairs(data.raw["resource"]) do
    resource.protected_from_tile_building = true
end
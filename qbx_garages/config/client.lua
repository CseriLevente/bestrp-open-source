-- Changed by BestRP, last on 2026-12-21; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_garages/tree/969c29d7396adc126183aeaf880688aae9888cf7 - what was changed: README.md of this folder.
-- BestRP override of Qbox-project/qbx_garages@969c29d7 config/client.lua (upstream GPL-3.0; this file stays GPL-3.0).
-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
-- Changes vs upstream: drawGarageMarker and drawDropOffMarker draw flat cylinders standing on the ground (green = garage
-- menu point, bright red = park spot) instead of upside-down cones drawn 2.3 / 2.9 m below the point, which were mostly
-- underground (round B, NR-1, D53). enableClient, engineOn and debugPoly are verbatim.
-- v0.7.7: the garage icon of bestrp_icons 2.6 m above the garage circle (bestrp_core's DrawKindIcon, route G).
local groundCache = {}

-- Ground height under a point, cached per point; a failed probe is not cached so it retries until collision is loaded.
local function floorZ(coords)
    local key = ('%d:%d'):format(math.floor(coords.x * 10), math.floor(coords.y * 10))
    local z = groundCache[key]
    if z then return z end
    local ok, ground = GetGroundZFor_3dCoord(coords.x, coords.y, coords.z + 1.0, false)
    if not ok or type(ground) ~= 'number' then return coords.z - 1.0 end
    groundCache[key] = ground
    return ground
end

-- Flat cylinder on the ground (or on the water surface for boat garages).
local function drawGroundCircle(coords, size, r, g, b, a)
    local hasWater, waterZ = GetWaterHeightNoWaves(coords.x, coords.y, coords.z)
    if not hasWater then hasWater, waterZ = GetWaterHeight(coords.x, coords.y, coords.z) end
    local z = hasWater and (waterZ + 0.05) or (floorZ(coords) + 0.02)
    DrawMarker(1, coords.x, coords.y, z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, size, size, 0.5, r, g, b, a, false, false, 2, false, nil, nil, false)
    return z
end

return {
    enableClient = true, -- disable to create your own client interface
    engineOn = true, -- If true, the engine will be on upon taking the vehicle out.
    debugPoly = false,

    --- called every frame when player is near the garage and there is a separate drop off marker
    ---@param coords vector3
    ---@param radius? number
    drawDropOffMarker = function(coords, radius)
        drawGroundCircle(coords, (radius or 1.5) * 2, 255, 30, 45, 130)
    end,

    --- called every frame when player is near the garage to draw the garage marker
    ---@param coords vector3
    ---@param radius? number
    drawGarageMarker = function(coords, radius)
        local z = drawGroundCircle(coords, (radius or 1.0) * 2, 40, 220, 60, 130)
        pcall(function() exports.bestrp_core:DrawKindIcon('garage', coords, z) end)
    end,
}

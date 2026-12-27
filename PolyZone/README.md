# PolyZone

Fields on the map. With code Copyright 2000 softSurfer, 2012 Dan Sunday, and after vMenu by Tom Grobbe, https://github.com/TomGrobbe/vMenu.

- Made by: Michael Afrin, https://github.com/mkafrin/PolyZone (Copyright (c) 2019-2021 Michael Afrin)
- Original: https://github.com/mkafrin/PolyZone/tree/0f9003080706d61ff29b9b3db5332d407632d4df
- Licence: MIT License (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `client.lua`

Changed on 2026-12-25, line 100. Original: not printed here. The function `_calculatePolygonArea` stood there as Rosetta Code has it, https://rosettacode.org/wiki/Shoelace_formula_for_polygonal_area (GFDL 1.3). It is not on our server any more.

Ours:

```
--[[bestrp:pz3]] -- half of what the sides add up to, each one with the zero point
local function _calculatePolygonArea(points)
  local twice, last = 0.0, points[#points]
  for _, point in ipairs(points) do
    twice = twice + last.x * point.y - last.y * point.x
    last = point
  end
  return abs(twice) / 2
end
```

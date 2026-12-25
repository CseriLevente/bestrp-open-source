-- Changed by BestRP, last on 2026-11-01; GPL-3.0, like the original. Original: https://github.com/overextended/ox_inventory/tree/v2.47.9 - what was changed: README.md of this folder.
-- BestRP override of overextended/ox_inventory@v2.47.9 data/crafting.lua (upstream GPL-3.0; this file stays GPL-3.0).
-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
-- Changes vs upstream: the upstream debug_crafting example bench (it needs a non-Qbox item and prints a start-up warning) is removed. bestrp:work-bench = this file merges the bench files of bestrp_work (NR-50..53, L2) instead: one pcall per file, a missing resource or a broken file gives a yellow line and {} for that file, never a start-up error. A future bench (the mechanic's) is one more entry in FILES. It runs on the server AND the client (the client reads the files through bestrp_work's files{}). A bench with hidden = true loses its points and blip on the CLIENT copy only (ox_inventory draws a marker for every client point; the server keeps the points for its distance check); bestrp_work/client/points.lua draws the E prompt for it.
local FILES = { 'shared/bench_guns.lua', 'shared/bench_labs.lua' }
local out = {}
local onClient = type(IsDuplicityVersion) == 'function' and not IsDuplicityVersion()   -- never a start-up error: unknown = server

local function yellow(text)
    print(('^3[bestrp_work] crafting.lua: %s^0'):format(text))
end

for _, file in ipairs(FILES) do
    local ok, res = pcall(function()
        if GetResourceState('bestrp_work') == 'missing' then error('bestrp_work is not in this deploy', 0) end
        local src = LoadResourceFile('bestrp_work', file)
        if not src then error('cannot read bestrp_work/' .. file, 0) end
        local fn, err = load(src, '@bestrp_work/' .. file)
        if not fn then error(err, 0) end
        local tbl = fn()
        if type(tbl) ~= 'table' then error('bestrp_work/' .. file .. ' returned ' .. type(tbl), 0) end
        return tbl
    end)
    if ok then
        for id, bench in pairs(res) do
            if out[id] ~= nil then yellow('bench ' .. tostring(id) .. ' is defined twice, the later one wins') end
            if onClient and type(bench) == 'table' and bench.hidden == true then
                bench.points = nil
                bench.blip = nil
            end
            out[id] = bench
        end
    else
        yellow(tostring(res))
    end
end

return out

-- Changed by BestRP, last on 2026-12-25; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_core/tree/v1.24.0 - what was changed: README.md of this folder.
local qbShared = {}
qbShared.ForceJobDefaultDutyAtLogin = true -- true: Force duty state to jobdefaultDuty | false: set duty state from database last saved
qbShared.Locations = require 'shared.locations'
qbShared.Vehicles = require 'shared.vehicles' --[[bestrp:gb1]] if (IsDuplicityVersion() and tonumber(GetConvar('sv_enforceGameBuild', '')) or not IsDuplicityVersion() and GetGameBuildNumber() or 0) < 3889 then for m in ('banshee3 cargobob5 chavosv6 cheetah3 coquette6 driftchavosv6 driftcheburek driftdominator10 driftfuto2 driftgauntlet4 drifthardy driftjester3 driftl352 duster2 everon3 firebolt flatbed2 freightcar3 hardy jester5 l352 maverick2 minimus polcaracara polcoquette4 polfaction2 policeb2 polterminus rapidgt4 sentinel5 stockade4 suzume tampa4 titan2 uranus woodlander youga5'):gmatch('%S+') do qbShared.Vehicles[m] = nil end else for r in ('astrale,Pfister,Astrale,81900,sportsclassics|cartuccia,Grotti,Cartuccia GT,87900,sports|estride,Ocelot,E-Stride,47500,suvs|fmj2,Vapid,FMJ MK V,89900,super|gt750,Grotti,GT750,82400,sportsclassics|horus,Pegassi,Horus,90400,super|itali2,Grotti,Itali Classic,81200,sportsclassics|keitora,Shitzu,Keitora,21900,vans|laufer,Benefactor,L\195\164ufer,65900,vans|lrcgt,Benefactor,LRC GT,88600,super|luiva,Progen,Luiva,91500,super|merula,Albany,Merula,79800,sedans|sentinel6,\195\156bermacht,Sentinel XS4,78900,sedans|velenogt,Grotti,Veleno GT,92000,super|warden,Gallivanter,Warden,78400,suvs|xtreme,Pfister,X-treme,84500,super|driftcoquette,Invetero,Coquette (Drift),83674,sports|driftdominator8,Vapid,Dominator GTT (Drift),76296,muscle|driftdominator9,Vapid,Dominator GT (Drift),82702,muscle|driftelegy,Annis,Elegy Retro Custom (Drift),78735,sports|driftkeitora,Shitzu,Keitora (Drift),24900,vans|driftrt3000,Dinka,RT3000 (Drift),80216,sports|driftsentinel2,\195\156bermacht,Sentinel XS (Drift),75585,coupes'):gmatch('[^|]+') do local m, b, n, p, c = r:match('^([^,]+),([^,]+),([^,]+),(%d+),(%w+)') qbShared.Vehicles[m] = qbShared.Vehicles[m] or { name = n, brand = b, model = m, price = tonumber(p), category = c, type = 'automobile', hash = joaat(m) } end end for _, v in pairs(qbShared.Vehicles) do if v.model == 'maverick2' then v.type = 'heli' end local b, n = v.brand or '', v.name or '' if b ~= '' and n:sub(1, #b + 1) == b .. ' ' then v.name = n:sub(#b + 2) end end --[[bestrp:oa1]] qbShared.Vehicles.bestrpgt = { name = 'GT', brand = 'BestRP', model = 'bestrpgt', price = 0, category = 'oneofone', type = 'automobile', hash = joaat('bestrpgt'), class = 6 }
qbShared.Weapons = require 'shared.weapons'

---@type table<number, Vehicle>
qbShared.VehicleHashes = {}

for _, v in pairs(qbShared.Vehicles) do
    qbShared.VehicleHashes[v.hash] = v
end

return qbShared

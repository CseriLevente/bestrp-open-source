-- Changed by BestRP, last on 2026-10-03; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_pawnshop/tree/7ced9287b20fbb1e11c713884f5f2e811452a30e - what was changed: README.md of this folder.
-- BestRP override of Qbox-project/qbx_pawnshop@7ced9287 config/client.lua (upstream GPL-3.0; this file stays GPL-3.0).
-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
-- Changes vs upstream: useTarget = true, sendMeltingEmail = false (K-D5).
return {
    useTarget = true, -- BESTRP K-D5: the BestRP circle (bestrp_core/client/points_crime.lua) opens the menu with E; the upstream non-target zone would open it on walking in
    useTimes = false, -- Set to false if you want the pawnshop open 24/7
    timeOpen = 7,     -- Opening Time
    timeClosed = 17,  -- Closing Time
    sendMeltingEmail = false, -- BESTRP: no phone mail resource (PK-P), the event would be dead
}

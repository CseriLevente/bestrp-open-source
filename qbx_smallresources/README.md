# qbx_smallresources

Many small things. Recoil: Copyright (c) 2021 Blumlaut (MIT, `../LICENSES/MIT-BetterRecoil.txt`).

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_smallresources/tree/9ed74f2735b01259f26fbdefc106a0442eb7d73e
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-26

## What we changed

### `qbx_tackle/client.lua`

Changed on 2026-12-26, line 7. Original:

```
if cache.vehicle then return end
```

Ours:

```
if cache.vehicle or LocalPlayer.state.isInEmote then return end --[[bestrp:od62]]
```

### Taken out

These files of the original are not on our server: `qbx_vehiclepush/client.lua`, `qbx_vehiclepush/config.json`.

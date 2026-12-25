# qbx_npwd

The link between phone and framework.

- Made by: Qbox, https://github.com/Qbox-project; the settings by Project Error
- Original: https://github.com/Qbox-project/qbx_npwd/tree/c0e54a8560b26256b55e010b6ea71dcf003192c7
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-10-24

## What we changed

### `client.lua`

Changed on 2026-10-24, line 4. Original:

```
local function doPhoneCheck(isUnload, totalCount)
```

Ours:

```
local function doPhoneCheck(isUnload, totalCount) --[[bestrp:nr38b]] --[[bestrp:fd2b3a]] hasPhone = true exports.npwd:setPhoneDisabled(false) if isUnload and exports.npwd:isPhoneVisible() then exports.npwd:setPhoneVisible(false) end if true then return end
```

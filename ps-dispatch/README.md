# ps-dispatch

Calls to police and medics. It is built on linden_outlawalert by thelindat, which is under the MIT licence: `../LICENSES/MIT-linden_outlawalert.txt`.

- Made by: Project Sloth with OK1ez, Candrex, Lenzh and LeSiiN, https://github.com/Project-Sloth/ps-dispatch; from a script Copyright (c) 2021 thelindat
- Original: https://github.com/Project-Sloth/ps-dispatch/tree/8de73dddab72653ed49afbc95ad9669a736d5d22
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-30
- Finished page: `html/index.html`. Its source code is in the folder `ui/` at the address above, and a copy of it in `../sources/ps-dispatch-8de73ddd.zip`; we changed the finished file, as shown below.

## What we changed

### `client/main.lua`

Changed on 2026-12-30, line 632. Original:

```
RegisterNUICallback("hideUI"
```

Ours:

```
RegisterNUICallback("bestrp_hands", function(d, cb) if not IsNuiFocused() then SetNuiFocus(true, true) end cb(d.list and lib.callback.await("ps-dispatch:callback:getCalls", false) or 1) end) RegisterNUICallback("bestrp_take", function(d, cb) if d.his then bestrpTake = nil else bestrpTake = d.id and d or false end if d.id then RespondToDispatch:disable(false) end cb(1) end) --[[bestrp:ca1]] RegisterNUICallback("hideUI"
```

Changed on 2026-12-30, line 254. Original:

```
lib.callback.await('ps-dispatch:callback:getLatestDispatch', false)
```

Ours:

```
bestrpTake == nil and lib.callback.await('ps-dispatch:callback:getLatestDispatch', false) or bestrpTake --[[bestrp:ca2]]
```

### `html/index.html`

Changed on 2026-12-30, line 25. Original:

```
</head>
```

Ours:

```
<script>addEventListener("message",function(e){window.bestrpLook&&bestrpLook(e)})</script><script src="https://cfx-nui-bestrp_ui/web/calls.js" onerror="var l=this;setTimeout(function(){document.head.append(Object.assign(document.createElement('script'),{src:l.src,onerror:l.onerror}))},3000)"></script><link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/dispatch.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

Changed on 2026-12-25, line 9. Original:

```
https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free/css/all.min.css"
```

Ours:

```
https://cfx-nui-bestrp_ui/web/icons.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"
```

Changed on 2026-12-25, line 11. Original:

```
<link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 12. Original:

```
<link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons+Outlined">
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 13. Original:

```
<link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons+Sharp">
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 14. Original:

```
<link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons+Round">
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 16. Original:

```
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@mdi/font/css/materialdesignicons.min.css">
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 18. Original:

```
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/line-awesome/dist/line-awesome/css/line-awesome.min.css">
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 20. Original:

```
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.min.css">
```

Ours:

```
<!--bestrp:own-->
```

### `shared/config.lua`

Changed on 2026-11-14. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,5 +1,8 @@
+-- BestRP override of Project-Sloth/ps-dispatch@8de73ddd shared/config.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: Config.Debug = false (upstream true draws debug zones for everyone); NR-30 (owner 2026-10-21/22: robbery alerts only): Config.TestCommand = false and every Config.DefaultAlerts entry false (incl. PlayerDowned). Everything else verbatim.
 Config = Config or {}
 
-Config.Debug = true -- Enables debug and send alerts when leo break the law.
+Config.Debug = false -- Enables debug and send alerts when leo break the law.
 
 Config.RespondKeybind = 'E'
@@ -53,17 +56,17 @@
     -- there is nothing to switch between.
     Enabled = true,
- 
+
     -- Checks kept in the log. Oldest fall off; this is a patrol log, not an
     -- archive.
     MaxHits = 40,
- 
+
     -- Which alert codeNames feed the log. Leave empty to accept any alert that
     -- carries both a plate and a footer — the convention this UI already uses
     -- for an ANSWER (plate check, record lookup) as opposed to a job.
-    
+
     Jobs = { 'leo' }, -- job type
 
     CodeNames = { 'platecheck' },
- 
+
     -- Per-entry "Request backup" button. Sends ps-dispatch's ordinary
     -- OfficerBackup alert, so it reaches the board like any other backup call.
@@ -119,5 +122,5 @@
 -- (vehicle strip, weapon banner, priority, merge ×N, note, ...) so styling
 -- changes can be reviewed without staging crimes. Set false in production.
-Config.TestCommand = 'dispatchtest'
+Config.TestCommand = false
 
 -- Calls older than this many minutes are swept from the call list (the menu
@@ -187,10 +190,10 @@
 Config.DefaultAlertsDelay = 5 -- Delay between each default alert, prevent spamming
 Config.DefaultAlerts = {
-    Speeding = true,
-    Shooting = true,
-    Autotheft = true,
-    Melee = true,
-    PlayerDowned = true,
-    Explosion = true
+    Speeding = false,
+    Shooting = false,
+    Autotheft = false,
+    Melee = false,
+    PlayerDowned = false,
+    Explosion = false
 }
 
@@ -204,5 +207,7 @@
 
 -- Locations for the Hunting Zones and No Dispatch Zones( Label: Name of Blip // Radius: Radius of the Alert and Blip)
-Config.EnableHuntingBlip = true
+-- NR-94 (owner 2026-11-14): no hunting on BestRP, so the map blip and its 650 m circle are off. The zone itself (the
+-- sphere that sets inHuntingZone) is untouched.
+Config.EnableHuntingBlip = false
 
 Config.Locations = {
@@ -820,2 +825,3 @@
     ['160'] = "MP100"
 }
+
```

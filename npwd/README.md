# npwd

The base of the phone. The phone's screen is ours. The maker's own screen with its frames, icons and backgrounds is not on our server.

- Made by: Project Error (itschip, erik-sn, TasoOneAsia, kidz, RockySouthpaw, SamShanks, c-wide and mojito), https://github.com/project-error/npwd (Copyright (C) 2021 Project Error); a small function by d0p3t (Remco Troost)
- Original: https://github.com/project-error/npwd/tree/3.16.0
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder); the full text: `../LICENSES/GPL-3.0.txt`
- Changed by BestRP, last on 2026-12-31
- Finished page: `dist/game/client/client.js`. Its source code is at the address above, and a copy of it in `../sources/npwd-3.16.0.tar.gz`; we changed the finished file, as shown below.
- `dist/html/index.html` is written by us and takes the place of the maker's page. It only opens the page of `bestrp_phone`, a script of our own that is no part of npwd.

## What we changed

### `config.json`

The original of this file: https://github.com/Qbox-project/qbx_npwd/tree/c0e54a8560b26256b55e010b6ea71dcf003192c7 (`config.json`).

This kind of file has no room for a note, so it stands here: changed by BestRP, last on 2026-12-27; GPL-3.0, like the original.

Changed on 2026-12-27. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,5 +1,5 @@
 {
     "PhoneAsItem": {
-      "enabled": true,
+      "enabled": false,
       "exportResource": "qbx_npwd",
       "exportFunction": "HasPhone"
@@ -84,9 +84,9 @@
     },
     "match": {
-      "generateProfileNameFromUsers": true,
+      "generateProfileNameFromUsers": false,
       "allowEditableProfileName": true
     },
     "marketplace": {
-      "persistListings": false
+      "persistListings": true
     },
     "browser": {
@@ -96,11 +96,11 @@
       "level": "error",
       "enabled": true,
-      "sentryEnabled": true
+      "sentryEnabled": false
     },
-    "defaultContacts": [],
-    "disabledApps": ["BROWSER"],
-    "apps": ["npwd_qbx_mail", "npwd_qbx_garages"],
+    "defaultContacts": [{ "display": "Mechanic service", "number": "5550000199" }, { "display": "Mechanic billing", "number": "5550000198" }, { "display": "Police", "number": "911" }, { "display": "Taxi service", "number": "5550000197" }, { "display": "Medics", "number": "912" }, { "display": "City Hall", "number": "5550000195" }],
+    "disabledApps": ["BROWSER", "CAMERA"],
+    "apps": [],
     "voiceMessage": {
-      "enabled": true,
+      "enabled": false,
       "authorizationHeader": "Authorization",
       "url": "https://api.fivemanage.com/api/audio",
@@ -108,2 +108,3 @@
     }
   }
+
```

### `dist/game/client/client.js`

Changed on 2026-11-01, line 4. Original:

```
l("npwd:setWaypoint",({coords:e})=>{SetNewWaypoint(e[0],e[1])})
```

Ours:

```
l("npwd:setWaypoint",(d,cb)=>{/*bestrp:d4d*/let e=d&&d.coords,bx=NaN,by=NaN;try{let c=typeof e=="string"?JSON.parse(e):e;if(c&&typeof c=="object"){bx=parseFloat(Array.isArray(c)?c[0]:c.x);by=parseFloat(Array.isArray(c)?c[1]:c.y)}}catch(er){}console.log("[bestrp] npwd:setWaypoint",JSON.stringify(e));if(!isFinite(bx)||!isFinite(by)){console.log("[bestrp] npwd:setWaypoint bad coords");if(cb)cb({});return}SetNewWaypoint(bx,by);BeginTextCommandThefeedPost("STRING");AddTextComponentSubstringPlayerName("GPS waypoint set");EndTextCommandThefeedPostTicker(!1,!0);if(cb)cb({})})
```

Changed on 2026-11-01, line 2. Original:

```
global.phoneProp=CreateObject(GetHashKey(t),r,p,T+.2,!0,!0,!0);
```

Ours:

```
global.phoneProp=CreateObject(GetHashKey(t),r,p,T+.2,!1,!1,!1);global.phoneProp!=0&&emit("bestrp:phone",!0)/*bestrp:d4l*/;
```

Changed on 2026-11-01, line 2. Original:

```
function G(){global.phoneProp!=0&&(DeleteEntity(global.phoneProp),
```

Ours:

```
function G(){global.phoneProp!=0&&(emit("bestrp:phone",!1)/*bestrp:d4l2*/,DeleteEntity(global.phoneProp),
```

Changed on 2026-12-22, line 4. Original:

```
this.ringtone=new D(I),this.ringtone.play()
```

Ours:

```
I!=="none"&&(this.ringtone=new D(I),this.ringtone.play())/*bestrp:quiet*/
```

### `dist/html/index.html`

Changed on 2026-12-22. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,27 +1,7 @@
-<!DOCTYPE html>
-<html lang="en">
-  <head>
-    <meta charset="UTF-8" />
-    <link rel="icon" type="image/svg+xml" href="/vite.svg" />
-    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
-    <title>Vite + React + TS</title>
-    <script type="module" crossorigin src="./assets/index-ebf41f23.js"></script>
-    <link rel="modulepreload" crossorigin href="./assets/preload-helper-a4192956.js">
-    <link rel="modulepreload" crossorigin href="./assets/__federation_fn_import.js">
-    <link rel="modulepreload" crossorigin href="./assets/_commonjsHelpers-de833af9.js">
-    <link rel="modulepreload" crossorigin href="./assets/__federation_shared_react-e93ad879.js">
-    <link rel="modulepreload" crossorigin href="./assets/jsx-runtime-5fe4d0a7.js">
-    <link rel="modulepreload" crossorigin href="./assets/hoist-non-react-statics.cjs-e0c24d9b.js">
-    <link rel="modulepreload" crossorigin href="./assets/inheritsLoose-1db512d6.js">
-    <link rel="modulepreload" crossorigin href="./assets/emotion-element-6a883da9.browser.esm-71290749.js">
-    <link rel="modulepreload" crossorigin href="./assets/__federation_expose_Input-51304708.js">
-    <link rel="modulepreload" crossorigin href="./assets/__federation_shared_@emotion/react-9ce1628c.js">
-    <link rel="modulepreload" crossorigin href="./assets/setPrototypeOf-15ee5953.js">
-    <link rel="stylesheet" href="./assets/index-b0f1ff4a.css">
-  </head>
-  <body>
-    <div id="root"></div>
-    
-  </body>
-</html>
+<!doctype html><html lang="en"><head><meta charset="utf-8"><title>phone</title></head><body><div id="root"></div><script>
+// BestRP: npwd's page, replaced by the recipe. The screen lives in the resource bestrp_phone; if it is not there yet, try again.
+(function(){var b='https://cfx-nui-bestrp_phone/web/',l=document.createElement('link'),s=document.createElement('script');
+l.rel='stylesheet';l.href=b+'phone.css';s.type='module';s.src=b+'js/main.js';
+s.onerror=function(){setTimeout(function(){location.reload()},3000)};document.head.append(l,s)})();
+</script></body></html>
 
```

### `fxmanifest.lua`

Changed on 2026-12-25, line 23. Original:

```
"dist/html/**/*",
```

Ours:

```
--[[bestrp:np1]]
```

Changed on 2026-12-31, line 27. Original:

```
"screenshot-basic",
```

Ours:

```
--[[bestrp:mp5]]
```

### Taken out

These files of the original are not on our server: 91 files, all under `dist/`.

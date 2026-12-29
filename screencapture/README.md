# screencapture

Pictures for the police file. The drawing of the game's picture by the Cfx.re collective (MIT), a small function by d0p3t (Remco Troost), Mediabunny (MPL-2.0, https://github.com/Vanilagy/mediabunny).

- Made by: itschip, https://github.com/itschip/screencapture
- Original: https://github.com/itschip/screencapture/tree/v0.17.2
- Licence: GNU Affero General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-29
- Finished page: `game/dist/server.js`. Its source code is at the address above, and a copy of it in `../sources/screencapture-0.17.2.tar.gz`; we changed the finished file, as shown below.
- This file stays on the server. Its licence asks to show it to everybody who uses it over the network.

## What we changed

### `game/dist/server.js`

Changed on 2026-12-23, line 33255. Original:

```
function uploadCallback(response, playerSource, correlationId) {
```

Ours:

```
let host; try { const u = new URL(body.url); if (u.protocol === "https:") host = u.host; } catch {} if (!host || host !== GetConvar("bestrp_camera_host", "")) return; /*bestrp:sc1*/ function uploadCallback(response, playerSource, correlationId) {
```

Changed on 2026-12-29, line 33385. Original:

```
createServer(uploadStore);
```

Ours:

```
/*bestrp:sc2*/
```

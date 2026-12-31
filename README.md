# BestRP: the scripts of others that we changed

BestRP is a roleplay server for FiveM. It runs on scripts that other people wrote and give away free. Some of them we have changed.
Here is every changed file that your game downloads from our server, with the date of the change, the licence, and the people who wrote the
original. Every file is complete. Version: BestRP v0.14.2.

- Each folder is one script. Its `README.md` names the makers and the exact version we started from, and shows every change: what stood there, and what stands there now.
  For `qbx_radialmenu` and `PolyZone` it leaves out an old text that came from somewhere else, and says from where. Where we changed a line twice, both steps are shown, in the order in which we made them.
- Each changed file is under the licence of its script. You may use it, change it and pass it on under that licence. There is no warranty.
- The first line of each file says that we changed it, and when. We added this line here; apart from it the files are the ones of our server. Files of the kind `.json` have no room for such a line: for 6 files (`npwd/config.json`, `ox_fuel/locales/en.json`, `qbx_ambulancejob/locales/en.json`, `qbx_cityhall/locales/en.json`, `qbx_police/locales/en.json`, `qbx_prison/locales/en.json`) the note stands in the `README.md` of the script.
- Marks in our comments such as `bestrp:od45`, `NR-27` or `docs/p1/...` are the numbers and names of our own notes. You do not need them to use the files.
- What we did not change is not here. You get it from its makers, at the address and in the version of the two tables.
- Some pages and files are finished ones: a program put them together from source code, nobody wrote them by hand in this form. The `README.md` of the script names them. For each one under the GPL, the LGPL or the AGPL it also says where the source code is, and a copy of that lies in [sources](sources/). We change the finished file; each change is shown in full.
- Names that begin with `bestrp_` are scripts of our own. They are not here, and some of these files need them. Three examples: 13 pages load their look from `bestrp_ui`, the page of npwd opens `bestrp_phone`, and `ox_fuel/client/fuel.lua` asks `bestrp_compat` for the price before the pump starts. Without them these files work only in part.
- [CREDITS.md](CREDITS.md) names everybody whose work is on the server, [LICENSES](LICENSES/) has the texts of the licences (three are only linked, on the page of credits), [libraries.csv](libraries.csv) the 407 libraries inside the pages, script by script. A `*` on the page of credits means that we changed the script; when it has no folder here, we changed only files that stay on the server.

| Script | What it is | Made by | We started from | Licence | Files | Last change |
|---|---|---|---|---|---|---|
| [illenium-appearance](illenium-appearance/) | clothes, hair and faces | snakewiz and iLLeniumStudios | [iLLeniumStudios/illenium-appearance v5.7.0](https://github.com/iLLeniumStudios/illenium-appearance/tree/v5.7.0) | MIT | 8 | 2026-12-30 |
| [mm_radio](mm_radio/) | the radio | Master Mind and Qbox | [Qbox-project/mm_radio a78f350d8925](https://github.com/Qbox-project/mm_radio/tree/a78f350d8925a46eedd91550f8d42f96721067dc) | GPL-3.0 | 3 | 2026-12-25 |
| [MugShotBase64](MugShotBase64/) | the photo for a card or a file | Mohammad amin Jafarian | [BaziForYou/MugShotBase64 9fac1e8783f4](https://github.com/BaziForYou/MugShotBase64/tree/9fac1e8783f447666710a6518d4adef08f9cf300) | MIT | 4 | 2026-12-25 |
| [npwd](npwd/) | the base of the phone | Project Error | [project-error/npwd 3.16.0](https://github.com/project-error/npwd/tree/3.16.0) | GPL-3.0 | 4 | 2026-12-27 |
| [ox_doorlock](ox_doorlock/) | doors with locks | Overextended | [overextended/ox_doorlock v1.22.1](https://github.com/overextended/ox_doorlock/tree/v1.22.1) | GPL-3.0 | 2 | 2026-12-25 |
| [ox_fuel](ox_fuel/) | fuel | Overextended | [overextended/ox_fuel v1.5.4](https://github.com/overextended/ox_fuel/tree/v1.5.4) | GPL-3.0 | 6 | 2026-12-26 |
| [ox_inventory](ox_inventory/) | the bag, shops and lockers | Overextended | [overextended/ox_inventory v2.47.9](https://github.com/overextended/ox_inventory/tree/v2.47.9) | GPL-3.0 | 9 | 2026-12-30 |
| [ox_lib](ox_lib/) | menus, notices and helpers that most scripts use | Overextended | [overextended/ox v3.39.0](https://github.com/overextended/ox/tree/v3.39.0) | LGPL-3.0 | 4 | 2026-12-27 |
| [ox_target](ox_target/) | the eye | Overextended | [overextended/ox_target v1.18.1](https://github.com/overextended/ox_target/tree/v1.18.1) | MIT | 2 | 2026-12-25 |
| [oxmysql](oxmysql/) | the way to the database | Overextended | [overextended/oxmysql v2.14.1](https://github.com/overextended/oxmysql/tree/v2.14.1) | LGPL-3.0 | 1 | 2026-12-25 |
| [pma-voice](pma-voice/) | voice | Dillon Skaggs | [AvarianKnight/pma-voice 6c9d96ed7a02](https://github.com/AvarianKnight/pma-voice/tree/6c9d96ed7a02e30912f1a0ce92629bf9afbbca8c) | MIT | 4 | 2026-12-26 |
| [PolyZone](PolyZone/) | fields on the map | Michael Afrin | [mkafrin/PolyZone 0f9003080706](https://github.com/mkafrin/PolyZone/tree/0f9003080706d61ff29b9b3db5332d407632d4df) | MIT | 1 | 2026-12-25 |
| [ps-dispatch](ps-dispatch/) | calls to police and medics | Project Sloth | [Project-Sloth/ps-dispatch 8de73dddab72](https://github.com/Project-Sloth/ps-dispatch/tree/8de73dddab72653ed49afbc95ad9669a736d5d22) | GPL-3.0 | 3 | 2026-12-30 |
| [qbx_adminmenu](qbx_adminmenu/) | the menu of the staff | QBCore and Qbox | [Qbox-project/qbx_adminmenu 48ebe7bbd154](https://github.com/Qbox-project/qbx_adminmenu/tree/48ebe7bbd154f8423211b4591dae0137ed3ea919) | GPL-3.0 | 4 | 2026-12-26 |
| [qbx_ambulancejob](qbx_ambulancejob/) | the medics | QBCore and Qbox | [Qbox-project/qbx_ambulancejob 0c2ca3c29130](https://github.com/Qbox-project/qbx_ambulancejob/tree/0c2ca3c291300f2d171049742dcf515df6b01415) | GPL-3.0 | 8 | 2026-12-29 |
| [qbx_cityhall](qbx_cityhall/) | the city hall | QBCore and Qbox | [Qbox-project/qbx_cityhall 9c1cd7aefdc6](https://github.com/Qbox-project/qbx_cityhall/tree/9c1cd7aefdc65c844b3b97199398f0e73bdbc644) | GPL-3.0 | 3 | 2026-12-30 |
| [qbx_core](qbx_core/) | the framework | ESX, QBCore and Qbox | [Qbox-project/qbx_core v1.24.0](https://github.com/Qbox-project/qbx_core/tree/v1.24.0) | GPL-3.0 | 7 | 2026-12-30 |
| [qbx_customs](qbx_customs/) | tuning | Jorn, PrinceAlbert, Qbox and QBCore | [Qbox-project/qbx_customs 31d6c96e5a1e](https://github.com/Qbox-project/qbx_customs/tree/31d6c96e5a1ea5a885fbd110267f7d5e164fb32f) | GPL-3.0 | 2 | 2026-10-26 |
| [qbx_garages](qbx_garages/) | garages | QBCore and Qbox | [Qbox-project/qbx_garages 969c29d7396a](https://github.com/Qbox-project/qbx_garages/tree/969c29d7396adc126183aeaf880688aae9888cf7) | GPL-3.0 | 2 | 2026-12-26 |
| [qbx_idcard](qbx_idcard/) | the identity card | uyuyorum and Qbox | [Qbox-project/qbx_idcard d7594012d398](https://github.com/Qbox-project/qbx_idcard/tree/d7594012d398bad6b0726e59cf45ea67fda3f67c) | GPL-3.0 | 6 | 2026-12-25 |
| [qbx_mechanicjob](qbx_mechanicjob/) | the mechanics | QBCore and Qbox | [Qbox-project/qbx_mechanicjob df4f23fcd071](https://github.com/Qbox-project/qbx_mechanicjob/tree/df4f23fcd0716a4e5e35c7ee6b39f48e93f232f9) | GPL-3.0 | 2 | 2026-12-26 |
| [qbx_medical](qbx_medical/) | health, injuries and bleeding | QBCore and Qbox | [Qbox-project/qbx_medical d042aa77f467](https://github.com/Qbox-project/qbx_medical/tree/d042aa77f467033b3defc1200c5d232b92b04e2a) | GPL-3.0 | 3 | 2026-12-26 |
| [qbx_npwd](qbx_npwd/) | the link between phone and framework | Qbox and Project Error | [Qbox-project/qbx_npwd c0e54a8560b2](https://github.com/Qbox-project/qbx_npwd/tree/c0e54a8560b26256b55e010b6ea71dcf003192c7) | GPL-3.0 | 1 | 2026-10-24 |
| [qbx_pawnshop](qbx_pawnshop/) | the pawn shop | QBCore and Qbox | [Qbox-project/qbx_pawnshop 7ced9287b20f](https://github.com/Qbox-project/qbx_pawnshop/tree/7ced9287b20fbb1e11c713884f5f2e811452a30e) | GPL-3.0 | 3 | 2026-12-30 |
| [qbx_police](qbx_police/) | the police | QBCore and Qbox | [Qbox-project/qbx_police 7fa438fc1754](https://github.com/Qbox-project/qbx_police/tree/7fa438fc175443692e87739a9140f0c6b770f98f) | GPL-3.0 | 9 | 2026-12-26 |
| [qbx_prison](qbx_prison/) | the prison | QBCore and Qbox | [Qbox-project/qbx_prison 977634bbaf17](https://github.com/Qbox-project/qbx_prison/tree/977634bbaf1757dba3e6d95f0b7dd3be693e11ae) | GPL-3.0 | 4 | 2026-12-25 |
| [qbx_radialmenu](qbx_radialmenu/) | the wheel menu | QBCore and Qbox | [Qbox-project/qbx_radialmenu 828b3d5529c3](https://github.com/Qbox-project/qbx_radialmenu/tree/828b3d5529c3923522ab102123265c56340c8c7a) | GPL-3.0 | 3 | 2026-12-27 |
| [qbx_scoreboard](qbx_scoreboard/) | the list of players | QBCore and Qbox | [Qbox-project/qbx_scoreboard 7fe041f64039](https://github.com/Qbox-project/qbx_scoreboard/tree/7fe041f64039ce5dd8baa3afea8d5424836ecc89) | GPL-3.0 | 3 | 2026-12-30 |
| [qbx_seatbelt](qbx_seatbelt/) | seat belts | Qbox | [Qbox-project/qbx_seatbelt 05d4d47a23c9](https://github.com/Qbox-project/qbx_seatbelt/tree/05d4d47a23c92f594efba0d43b2b87777fbf7d73) | GPL-3.0 | 2 | 2026-12-25 |
| [qbx_smallresources](qbx_smallresources/) | many small things | QBCore and Qbox | [Qbox-project/qbx_smallresources 9ed74f2735b0](https://github.com/Qbox-project/qbx_smallresources/tree/9ed74f2735b01259f26fbdefc106a0442eb7d73e) | GPL-3.0 | 1 | 2026-12-26 |
| [qbx_storerobbery](qbx_storerobbery/) | store robberies | QBCore and Qbox | [Qbox-project/qbx_storerobbery 9ba1cc7f7664](https://github.com/Qbox-project/qbx_storerobbery/tree/9ba1cc7f76644a98d0819a8c2bb22aa6f3310822) | GPL-3.0 | 4 | 2026-12-30 |
| [qbx_taxijob](qbx_taxijob/) | the taxi | QBCore and Qbox | [Qbox-project/qbx_taxijob f386f56bd3e0](https://github.com/Qbox-project/qbx_taxijob/tree/f386f56bd3e07e1dd0123dd2fd3e476726513919) | GPL-3.0 | 4 | 2026-12-25 |
| [qbx_truckerjob](qbx_truckerjob/) | the truck driver | QBCore and Qbox | [Qbox-project/qbx_truckerjob 305ab83c507e](https://github.com/Qbox-project/qbx_truckerjob/tree/305ab83c507e8c5fc91f7ecc6d95f6082418b422) | GPL-3.0 | 1 | 2026-12-26 |
| [qbx_vehiclekeys](qbx_vehiclekeys/) | car keys | QBCore and Qbox | [Qbox-project/qbx_vehiclekeys 29bc1ee6b550](https://github.com/Qbox-project/qbx_vehiclekeys/tree/29bc1ee6b5500392b05c737934dec38756d75f3e) | GPL-3.0 | 2 | 2026-12-25 |
| [qbx_vehicleshop](qbx_vehicleshop/) | the car dealer | QBCore and Qbox | [Qbox-project/qbx_vehicleshop 3d9ed8a5befb](https://github.com/Qbox-project/qbx_vehicleshop/tree/3d9ed8a5befbea788f12a06ca078ddfe20a07455) | GPL-3.0 | 2 | 2026-12-30 |
| [qbx_weed](qbx_weed/) | plants | QBCore and Qbox | [Qbox-project/qbx_weed 04fe6bac0fdb](https://github.com/Qbox-project/qbx_weed/tree/04fe6bac0fdbfce9224f3f848ee30cde933f60ae) | GPL-3.0 | 1 | 2026-11-03 |
| [screencapture](screencapture/) | pictures for the police file | itschip | [itschip/screencapture v0.17.2](https://github.com/itschip/screencapture/tree/v0.17.2) | AGPL-3.0 | 1 | 2026-12-29 |
| [scully_emotemenu](scully_emotemenu/) | emotes | Scully and Dullpear | [Scullyy/scully_emotemenu ed70967ad387](https://github.com/Scullyy/scully_emotemenu/tree/ed70967ad387efb7c30c6be009e5c54677ef2d0b) | GPL-3.0 | 4 | 2026-12-26 |

## The other scripts

Your game gets these as their makers made them. Where we changed something, it is in files that only our server reads.

| Script | We use | Licence | We changed |
|---|---|---|---|
| bob74_ipl | [Bob74/bob74_ipl c229e65d6cd7](https://github.com/Bob74/bob74_ipl/tree/c229e65d6cd7bbe3942c619c12d8197f89247762) | MIT | nothing |
| qbx_management | [Qbox-project/qbx_management 8e6913003d73](https://github.com/Qbox-project/qbx_management/tree/8e6913003d73a1e425bafae1295d8d3782636482) | GPL-3.0 | only files that stay on the server |
| qbx_vehicles | [Qbox-project/qbx_vehicles 26996493fcbe](https://github.com/Qbox-project/qbx_vehicles/tree/26996493fcbea796950376282c81f6300897fa91) | GPL-3.0 | nothing |
| Renewed-Weathersync | [Renewed-Scripts/Renewed-Weathersync v1.1.8](https://github.com/Renewed-Scripts/Renewed-Weathersync/tree/v1.1.8) | GPL-3.0 | nothing |
| cfx-server-data | [citizenfx/cfx-server-data 32d98e7524b9](https://github.com/citizenfx/cfx-server-data/tree/32d98e7524b952faf8b220d719615b0346b0a6cc) | names none; it is the base that FiveM gives to every server | only files that stay on the server |


Something is missing or wrong? Write to bestrustservers@gmail.com.

BESTRP IS NOT APPROVED, SPONSORED, OR ENDORSED BY ROCKSTAR GAMES.

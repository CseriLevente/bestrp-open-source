-- Changed by BestRP, last on 2026-12-25; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_radialmenu/tree/828b3d5529c3923522ab102123265c56340c8c7a - what was changed: README.md of this folder.
local config = require 'config.client'
local inTrunk = false
local isKidnapped = false
local isKidnapping = false
local cam = 0
local disabledTrunk = { [`bestrpgt`] = "bestrpgt", --[[bestrp:tr5]]
    [`penetrator`] = "penetrator",
    [`vacca`] = "vacca",
    [`monroe`] = "monroe",
    [`turismor`] = "turismor",
    [`osiris`] = "osiris",
    [`comet`] = "comet",
    [`ardent`] = "ardent",
    [`jester`] = "jester",
    [`nero`] = "nero",
    [`nero2`] = "nero2",
    [`vagner`] = "vagner",
    [`infernus`] = "infernus",
    [`zentorno`] = "zentorno",
    [`comet2`] = "comet2",
    [`comet3`] = "comet3",
    [`comet4`] = "comet4",
    [`bullet`] = "bullet",
}

-- Functions

local function DrawText3Ds(x, y, z, text) --[[bestrp:look6]] local bestrpOut = text == locale("general.get_out_trunk_button") if bestrpOut then for _, k in ipairs({ 21, 22, 23, 24, 25, 140, 141, 142, 257 }) do DisableControlAction(0, k, true) end end if qbx.bestrpText and qbx.bestrpText("Line", bestrpOut and "out" or "lid", { text = text, icon = "car" }, bestrpOut and 50 or 51) then return end
	SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(true)
    SetTextColour(255, 255, 255, 215)
    BeginTextCommandDisplayText("STRING")
    SetTextCentre(true)
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(x,y,z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    local factor = string.len(text) / 370
    DrawRect(0.0, 0.0 + 0.0125, 0.017 + factor, 0.03, 0, 0, 0, 75)
    ClearDrawOrigin()
end

local function TrunkCam(bool)
    local vehicle = GetEntityAttachedTo(cache.ped)
    local drawPos = GetOffsetFromEntityInWorldCoords(vehicle, 0, -5.5, 0)
    local vehHeading = GetEntityHeading(vehicle)
    if bool then
        RenderScriptCams(false, false, 0, true, false)
        if DoesCamExist(cam) then
            DestroyCam(cam, false)
            cam = 0
        end

        cam = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
        SetCamActive(cam, true)
        SetCamCoord(cam, drawPos.x, drawPos.y, drawPos.z + 2)
        SetCamRot(cam, -2.5, 0.0, vehHeading, 0.0)
        RenderScriptCams(true, false, 0, true, true)
    else
        RenderScriptCams(false, false, 0, true, false)
        if DoesCamExist(cam) then
            DestroyCam(cam, false)
            cam = 0
        end
    end
end

local bestrpCar, bestrpAt --[[bestrp:tr1]] local function bestrpOut(car) local ped = cache.ped if IsEntityAttached(ped) and not IsPedInAnyVehicle(ped, true) then DetachEntity(ped, true, true) end ClearPedTasks(ped) SetEntityCollision(ped, true, true) bestrpCar = nil if car and DoesEntityExist(car) then local min, max = GetModelDimensions(GetEntityModel(car)) local from = GetOffsetFromEntityInWorldCoords(car, 0.0, min.y + 0.9, max.z + 0.1) for _, o in ipairs({ { 0.0, min.y - 0.7 }, { max.x + 0.6, min.y + 0.9 }, { min.x - 0.6, min.y + 0.9 }, { 0.0, max.y + 0.7 }, { 0.0, 0.0 } }) do local to = GetOffsetFromEntityInWorldCoords(car, o[1], o[2], 0.3) local _, hit = GetShapeTestResult(StartExpensiveSynchronousShapeTestLosProbe(from.x, from.y, from.z, to.x, to.y, to.z, 1 + 16, ped, 4)) if hit ~= 1 and hit ~= true or o[2] == 0.0 then local ok, z = GetGroundZFor_3dCoord(to.x, to.y, to.z + 0.5, false) if o[2] == 0.0 then ok, z = true, GetEntityCoords(car).z + max.z end SetEntityCoords(ped, to.x, to.y, ok and z or to.z - 0.8, false, false, false, false) return end end elseif bestrpAt then local ok, z = GetGroundZFor_3dCoord(bestrpAt.x, bestrpAt.y, bestrpAt.z + 0.8, false) SetEntityCoords(ped, bestrpAt.x, bestrpAt.y, ok and z or bestrpAt.z - 0.5, false, false, false, false) end end local function bestrpIn(car) local ped, class = cache.ped, GetVehicleClass(car) local min, axle = GetModelDimensions(GetEntityModel(car)), GetEntityBoneIndexByName(car, "wheel_lr") local at = GetWorldPositionOfEntityBone(car, axle) local z = axle ~= -1 and GetOffsetFromEntityGivenWorldCoords(car, at.x, at.y, at.z).z or min.z + 0.3 local function hold() SetEntityCollision(ped, false, false) AttachEntityToEntity(ped, car, 0, 0.0, min.y + 1.0, z + ((class == 2 or class >= 9 and class <= 12) and 0.5 or 0.3), 0.0, 0.0, 90.0, false, false, false, true, 2, true) end hold() bestrpCar, bestrpAt = car, GetEntityCoords(ped) local plate = qbx.getVehiclePlate(car) CreateThread(function() for _ = 1, 12 do Wait(100) if inTrunk and bestrpCar == car and DoesEntityExist(car) and not IsEntityAttached(ped) and not LocalPlayer.state.isDead then hold() end end while inTrunk and bestrpCar == car do local there = DoesEntityExist(car) and IsEntityAttachedToEntity(ped, car) and not IsPedInAnyVehicle(ped, true) and not LocalPlayer.state.isDead if not there then inTrunk, isKidnapped = false, false TriggerServerEvent("qb-trunk:server:setTrunkBusy", plate, false) TrunkCam(false) if IsPedInAnyVehicle(ped, true) then SetEntityCollision(ped, true, true) else bestrpOut(car) end return end bestrpAt = GetEntityCoords(ped) Wait(250) end end) end AddEventHandler("onResourceStop", function(name) if name == GetCurrentResourceName() and inTrunk then TrunkCam(false) bestrpOut(bestrpCar) end end) local function getClosestPlayer(distance)
    local coords = GetEntityCoords(cache.ped)
    local player, playerPed = lib.getClosestPlayer(coords, (distance or 2.5))
    if not player then
        exports.qbx_core:Notify(locale('error.no_people_nearby'), 'error')
        return
    end
    return player, playerPed
end

-- Events

RegisterNetEvent('qb-kidnapping:client:SetKidnapping', function(bool)
    isKidnapping = bool
end)

RegisterNetEvent('qb-trunk:client:KidnapTrunk', function()
    local closestPlayer = getClosestPlayer()
    if not closestPlayer then return end

    local closestVehicle = lib.getClosestVehicle(GetEntityCoords(cache.ped))
    if not isKidnapping or not closestVehicle then return exports.qbx_core:Notify(locale("error.not_kidnapped"), 'error') end

    TriggerEvent('police:client:KidnapPlayer')
    TriggerServerEvent("police:server:CuffPlayer", GetPlayerServerId(closestPlayer), false)
    Wait(50)
    TriggerServerEvent("qb-trunk:server:KidnapTrunk", GetPlayerServerId(closestPlayer), NetworkGetNetworkIdFromEntity(closestVehicle))
end)

RegisterNetEvent('qb-trunk:client:KidnapGetIn', function(vehicleNetId)
    local closestVehicle = NetworkGetEntityFromNetworkId(vehicleNetId)
    if closestVehicle == 0 then return end
    local vehClass = GetVehicleClass(closestVehicle)
    local plate = qbx.getVehiclePlate(closestVehicle)
    if config.trunkClasses[vehClass].allowed then
        local isBusy = lib.callback.await('qb-trunk:server:getTrunkBusy', false, plate)
        if not disabledTrunk[GetEntityModel(closestVehicle)] then
            if not inTrunk then
                if not isBusy then
                    if not isKidnapped then
                        if GetVehicleDoorAngleRatio(closestVehicle, 5) > 0 then
                            local offset = {
                                x = config.trunkClasses[vehClass].x,
                                y = config.trunkClasses[vehClass].y,
                                z = config.trunkClasses[vehClass].z,
                            }
                            lib.playAnim(cache.ped, "fin_ext_p1-7", "cs_devin_dual-7", 8.0, 8.0, -1, 1, 999.0, false, false, false)
                            bestrpIn(closestVehicle) --[[bestrp:tr2]]
                            TriggerServerEvent('qb-trunk:server:setTrunkBusy', plate, true)
                            inTrunk = true
                            Wait(500)
                            SetVehicleDoorShut(closestVehicle, 5, false)
                            exports.qbx_core:Notify(locale("success.entered_trunk"), 'success', 4000)
                            TrunkCam(true)
                            isKidnapped = true
                        else
                            exports.qbx_core:Notify(locale("error.trunk_closed"), 'error', 2500)
                        end
                    else
                        local vehicle = GetEntityAttachedTo(cache.ped)
                        plate = qbx.getVehiclePlate(vehicle)
                        if GetVehicleDoorAngleRatio(vehicle, 5) > 0 then
                            local vehCoords = GetOffsetFromEntityInWorldCoords(vehicle, 0, -5.0, 0)
                            DetachEntity(cache.ped, true, true)
                            ClearPedTasks(cache.ped)
                            inTrunk = false
                            TriggerServerEvent('qb-trunk:server:setTrunkBusy', plate, false)
                            bestrpOut(vehicle) --[[bestrp:tr3]]
                            SetEntityCollision(cache.ped, true, true)
                            TrunkCam(false)
                        else
                            exports.qbx_core:Notify(locale("error.trunk_closed"), 'error', 2500)
                        end
                    end
                else
                    exports.qbx_core:Notify(locale("error.someone_in_trunk"), 'error', 2500)
                end
            else
                exports.qbx_core:Notify(locale("error.already_in_trunk"), 'error', 2500)
            end
        else
            exports.qbx_core:Notify(locale("error.cant_enter_trunk"), 'error', 2500)
        end
    else
        exports.qbx_core:Notify(locale("error.cant_enter_trunk"), 'error', 2500)
    end
end)

RegisterNetEvent('qb-trunk:client:GetIn', function()
    local coords = GetEntityCoords(cache.ped)
    local closestVehicle = lib.getClosestVehicle(coords, 5.0, false)
    if closestVehicle ~= 0 then
        local vehClass = GetVehicleClass(closestVehicle)
        local plate = qbx.getVehiclePlate(closestVehicle)
        if config.trunkClasses[vehClass].allowed then
            local isBusy = lib.callback.await('qb-trunk:server:getTrunkBusy', false, plate)
            if not disabledTrunk[GetEntityModel(closestVehicle)] then
                if not inTrunk then
                    if not isBusy then
                        if GetVehicleDoorAngleRatio(closestVehicle, 5) > 0 then
                            local offset = {
                                x = config.trunkClasses[vehClass].x,
                                y = config.trunkClasses[vehClass].y,
                                z = config.trunkClasses[vehClass].z,
                            }
                            lib.playAnim(cache.ped, "fin_ext_p1-7", "cs_devin_dual-7", 8.0, 8.0, -1, 1, 999.0, false, false, false)
                            bestrpIn(closestVehicle) --[[bestrp:tr2]]
                            TriggerServerEvent('qb-trunk:server:setTrunkBusy', plate, true)
                            inTrunk = true
                            Wait(500)
                            SetVehicleDoorShut(closestVehicle, 5, false)
                            exports.qbx_core:Notify(locale("success.entered_trunk"), 'success', 4000)
                            TrunkCam(true)
                        else
                            exports.qbx_core:Notify(locale("error.trunk_closed"), 'error', 2500)
                        end
                    else
                        exports.qbx_core:Notify(locale("error.someone_in_trunk"), 'error', 2500)
                    end
                else
                    exports.qbx_core:Notify(locale("error.already_in_trunk"), 'error', 2500)
                end
            else
                exports.qbx_core:Notify(locale("error.cant_enter_trunk"), 'error', 2500)
            end
        else
            exports.qbx_core:Notify(locale("error.cant_enter_trunk"), 'error', 2500)
        end
    else
        exports.qbx_core:Notify(locale("error.no_vehicle_found"), 'error', 2500)
    end
end)

-- Threads

CreateThread(function()
    while true do
        local sleep = 1000
        local vehicle = GetEntityAttachedTo(cache.ped)
        local drawPos = GetOffsetFromEntityInWorldCoords(vehicle, 0, -5.5, 0)
        local vehHeading = GetEntityHeading(vehicle)
        if DoesCamExist(cam) then
            sleep = 0
            SetCamRot(cam, -2.5, 0.0, vehHeading, 0.0)
            SetCamCoord(cam, drawPos.x, drawPos.y, drawPos.z + 2)
        end
        Wait(sleep)
    end
end)

CreateThread(function()
    while true do
        local sleep = 1000
        if inTrunk then
            if not isKidnapped then
                local vehicle = GetEntityAttachedTo(cache.ped)
                local drawPos = GetOffsetFromEntityInWorldCoords(vehicle, 0, -2.5, 0)
                local plate = qbx.getVehiclePlate(vehicle)
                if DoesEntityExist(vehicle) then
                    sleep = 0
                    DrawText3Ds(drawPos.x, drawPos.y, drawPos.z + 0.75, locale("general.get_out_trunk_button"))

                    if IsControlJustPressed(0, 38) then
                        if GetVehicleDoorAngleRatio(vehicle, 5) > 0 then
                            local vehCoords = GetOffsetFromEntityInWorldCoords(vehicle, 0, -5.0, 0)
                            DetachEntity(cache.ped, true, true)
                            ClearPedTasks(cache.ped)
                            inTrunk = false
                            TriggerServerEvent('qb-trunk:server:setTrunkBusy', plate, false)
                            bestrpOut(vehicle) --[[bestrp:tr3]]
                            SetEntityCollision(cache.ped, true, true)
                            TrunkCam(false)
                        else
                            exports.qbx_core:Notify(locale("error.trunk_closed"), 'error', 2500)
                        end
                        Wait(100)
                    end
                    if GetVehicleDoorAngleRatio(vehicle, 5) > 0 then
                        DrawText3Ds(drawPos.x, drawPos.y, drawPos.z + 0.5, locale("general.close_trunk_button"))
                        if IsControlJustPressed(0, 47) then
                            if not IsVehicleSeatFree(vehicle, -1) then
                                TriggerServerEvent('qb-radialmenu:trunk:server:Door', false, plate, 5)
                            else
                                SetVehicleDoorShut(vehicle, 5, false)
                            end
                            Wait(100)
                        end
                    else
                        DrawText3Ds(drawPos.x, drawPos.y, drawPos.z + 0.5, locale("general.open_trunk_button"))
                        if IsControlJustPressed(0, 47) then
                            if not IsVehicleSeatFree(vehicle, -1) then
                                TriggerServerEvent('qb-radialmenu:trunk:server:Door', true, plate, 5)
                            else
                                SetVehicleDoorOpen(vehicle, 5, false, false)
                            end
                            Wait(100)
                        end
                    end
                end
            end
        end
        Wait(sleep)
    end
end)

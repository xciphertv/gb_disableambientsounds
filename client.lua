local initialized = false

local audioScenes = {
    "DLC_MPHEIST_TRANSITION_TO_APT_FADE_IN_RADIO_SCENE",
    "FBI_HEIST_H5_MUTE_AMBIENCE_SCENE",
    "CHARACTER_CHANGE_IN_SKY_SCENE"
}

local staticEmitters = {
    "LOS_SANTOS_VANILLA_UNICORN_01_STAGE",
    "LOS_SANTOS_VANILLA_UNICORN_02_MAIN_ROOM",
    "LOS_SANTOS_VANILLA_UNICORN_03_BACK_ROOM"
}

local disabledScenarios = {
    "WORLD_VEHICLE_STREETRACE",
    "WORLD_VEHICLE_SALTON_DIRT_BIKE",
    "WORLD_VEHICLE_SALTON",
    "WORLD_VEHICLE_POLICE_NEXT_TO_CAR",
    "WORLD_VEHICLE_POLICE_CAR",
    "WORLD_VEHICLE_POLICE_BIKE",
    "WORLD_VEHICLE_MILITARY_PLANES_SMALL",
    "WORLD_VEHICLE_MILITARY_PLANES_BIG",
    "WORLD_VEHICLE_MECHANIC",
    "WORLD_VEHICLE_EMPTY",
    "WORLD_VEHICLE_BUSINESSMEN",
    "WORLD_VEHICLE_BIKE_OFF_ROAD_RACE"
}

local function applyAudioSettings()
    for _, scene in ipairs(audioScenes) do
        StartAudioScene(scene)
    end

    for _, emitter in ipairs(staticEmitters) do
        SetStaticEmitterEnabled(emitter, false)
    end

    SetAmbientZoneListStatePersistent("AZL_DLC_Hei4_Island_Disabled_Zones", false, true)
    SetAmbientZoneListStatePersistent("AZL_DLC_Hei4_Island_Zones", true, true)

    SetAudioFlag("PoliceScannerDisabled", true)
    SetAudioFlag("DisableFlightMusic", true)
end

local function applyScenarioSettings()
    for _, scenario in ipairs(disabledScenarios) do
        SetScenarioTypeEnabled(scenario, false)
    end
end

local function applyPlayerSettings()
    SetPlayerCanUseCover(PlayerId(), false)
    SetRandomEventFlag(false)
    SetDeepOceanScaler(0.0)
end

local function initialize()
    if initialized then return end
    initialized = true

    applyAudioSettings()
    applyScenarioSettings()
    applyPlayerSettings()
end

-- Event-driven initialization
AddEventHandler('onClientResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    initialize()
end)

-- Re-apply on player spawn (handles respawns)
AddEventHandler('playerSpawned', function()
    initialize()
end)

-- State bag approach (optional - for server-controlled state)
AddStateBagChangeHandler('ambientSounds', ('player:%s'):format(GetPlayerServerId(PlayerId())), function(bagName, key, value)
    if value == false then
        initialize()
    end
end)

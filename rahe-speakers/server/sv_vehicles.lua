           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

L0_1 = "INSERT INTO ra_speaker_vehicles (identifier, data) VALUES (?, ?) ON DUPLICATE KEY UPDATE data = VALUES(data)"

L1_1 = "DELETE FROM ra_speaker_vehicles WHERE identifier = ?"

L2_1 = {}

trackedVehicles = L2_1

function L2_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2

  L3_2 = type

  L4_2 = A1_2

  L3_2 = L3_2(L4_2)

  if "string" == L3_2 then

    L3_2 = json

    L3_2 = L3_2.decode

    L4_2 = A1_2

    L3_2 = L3_2(L4_2)

    A1_2 = L3_2

  end

  L3_2 = A1_2.typeId

  if not L3_2 then

    return

  end

  L3_2 = GetEntityCoords

  L4_2 = A2_2

  L3_2 = L3_2(L4_2)

  L4_2 = vector3

  L5_2 = 0.0

  L6_2 = 0.0

  L7_2 = -1.0

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  L4_2 = L3_2 - L4_2

  L5_2 = A1_2.typeId

  L6_2 = getSpeakerTypeById

  L7_2 = L5_2

  L6_2 = L6_2(L7_2)

  L7_2 = uniqueId

  L7_2 = L7_2()

  L8_2 = exports

  L8_2 = L8_2["rahe-audio"]

  L9_2 = L8_2

  L8_2 = L8_2.createSound

  L8_2 = L8_2(L9_2)

  L9_2 = lib

  L9_2 = L9_2.table

  L9_2 = L9_2.clone

  L10_2 = L6_2.forcedFilters

  if not L10_2 then

    L10_2 = {}

  end

  L9_2 = L9_2(L10_2)

  L10_2 = getPlayerIdentifier

  L11_2 = A0_2

  L10_2 = L10_2(L11_2)

  L11_2 = NetworkGetNetworkIdFromEntity

  L12_2 = A2_2

  L11_2 = L11_2(L12_2)

  L12_2 = speakers

  L13_2 = {}

  L13_2.id = L7_2

  L14_2 = L6_2.id

  L13_2.typeId = L14_2

  L13_2.playerId = A0_2

  L13_2.identifier = L10_2

  L14_2 = L6_2.model

  L13_2.model = L14_2

  L14_2 = L6_2.permissions

  L13_2.permissions = L14_2

  L14_2 = L6_2.allowedFilters

  L13_2.allowedFilters = L14_2

  L14_2 = L6_2.maxRange

  L14_2 = L14_2 + 0.0

  L13_2.maxRange = L14_2

  L14_2 = L6_2.maxVolume

  L14_2 = L14_2 + 0.0

  L13_2.maxVolume = L14_2

  L14_2 = A1_2.range

  L14_2 = L14_2 + 0.0

  L13_2.range = L14_2

  L14_2 = A1_2.volume

  L14_2 = L14_2 + 0.0

  L13_2.volume = L14_2

  L14_2 = A1_2.name

  L13_2.name = L14_2

  L13_2.filters = L9_2

  L13_2.playedFor = 0

  L13_2.coords = L4_2

  L14_2 = vector3

  L15_2 = 0.0

  L16_2 = 0.0

  L17_2 = 0.0

  L14_2 = L14_2(L15_2, L16_2, L17_2)

  L13_2.rotation = L14_2

  L13_2.soundId = L8_2

  L13_2.netId = L11_2

  L12_2[L7_2] = L13_2

  L12_2 = exports

  L12_2 = L12_2["rahe-audio"]

  L13_2 = L12_2

  L12_2 = L12_2.addSoundSource

  L14_2 = L8_2

  L15_2 = svConfig

  L15_2 = L15_2.defaultVolume

  L16_2 = svConfig

  L16_2 = L16_2.defaultRange

  L17_2 = getSourceDataForSpeaker

  L18_2 = speakers

  L18_2 = L18_2[L7_2]

  L17_2, L18_2, L19_2, L20_2 = L17_2(L18_2)

  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)

  L13_2 = speakers

  L13_2 = L13_2[L7_2]

  L13_2.sourceId = L12_2

  L13_2 = TriggerClientEvent

  L14_2 = "rahe-speakers:client:attachedToVehicle"

  L15_2 = -1

  L16_2 = L11_2

  L17_2 = L7_2

  L13_2(L14_2, L15_2, L16_2, L17_2)

  L13_2 = TriggerClientEvent

  L14_2 = "rahe-speakers:client:speakerAttached"

  L15_2 = A0_2

  L13_2(L14_2, L15_2)

  L13_2 = trackedVehicles

  L13_2[A2_2] = L7_2

  L13_2 = A1_2.method

  if "gizmo" == L13_2 then

    L13_2 = A1_2.offset

    if L13_2 then

      L13_2 = A1_2.rotation

      if L13_2 then

        L13_2 = Entity

        L14_2 = A2_2

        L13_2 = L13_2(L14_2)

        L13_2 = L13_2.state

        L14_2 = {}

        L15_2 = L6_2.model

        L16_2 = A1_2.offset

        L17_2 = A1_2.rotation

        L14_2[1] = L15_2

        L14_2[2] = L16_2

        L14_2[3] = L17_2

        L13_2.raObjectToVehicle = L14_2

      end

    end

  end

  L13_2 = TriggerEvent

  L14_2 = "rahe-speakers:server:discordLog"

  L15_2 = A0_2

  L16_2 = L7_2

  L17_2 = "Speaker created and attached to a vehicle"

  L18_2 = {}

  L18_2.location = L4_2

  L18_2.vehicleNetworkId = L11_2

  L19_2 = GetVehicleNumberPlateText

  L20_2 = A2_2

  L19_2 = L19_2(L20_2)

  L18_2.licensePlate = L19_2

  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)

end

function L3_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  if not A0_2 then

    L2_2 = print

    L3_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the playerId is nil. (vehicleSpawnedByServer)"

    L2_2(L3_2)

    return

  end

  L2_2 = 10

  while true do

    L3_2 = DoesEntityExist

    L4_2 = A1_2

    L3_2 = L3_2(L4_2)

    if not (not L3_2 and L2_2 > 0) then

      break

    end

    L3_2 = Wait

    L4_2 = 100

    L3_2(L4_2)

    L2_2 = L2_2 - 1

  end

  if not A1_2 then

    L3_2 = print

    L4_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the vehicleEntityId is nil. (vehicleSpawnedByServer)"

    L3_2(L4_2)

    return

  end

  L3_2 = GetPlayerPing

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  if 0 == L3_2 then

    L3_2 = print

    L4_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the playerId (%s) isn't connected. (vehicleSpawnedByServer)"

    L5_2 = L4_2

    L4_2 = L4_2.format

    L6_2 = A0_2 or L6_2

    if not A0_2 then

      L6_2 = "-"

    end

    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2, L6_2)

    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)

    return

  end

  L3_2 = DoesEntityExist

  L4_2 = A1_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    L3_2 = print

    L4_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the vehicle (%s) doesn't exist. (vehicleSpawnedByServer)"

    L5_2 = L4_2

    L4_2 = L4_2.format

    L6_2 = A1_2 or L6_2

    if not A1_2 then

      L6_2 = "-"

    end

    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2, L6_2)

    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)

    return

  end

  L3_2 = framework

  L3_2 = L3_2.getVehicleIdentifier

  L4_2 = A1_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    L4_2 = print

    L5_2 = "[^1ERROR^7] svConfig.vehicleSaving is true but getVehicleIdentifier returns nil. Please fill out getVehicleIdentifier function. Vehicle entity: %s. (vehicleSpawnedByServer)"

    L6_2 = L5_2

    L5_2 = L5_2.format

    L7_2 = A1_2 or L7_2

    if not A1_2 then

      L7_2 = "-"

    end

    L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2)

    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)

    return

  end

  L4_2 = MySQL

  L4_2 = L4_2.single

  L4_2 = L4_2.await

  L5_2 = "SELECT data FROM ra_speaker_vehicles WHERE identifier = ?"

  L6_2 = {}

  L7_2 = tostring

  L8_2 = L3_2

  L7_2, L8_2, L9_2 = L7_2(L8_2)

  L6_2[1] = L7_2

  L6_2[2] = L8_2

  L6_2[3] = L9_2

  L4_2 = L4_2(L5_2, L6_2)

  if not L4_2 then

    return

  end

  L5_2 = json

  L5_2 = L5_2.decode

  L6_2 = L4_2.data

  L5_2 = L5_2(L6_2)

  if not L5_2 then

    L5_2 = {}

  end

  L6_2 = L2_1

  L7_2 = A0_2

  L8_2 = L5_2

  L9_2 = A1_2

  L6_2(L7_2, L8_2, L9_2)

end

L4_1 = AddEventHandler

L5_1 = "rahe-speakers:server:vehicleSpawnedByServer"

function L6_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  L2_2 = svConfig

  L2_2 = L2_2.vehicleSaving

  if not L2_2 then

    return

  end

  L2_2 = L3_1

  L3_2 = A0_2

  L4_2 = A1_2

  L2_2(L3_2, L4_2)

end

L4_1(L5_1, L6_1)

L4_1 = AddEventHandler

L5_1 = "rahe-speakers:server:vehicleCreated"

function L6_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  L2_2 = svConfig

  L2_2 = L2_2.vehicleSaving

  if not L2_2 then

    return

  end

  L2_2 = L3_1

  L3_2 = A0_2

  L4_2 = A1_2

  L2_2(L3_2, L4_2)

end

L4_1(L5_1, L6_1)

L4_1 = AddEventHandler

L5_1 = "rahe-speakers:server:vehicleSpawnedByServerNetId"

function L6_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L2_2 = svConfig

  L2_2 = L2_2.vehicleSaving

  if not L2_2 then

    return

  end

  if not A0_2 then

    L2_2 = print

    L3_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the playerId is nil. (vehicleSpawnedByServerNetId)"

    L2_2(L3_2)

    return

  end

  L2_2 = NetworkGetEntityFromNetworkId

  L3_2 = A1_2

  L2_2 = L2_2(L3_2)

  L3_2 = 10

  while 0 == L2_2 and L3_2 > 0 do

    L4_2 = Wait

    L5_2 = 200

    L4_2(L5_2)

    L3_2 = L3_2 - 1

    L4_2 = NetworkGetEntityFromNetworkId

    L5_2 = A1_2

    L4_2 = L4_2(L5_2)

    L2_2 = L4_2

  end

  if not L2_2 then

    L4_2 = print

    L5_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the vehicleEntityId is nil. (vehicleSpawnedByServerNetId)"

    L4_2(L5_2)

    return

  end

  L4_2 = GetPlayerPing

  L5_2 = A0_2

  L4_2 = L4_2(L5_2)

  if 0 == L4_2 then

    L4_2 = print

    L5_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the playerId (%s) isn't connected. (vehicleSpawnedByServerNetId)"

    L6_2 = L5_2

    L5_2 = L5_2.format

    L7_2 = A0_2 or L7_2

    if not A0_2 then

      L7_2 = "-"

    end

    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2)

    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)

    return

  end

  L4_2 = DoesEntityExist

  L5_2 = L2_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L4_2 = print

    L5_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the vehicle (%s) doesn't exist. (vehicleSpawnedByServerNetId)"

    L6_2 = L5_2

    L5_2 = L5_2.format

    L7_2 = L2_2 or L7_2

    if not L2_2 then

      L7_2 = "-"

    end

    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2)

    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)

    return

  end

  L4_2 = framework

  L4_2 = L4_2.getVehicleIdentifier

  L5_2 = L2_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L5_2 = print

    L6_2 = "[^1ERROR^7] svConfig.vehicleSaving is true but getVehicleIdentifier returns nil. Please fill out getVehicleIdentifier function. Vehicle entity: %s. (vehicleSpawnedByServerNetId)"

    L7_2 = L6_2

    L6_2 = L6_2.format

    L8_2 = L2_2 or L8_2

    if not L2_2 then

      L8_2 = "-"

    end

    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)

    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)

    return

  end

  L5_2 = MySQL

  L5_2 = L5_2.single

  L5_2 = L5_2.await

  L6_2 = "SELECT data FROM ra_speaker_vehicles WHERE identifier = ?"

  L7_2 = {}

  L8_2 = tostring

  L9_2 = L4_2

  L8_2, L9_2, L10_2 = L8_2(L9_2)

  L7_2[1] = L8_2

  L7_2[2] = L9_2

  L7_2[3] = L10_2

  L5_2 = L5_2(L6_2, L7_2)

  if not L5_2 then

    return

  end

  L6_2 = json

  L6_2 = L6_2.decode

  L7_2 = L5_2.data

  L6_2 = L6_2(L7_2)

  if not L6_2 then

    L6_2 = {}

  end

  L7_2 = L2_1

  L8_2 = A0_2

  L9_2 = L6_2

  L10_2 = L2_2

  L7_2(L8_2, L9_2, L10_2)

end

L4_1(L5_1, L6_1)

L4_1 = RegisterNetEvent

L5_1 = "rahe-speakers:server:vehicleSpawnedByClient"

function L6_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L1_2 = source

  L2_2 = svConfig

  L2_2 = L2_2.vehicleSaving

  if not L2_2 then

    return

  end

  L2_2 = NetworkGetEntityFromNetworkId

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  L3_2 = 10

  while 0 == L2_2 and L3_2 > 0 do

    L4_2 = Wait

    L5_2 = 200

    L4_2(L5_2)

    L3_2 = L3_2 - 1

    L4_2 = NetworkGetEntityFromNetworkId

    L5_2 = A0_2

    L4_2 = L4_2(L5_2)

    L2_2 = L4_2

  end

  if not L2_2 then

    L4_2 = print

    L5_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the vehicleEntityId is nil. Player source: %s. (vehicleSpawnedByClient)"

    L6_2 = L5_2

    L5_2 = L5_2.format

    L7_2 = L2_2 or L7_2

    if not L2_2 then

      L7_2 = "-"

    end

    L8_2 = L1_2

    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2, L8_2)

    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)

    return

  end

  L4_2 = DoesEntityExist

  L5_2 = L2_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L4_2 = print

    L5_2 = "[^1ERROR^7] Tried to attach a speaker to a spawned vehicle but the vehicle (%s) doesn't exist. Player source: %s. (vehicleSpawnedByClient)"

    L6_2 = L5_2

    L5_2 = L5_2.format

    L7_2 = L2_2 or L7_2

    if not L2_2 then

      L7_2 = "-"

    end

    L8_2 = L1_2

    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2, L8_2)

    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)

    return

  end

  L4_2 = framework

  L4_2 = L4_2.getVehicleIdentifier

  L5_2 = L2_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L5_2 = print

    L6_2 = "[^1ERROR^7] svConfig.vehicleSaving is true but getVehicleIdentifier returns nil. Please fill out getVehicleIdentifier function. Vehicle entity: %s. (vehicleSpawnedByClient)"

    L7_2 = L6_2

    L6_2 = L6_2.format

    L8_2 = L2_2 or L8_2

    if not L2_2 then

      L8_2 = "-"

    end

    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)

    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)

    return

  end

  L5_2 = MySQL

  L5_2 = L5_2.single

  L5_2 = L5_2.await

  L6_2 = "SELECT data FROM ra_speaker_vehicles WHERE identifier = ?"

  L7_2 = {}

  L8_2 = tostring

  L9_2 = L4_2

  L8_2, L9_2, L10_2 = L8_2(L9_2)

  L7_2[1] = L8_2

  L7_2[2] = L9_2

  L7_2[3] = L10_2

  L5_2 = L5_2(L6_2, L7_2)

  if not L5_2 then

    return

  end

  L6_2 = json

  L6_2 = L6_2.decode

  L7_2 = L5_2.data

  L6_2 = L6_2(L7_2)

  if not L6_2 then

    L6_2 = {}

  end

  L7_2 = L2_1

  L8_2 = L1_2

  L9_2 = L6_2

  L10_2 = L2_2

  L7_2(L8_2, L9_2, L10_2)

end

L4_1(L5_1, L6_1)

function L4_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L2_2 = framework

  L2_2 = L2_2.getVehicleIdentifier

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L3_2 = MySQL

  L3_2 = L3_2.query

  L3_2 = L3_2.await

  L4_2 = L0_1

  L5_2 = {}

  L6_2 = tostring

  L7_2 = L2_2

  L6_2 = L6_2(L7_2)

  L7_2 = json

  L7_2 = L7_2.encode

  L8_2 = A1_2

  L7_2, L8_2 = L7_2(L8_2)

  L5_2[1] = L6_2

  L5_2[2] = L7_2

  L5_2[3] = L8_2

  L3_2(L4_2, L5_2)

end

saveSpeakerToVehicle = L4_1

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  L1_2 = framework

  L1_2 = L1_2.getVehicleIdentifier

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  if not L1_2 then

    return

  end

  L2_2 = MySQL

  L2_2 = L2_2.query

  L2_2 = L2_2.await

  L3_2 = L1_1

  L4_2 = {}

  L5_2 = tostring

  L6_2 = L1_2

  L5_2, L6_2 = L5_2(L6_2)

  L4_2[1] = L5_2

  L4_2[2] = L6_2

  L2_2(L3_2, L4_2)

end

deleteSpeakerFromVehicle = L4_1

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = speakers

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L2_2 = L1_2.groupId

  L3_2 = L1_2.groupId

  if not L3_2 then

    return

  end

  L3_2 = groups

  L3_2 = L3_2[L2_2]

  if not L3_2 then

    return

  end

  L4_2 = L3_2.speakerSources

  L4_2 = L4_2[A0_2]

  if not L4_2 then

    return

  end

  L4_2 = exports

  L4_2 = L4_2["rahe-audio"]

  L5_2 = L4_2

  L4_2 = L4_2.removeSoundSource

  L6_2 = L3_2.soundId

  L7_2 = L3_2.speakerSources

  L7_2 = L7_2[A0_2]

  L4_2(L5_2, L6_2, L7_2)

  L1_2.groupId = nil

  L4_2 = L3_2.speakerSources

  L4_2[A0_2] = nil

end

function L5_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2

  if not A2_2 then

    L3_2 = {}

    A2_2 = L3_2

  end

  L3_2 = speakers

  L3_2 = L3_2[A1_2]

  if not L3_2 then

    return

  end

  L4_2 = L3_2.permanent

  if L4_2 then

    return

  end

  L4_2 = L3_2.groupId

  if L4_2 then

    L4_2 = L4_1

    L5_2 = A1_2

    L4_2(L5_2)

  end

  L4_2 = L3_2.soundId

  if L4_2 then

    L4_2 = exports

    L4_2 = L4_2["rahe-audio"]

    L5_2 = L4_2

    L4_2 = L4_2.removeSound

    L6_2 = L3_2.soundId

    L4_2(L5_2, L6_2)

  end

  L4_2 = speakers

  L4_2[A1_2] = nil

  L4_2 = trackedVehicles

  L4_2[A0_2] = nil

  L4_2 = A2_2.entityExists

  if L4_2 then

    L4_2 = L3_2.netId

    if L4_2 then

      L4_2 = Entity

      L5_2 = A0_2

      L4_2 = L4_2(L5_2)

      L4_2 = L4_2.state

      L4_2.raObjectToVehicle = nil

      L4_2 = TriggerClientEvent

      L5_2 = "rahe-speakers:client:detachedFromVehicle"

      L6_2 = -1

      L7_2 = L3_2.netId

      L4_2(L5_2, L6_2, L7_2)

    end

  end

  L4_2 = A2_2.sendNotification

  if L4_2 then

    L4_2 = L3_2.playerId

    if L4_2 then

      L4_2 = GetPlayerPing

      L5_2 = L3_2.playerId

      L4_2 = L4_2(L5_2)

      if 0 ~= L4_2 then

        L4_2 = notifyPlayer

        L5_2 = L3_2.playerId

        L6_2 = locale

        L7_2 = "One of your speakers was destroyed because the vehicle it was attached to was destroyed."

        L6_2 = L6_2(L7_2)

        L7_2 = "info"

        L4_2(L5_2, L6_2, L7_2)

      end

    end

  end

end

function L6_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L0_2 = pairs

  L1_2 = trackedVehicles

  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)

  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do

    L6_2 = DoesEntityExist

    L7_2 = L4_2

    L6_2 = L6_2(L7_2)

    if not L6_2 then

      L6_2 = L5_1

      L7_2 = L4_2

      L8_2 = L5_2

      L6_2(L7_2, L8_2)

    else

      L6_2 = GetEntityHealth

      L7_2 = L4_2

      L6_2 = L6_2(L7_2)

      if L6_2 > 50.0 then

      else

        L7_2 = L5_1

        L8_2 = L4_2

        L9_2 = L5_2

        L10_2 = {}

        L10_2.entityExists = true

        L10_2.sendNotification = true

        L7_2(L8_2, L9_2, L10_2)

      end

    end

  end

end

L7_1 = CreateThread

function L8_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2

  while true do

    L0_2 = Wait

    L1_2 = 2000

    L0_2(L1_2)

    L0_2 = pcall

    function L1_2()

      local L0_3, L1_3

      L0_3 = L6_1

      L0_3()

    end

    L0_2, L1_2 = L0_2(L1_2)

    if not L0_2 then

      L2_2 = print

      L3_2 = "[^1ERROR^7] Tracking vehicle loop failed with a message: "

      L4_2 = L1_2

      L3_2 = L3_2 .. L4_2

      L2_2(L3_2)

    end

  end

end

L7_1(L8_1)


           

           

           

           

           

           

           


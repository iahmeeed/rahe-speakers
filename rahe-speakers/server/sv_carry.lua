           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:carrySpeaker"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2

  L1_2 = source

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = isActionPermitted

  L4_2 = L1_2

  L5_2 = PERMISSION_CARRY

  L6_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L3_2 = getSpeakerByCarriedBy

  L4_2 = L1_2

  L3_2 = L3_2(L4_2)

  if L3_2 then

    L4_2 = notifyPlayer

    L5_2 = L1_2

    L6_2 = locale

    L7_2 = "You are already carrying a speaker."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = GetPlayerPed

  L5_2 = L1_2

  L4_2 = L4_2(L5_2)

  L5_2 = GetVehiclePedIsIn

  L6_2 = L4_2

  L5_2 = L5_2(L6_2)

  if 0 ~= L5_2 then

    L6_2 = notifyPlayer

    L7_2 = L1_2

    L8_2 = locale

    L9_2 = "This can't be done while inside a vehicle."

    L8_2 = L8_2(L9_2)

    L9_2 = "error"

    L6_2(L7_2, L8_2, L9_2)

    return

  end

  L6_2 = L2_2.permanent

  if L6_2 then

    L6_2 = notifyPlayer

    L7_2 = L1_2

    L8_2 = locale

    L9_2 = "You can't carry a permanent speaker."

    L8_2 = L8_2(L9_2)

    L9_2 = "error"

    L6_2(L7_2, L8_2, L9_2)

    return

  end

  L6_2 = L2_2.carriedBy

  if L6_2 then

    L6_2 = notifyPlayer

    L7_2 = L1_2

    L8_2 = locale

    L9_2 = "Someone is already carrying this speaker."

    L8_2 = L8_2(L9_2)

    L9_2 = "error"

    L6_2(L7_2, L8_2, L9_2)

    return

  end

  L6_2 = getSpeakerTypeById

  L7_2 = L2_2.typeId

  L6_2 = L6_2(L7_2)

  L7_2 = L6_2.attachData

  if not L7_2 then

    L7_2 = notifyPlayer

    L8_2 = L1_2

    L9_2 = locale

    L10_2 = "This speaker can't be carried because of invalid type setup."

    L9_2 = L9_2(L10_2)

    L10_2 = "error"

    L7_2(L8_2, L9_2, L10_2)

    return

  end

  L7_2 = getSoundIds

  L8_2 = L2_2

  L7_2, L8_2 = L7_2(L8_2)

  L9_2 = NetworkGetNetworkIdFromEntity

  L10_2 = L4_2

  L9_2 = L9_2(L10_2)

  L2_2.coords = nil

  L2_2.netId = L9_2

  L2_2.carriedBy = L1_2

  L10_2 = getSourceDataForSpeaker

  L11_2 = L2_2

  L10_2 = L10_2(L11_2)

  L11_2 = exports

  L11_2 = L11_2["rahe-audio"]

  L12_2 = L11_2

  L11_2 = L11_2.updateSoundSource

  L13_2 = L7_2

  L14_2 = L8_2

  L15_2 = L10_2

  L11_2(L12_2, L13_2, L14_2, L15_2)

  L11_2 = removePoint

  L12_2 = A0_2

  L11_2(L12_2)

  L11_2 = TriggerClientEvent

  L12_2 = "rahe-speakers:client:carrySpeaker"

  L13_2 = L1_2

  L14_2 = {}

  L15_2 = L2_2.id

  L14_2.id = L15_2

  L15_2 = L6_2.animationData

  L14_2.animationData = L15_2

  L15_2 = L6_2.attachData

  L15_2 = L15_2.vehicleAttach

  L14_2.vehicleAttach = L15_2

  L15_2 = L6_2.attachData

  L15_2 = L15_2.vehicleClasses

  if not L15_2 then

    L15_2 = {}

  end

  L14_2.vehicleClasses = L15_2

  L11_2(L12_2, L13_2, L14_2)

  L11_2 = L6_2.attachData

  if L11_2 then

    L11_2 = attachObjectToPlayer

    L12_2 = L1_2

    L13_2 = L6_2.attachData

    L13_2 = L13_2.key

    L11_2(L12_2, L13_2)

  end

  L11_2 = TriggerEvent

  L12_2 = "rahe-speakers:server:discordLog"

  L13_2 = L1_2

  L14_2 = A0_2

  L15_2 = "Speaker picked up"

  L11_2(L12_2, L13_2, L14_2, L15_2)

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:dropSpeaker"

function L2_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L0_2 = source

  L1_2 = getSpeakerByCarriedBy

  L2_2 = L0_2

  L1_2 = L1_2(L2_2)

  if not L1_2 then

    return

  end

  L2_2 = L1_2.permanent

  if L2_2 then

    L2_2 = notifyPlayer

    L3_2 = L0_2

    L4_2 = locale

    L5_2 = "You can't carry a permanent speaker."

    L4_2 = L4_2(L5_2)

    L5_2 = 2

    L2_2(L3_2, L4_2, L5_2)

    return

  end

  L2_2 = lib

  L2_2 = L2_2.callback

  L2_2 = L2_2.await

  L3_2 = "rahe-speakers:client:getCreationCoords"

  L4_2 = L0_2

  L5_2 = L1_2.model

  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2)

  if not L2_2 then

    L5_2 = notifyPlayer

    L6_2 = L0_2

    L7_2 = locale

    L8_2 = "You are too close to another speaker."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L1_2.netId = false

  L1_2.coords = L3_2

  L1_2.rotation = L4_2

  L1_2.carriedBy = nil

  L5_2 = GetPlayerRoutingBucket

  L6_2 = L0_2

  L5_2 = L5_2(L6_2)

  L1_2.bucketId = L5_2

  L5_2 = getSpeakerTypeById

  L6_2 = L1_2.typeId

  L5_2 = L5_2(L6_2)

  L6_2 = getSoundIds

  L7_2 = L1_2

  L6_2, L7_2 = L6_2(L7_2)

  L8_2 = createPoint

  L9_2 = L1_2.id

  L10_2 = L3_2

  L11_2 = L6_2

  L12_2 = L7_2

  L8_2(L9_2, L10_2, L11_2, L12_2)

  L8_2 = getSourceDataForSpeaker

  L9_2 = L1_2

  L8_2 = L8_2(L9_2)

  L9_2 = exports

  L9_2 = L9_2["rahe-audio"]

  L10_2 = L9_2

  L9_2 = L9_2.updateSoundSource

  L11_2 = L6_2

  L12_2 = L7_2

  L13_2 = L8_2

  L9_2(L10_2, L11_2, L12_2, L13_2)

  L9_2 = L5_2.attachData

  if L9_2 then

    L9_2 = detachObjectFromPlayer

    L10_2 = L0_2

    L11_2 = L5_2.attachData

    L11_2 = L11_2.key

    L9_2(L10_2, L11_2)

  end

  L9_2 = TriggerEvent

  L10_2 = "rahe-speakers:server:discordLog"

  L11_2 = L0_2

  L12_2 = L1_2.id

  L13_2 = "Speaker placed down"

  L14_2 = {}

  L14_2.location = L3_2

  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)

end

L0_1(L1_1, L2_1)

function L0_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = vector3

  L3_2 = A1_2.x

  L4_2 = A0_2.x

  L3_2 = L3_2 - L4_2

  L4_2 = A1_2.y

  L5_2 = A0_2.y

  L4_2 = L4_2 - L5_2

  L5_2 = A1_2.z

  L6_2 = A0_2.z

  L5_2 = L5_2 - L6_2

  L2_2 = L2_2(L3_2, L4_2, L5_2)

  L3_2 = vector3

  L4_2 = L2_2.x

  L4_2 = L4_2 + 360

  L4_2 = L4_2 % 360

  L5_2 = L2_2.y

  L5_2 = L5_2 + 360

  L5_2 = L5_2 % 360

  L6_2 = L2_2.z

  L6_2 = L6_2 + 360

  L6_2 = L6_2 % 360

  return L3_2(L4_2, L5_2, L6_2)

end

L1_1 = RegisterNetEvent

L2_1 = "rahe-speakers:server:attachToVehicle"

function L3_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2

  L3_2 = source

  L4_2 = getSpeakerByNetworkId

  L5_2 = A0_2

  L4_2 = L4_2(L5_2)

  if L4_2 then

    L5_2 = notifyPlayer

    L6_2 = L3_2

    L7_2 = locale

    L8_2 = "There's already a speaker in this vehicle."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = getSpeakerByCarriedBy

  L6_2 = L3_2

  L5_2 = L5_2(L6_2)

  if not L5_2 then

    return

  end

  L6_2 = isActionPermitted

  L7_2 = L3_2

  L8_2 = PERMISSION_CARRY

  L9_2 = L5_2

  L6_2 = L6_2(L7_2, L8_2, L9_2)

  if not L6_2 then

    return

  end

  L6_2 = canAttachSpeakerToVehicle

  L7_2 = L3_2

  L8_2 = L5_2.typeId

  L6_2 = L6_2(L7_2, L8_2)

  if not L6_2 then

    L6_2 = notifyPlayer

    L7_2 = L3_2

    L8_2 = locale

    L9_2 = "You can't attach speakers to a vehicle."

    L8_2 = L8_2(L9_2)

    L9_2 = "error"

    L6_2(L7_2, L8_2, L9_2)

    return

  end

  L6_2 = getSoundIds

  L7_2 = L5_2

  L6_2, L7_2 = L6_2(L7_2)

  L8_2 = getSpeakerTypeById

  L9_2 = L5_2.typeId

  L8_2 = L8_2(L9_2)

  L9_2 = L8_2.attachData

  if L9_2 then

    L9_2 = L9_2.vehicleAttach

  end

  if not L9_2 or "none" == L9_2 then

    return

  end

  L10_2 = false

  L11_2 = {}

  L12_2 = L5_2.typeId

  L11_2.typeId = L12_2

  L11_2.method = "direct"

  L12_2 = L5_2.name

  L11_2.name = L12_2

  L12_2 = L5_2.volume

  L11_2.volume = L12_2

  L12_2 = L5_2.range

  L11_2.range = L12_2

  if "both" == L9_2 then

    L12_2 = lib

    L12_2 = L12_2.callback

    L12_2 = L12_2.await

    L13_2 = "rahe-speakers:client:getSpeakerAttachOption"

    L14_2 = L3_2

    L12_2 = L12_2(L13_2, L14_2)

    if L12_2 then

      L13_2 = L12_2[1]

      if L13_2 then

        goto lbl_91

      end

    end

    L13_2 = notifyPlayer

    L14_2 = L3_2

    L15_2 = locale

    L16_2 = "Speaker attachment cancelled."

    L15_2 = L15_2(L16_2)

    L16_2 = "error"

    L13_2(L14_2, L15_2, L16_2)

    do return end

    ::lbl_91::

    L13_2 = L12_2[1]

    if "gizmo" == L13_2 then

      L10_2 = true

      L11_2.method = "gizmo"

    end

  end

  if "gizmo" == L9_2 or L10_2 then

    L12_2 = lib

    L12_2 = L12_2.callback

    L12_2 = L12_2.await

    L13_2 = "rahe-speakers:client:getAttachOffset"

    L14_2 = L3_2

    L15_2 = L3_2

    L16_2 = L8_2.attachData

    L17_2 = A0_2

    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)

    if L12_2 then

      L13_2 = L12_2[1]

      if L13_2 then

        L13_2 = L12_2[2]

        if L13_2 then

          goto lbl_125

        end

      end

    end

    L13_2 = notifyPlayer

    L14_2 = L3_2

    L15_2 = locale

    L16_2 = "Speaker attachment cancelled."

    L15_2 = L15_2(L16_2)

    L16_2 = "error"

    L13_2(L14_2, L15_2, L16_2)

    do return end

    ::lbl_125::

    L11_2.method = "gizmo"

    L13_2 = L12_2[1]

    L11_2.offset = L13_2

    L13_2 = L0_1

    L14_2 = A2_2

    L15_2 = L12_2[2]

    L13_2 = L13_2(L14_2, L15_2)

    L11_2.rotation = L13_2

    L13_2 = NetworkGetEntityFromNetworkId

    L14_2 = A0_2

    L13_2 = L13_2(L14_2)

    L14_2 = Entity

    L15_2 = L13_2

    L14_2 = L14_2(L15_2)

    L14_2 = L14_2.state

    L15_2 = {}

    L16_2 = L8_2.model

    L17_2 = L12_2[1]

    L18_2 = L11_2.rotation

    L15_2[1] = L16_2

    L15_2[2] = L17_2

    L15_2[3] = L18_2

    L14_2.raObjectToVehicle = L15_2

  end

  L5_2.netId = A0_2

  L5_2.carriedBy = nil

  L12_2 = getSourceDataForSpeaker

  L13_2 = L5_2

  L12_2 = L12_2(L13_2)

  L13_2 = exports

  L13_2 = L13_2["rahe-audio"]

  L14_2 = L13_2

  L13_2 = L13_2.updateSoundSource

  L15_2 = L6_2

  L16_2 = L7_2

  L17_2 = L12_2

  L13_2(L14_2, L15_2, L16_2, L17_2)

  L13_2 = TriggerClientEvent

  L14_2 = "rahe-speakers:client:attachedToVehicle"

  L15_2 = -1

  L16_2 = L5_2.netId

  L17_2 = L5_2.id

  L13_2(L14_2, L15_2, L16_2, L17_2)

  L13_2 = TriggerClientEvent

  L14_2 = "rahe-speakers:client:speakerAttached"

  L15_2 = L3_2

  L13_2(L14_2, L15_2)

  L13_2 = notifyPlayer

  L14_2 = L3_2

  L15_2 = locale

  L16_2 = "Speaker successfully attached."

  L15_2 = L15_2(L16_2)

  L16_2 = "success"

  L13_2(L14_2, L15_2, L16_2)

  L13_2 = L8_2.attachData

  if L13_2 then

    L13_2 = detachObjectFromPlayer

    L14_2 = L3_2

    L15_2 = L8_2.attachData

    L15_2 = L15_2.key

    L13_2(L14_2, L15_2)

  end

  L13_2 = NetworkGetEntityFromNetworkId

  L14_2 = A0_2

  L13_2 = L13_2(L14_2)

  L14_2 = trackedVehicles

  L15_2 = L5_2.id

  L14_2[L13_2] = L15_2

  L14_2 = svConfig

  L14_2 = L14_2.vehicleSaving

  if L14_2 then

    L14_2 = saveSpeakerToVehicle

    L15_2 = L13_2

    L16_2 = L11_2

    L14_2(L15_2, L16_2)

  end

  L14_2 = TriggerEvent

  L15_2 = "rahe-speakers:server:discordLog"

  L16_2 = L3_2

  L17_2 = L5_2.id

  L18_2 = "Speaker attached to a vehicle"

  L19_2 = {}

  L19_2.vehicleNetworkId = A0_2

  L20_2 = GetVehicleNumberPlateText

  L21_2 = L13_2

  L20_2 = L20_2(L21_2)

  L19_2.licensePlate = L20_2

  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)

end

L1_1(L2_1, L3_1)

L1_1 = RegisterNetEvent

L2_1 = "rahe-speakers:server:detachFromVehicle"

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2

  L1_2 = source

  L2_2 = getSpeakerByCarriedBy

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  if L2_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "You are already carrying a speaker."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = getSpeakerByNetworkId

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    return

  end

  L4_2 = svConfig

  L4_2 = L4_2.onlyOwnerCanDetachFromVehicle

  if L4_2 then

    L4_2 = isActionPermitted

    L5_2 = L1_2

    L6_2 = PERMISSION_CARRY

    L7_2 = L3_2

    L4_2 = L4_2(L5_2, L6_2, L7_2)

    if not L4_2 then

      return

    end

  end

  L4_2 = canDetachSpeakerFromVehicle

  L5_2 = L1_2

  L6_2 = L3_2.typeId

  L4_2 = L4_2(L5_2, L6_2)

  if not L4_2 then

    L4_2 = notifyPlayer

    L5_2 = L1_2

    L6_2 = locale

    L7_2 = "You can't detach speakers from vehicles."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = getSoundIds

  L5_2 = L3_2

  L4_2, L5_2 = L4_2(L5_2)

  L6_2 = GetPlayerPed

  L7_2 = L1_2

  L6_2 = L6_2(L7_2)

  L7_2 = GetVehiclePedIsIn

  L8_2 = L6_2

  L7_2 = L7_2(L8_2)

  if 0 ~= L7_2 then

    L8_2 = notifyPlayer

    L9_2 = L1_2

    L10_2 = locale

    L11_2 = "This can't be done while inside a vehicle."

    L10_2 = L10_2(L11_2)

    L11_2 = "error"

    L8_2(L9_2, L10_2, L11_2)

    return

  end

  L8_2 = TriggerClientEvent

  L9_2 = "rahe-speakers:client:detachedFromVehicle"

  L10_2 = -1

  L11_2 = L3_2.netId

  L8_2(L9_2, L10_2, L11_2)

  L8_2 = NetworkGetNetworkIdFromEntity

  L9_2 = L6_2

  L8_2 = L8_2(L9_2)

  L3_2.coords = nil

  L3_2.netId = L8_2

  L3_2.carriedBy = L1_2

  L9_2 = getSourceDataForSpeaker

  L10_2 = L3_2

  L9_2 = L9_2(L10_2)

  L10_2 = exports

  L10_2 = L10_2["rahe-audio"]

  L11_2 = L10_2

  L10_2 = L10_2.updateSoundSource

  L12_2 = L4_2

  L13_2 = L5_2

  L14_2 = L9_2

  L10_2(L11_2, L12_2, L13_2, L14_2)

  L10_2 = notifyPlayer

  L11_2 = L1_2

  L12_2 = locale

  L13_2 = "Speaker successfully detached."

  L12_2 = L12_2(L13_2)

  L13_2 = "success"

  L10_2(L11_2, L12_2, L13_2)

  L10_2 = getSpeakerTypeById

  L11_2 = L3_2.typeId

  L10_2 = L10_2(L11_2)

  L11_2 = TriggerClientEvent

  L12_2 = "rahe-speakers:client:carrySpeaker"

  L13_2 = L1_2

  L14_2 = {}

  L15_2 = L3_2.id

  L14_2.id = L15_2

  L15_2 = L10_2.animationData

  L14_2.animationData = L15_2

  L15_2 = L10_2.attachData

  if L15_2 then

    L15_2 = L15_2.vehicleAttach

  end

  L14_2.vehicleAttach = L15_2

  L15_2 = L10_2.attachData

  if L15_2 then

    L15_2 = L15_2.vehicleClasses

  end

  if not L15_2 then

    L15_2 = {}

  end

  L14_2.vehicleClasses = L15_2

  L11_2(L12_2, L13_2, L14_2)

  L11_2 = L10_2.attachData

  if L11_2 then

    L11_2 = L10_2.attachData

    L11_2 = L11_2.vehicleAttach

    if "gizmo" ~= L11_2 then

      L11_2 = L10_2.attachData

      L11_2 = L11_2.vehicleAttach

      if "both" ~= L11_2 then

        goto lbl_140

      end

    end

    L11_2 = NetworkGetEntityFromNetworkId

    L12_2 = A0_2

    L11_2 = L11_2(L12_2)

    L12_2 = Entity

    L13_2 = L11_2

    L12_2 = L12_2(L13_2)

    L12_2 = L12_2.state

    L12_2.raObjectToVehicle = nil

    ::lbl_140::

    L11_2 = attachObjectToPlayer

    L12_2 = L1_2

    L13_2 = L10_2.attachData

    L13_2 = L13_2.key

    L11_2(L12_2, L13_2)

  end

  L11_2 = NetworkGetEntityFromNetworkId

  L12_2 = A0_2

  L11_2 = L11_2(L12_2)

  L12_2 = trackedVehicles

  L12_2[L11_2] = nil

  L12_2 = svConfig

  L12_2 = L12_2.vehicleSaving

  if L12_2 then

    L12_2 = deleteSpeakerFromVehicle

    L13_2 = L11_2

    L12_2(L13_2)

  end

  L12_2 = TriggerEvent

  L13_2 = "rahe-speakers:server:discordLog"

  L14_2 = L1_2

  L15_2 = L3_2.id

  L16_2 = "Speaker detached from a vehicle"

  L17_2 = {}

  L17_2.vehicleNetworkId = A0_2

  L18_2 = GetVehicleNumberPlateText

  L19_2 = L11_2

  L18_2 = L18_2(L19_2)

  L17_2.licensePlate = L18_2

  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)

end

L1_1(L2_1, L3_1)


           

           

           

           

           

           

           


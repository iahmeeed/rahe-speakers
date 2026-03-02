           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = {}

speakers = L0_1

function L0_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = getPlayerIdentifier

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  L2_2 = 0

  L3_2 = pairs

  L4_2 = speakers

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    L9_2 = L8_2.identifier

    if L9_2 == L1_2 then

      L2_2 = L2_2 + 1

    end

  end

  return L2_2

end

getPlayerSpeakerCount = L0_1

function L0_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  L1_2 = getPlayerSpeakerCount

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  L2_2 = getPlayerAllowedSpeakerCount

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  L3_2 = hasSpeakerPermissions

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    L3_2 = false

    L4_2 = locale

    L5_2 = "You don't have the necessary permissions."

    L4_2, L5_2, L6_2 = L4_2(L5_2)

    return L3_2, L4_2, L5_2, L6_2

  end

  if L1_2 >= L2_2 then

    L3_2 = false

    L4_2 = locale

    L5_2 = "You have reached maximum amount of %s active speakers."

    L6_2 = L1_2

    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)

    return L3_2, L4_2, L5_2, L6_2

  end

  L3_2 = true

  return L3_2

end

canPlayerCreateSpeaker = L0_1

function L0_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2

  L2_2 = canPlayerCreateSpeaker

  L3_2 = A0_2

  L2_2, L3_2 = L2_2(L3_2)

  if not L2_2 then

    L4_2 = notifyPlayer

    L5_2 = A0_2

    L6_2 = L3_2

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = GetPlayerPed

  L5_2 = A0_2

  L4_2 = L4_2(L5_2)

  L5_2 = GetVehiclePedIsIn

  L6_2 = L4_2

  L5_2 = L5_2(L6_2)

  if 0 ~= L5_2 then

    L5_2 = notifyPlayer

    L6_2 = A0_2

    L7_2 = locale

    L8_2 = "This can't be done while inside a vehicle."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = lib

  L5_2 = L5_2.callback

  L5_2 = L5_2.await

  L6_2 = "rahe-speakers:client:getCreationCoords"

  L7_2 = A0_2

  L8_2 = A1_2.model

  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2)

  if not L5_2 then

    L8_2 = notifyPlayer

    L9_2 = A0_2

    L10_2 = locale

    L11_2 = "You are too close to another speaker."

    L10_2 = L10_2(L11_2)

    L11_2 = "error"

    L8_2(L9_2, L10_2, L11_2)

    return

  end

  L8_2 = uniqueId

  L8_2 = L8_2()

  L9_2 = exports

  L9_2 = L9_2["rahe-audio"]

  L10_2 = L9_2

  L9_2 = L9_2.createSound

  L9_2 = L9_2(L10_2)

  L10_2 = lib

  L10_2 = L10_2.table

  L10_2 = L10_2.clone

  L11_2 = A1_2.forcedFilters

  if not L11_2 then

    L11_2 = {}

  end

  L10_2 = L10_2(L11_2)

  L11_2 = getPlayerIdentifier

  L12_2 = A0_2

  L11_2 = L11_2(L12_2)

  L12_2 = speakers

  L13_2 = {}

  L13_2.id = L8_2

  L14_2 = A1_2.id

  L13_2.typeId = L14_2

  L13_2.playerId = A0_2

  L13_2.identifier = L11_2

  L14_2 = A1_2.model

  L13_2.model = L14_2

  L14_2 = A1_2.permissions

  L13_2.permissions = L14_2

  L14_2 = A1_2.allowedFilters

  L13_2.allowedFilters = L14_2

  L14_2 = A1_2.maxRange

  L14_2 = L14_2 + 0.0

  L13_2.maxRange = L14_2

  L14_2 = A1_2.maxVolume

  L14_2 = L14_2 + 0.0

  L13_2.maxVolume = L14_2

  L14_2 = svConfig

  L14_2 = L14_2.defaultRange

  L13_2.range = L14_2

  L14_2 = svConfig

  L14_2 = L14_2.defaultVolume

  L13_2.volume = L14_2

  L14_2 = generateSpeakerName

  L14_2 = L14_2()

  L13_2.name = L14_2

  L13_2.filters = L10_2

  L13_2.playedFor = 0

  L13_2.coords = L6_2

  L13_2.rotation = L7_2

  L13_2.soundId = L9_2

  L14_2 = svConfig

  L14_2 = L14_2.speakersPublicByDefault

  L13_2.public = L14_2

  L14_2 = svConfig

  L14_2 = L14_2.speakersPermanentByDefault

  L13_2.permanent = L14_2

  L14_2 = GetPlayerRoutingBucket

  L15_2 = A0_2

  L14_2 = L14_2(L15_2)

  L13_2.bucketId = L14_2

  L12_2[L8_2] = L13_2

  L12_2 = exports

  L12_2 = L12_2["rahe-audio"]

  L13_2 = L12_2

  L12_2 = L12_2.addSoundSource

  L14_2 = L9_2

  L15_2 = svConfig

  L15_2 = L15_2.defaultVolume

  L16_2 = svConfig

  L16_2 = L16_2.defaultRange

  L17_2 = getSourceDataForSpeaker

  L18_2 = speakers

  L18_2 = L18_2[L8_2]

  L17_2, L18_2 = L17_2(L18_2)

  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)

  L13_2 = speakers

  L13_2 = L13_2[L8_2]

  L13_2.sourceId = L12_2

  L13_2 = notifyPlayer

  L14_2 = A0_2

  L15_2 = locale

  L16_2 = "Speaker created."

  L15_2 = L15_2(L16_2)

  L16_2 = "success"

  L13_2(L14_2, L15_2, L16_2)

  L13_2 = createPoint

  L14_2 = L8_2

  L15_2 = L6_2

  L16_2 = L9_2

  L17_2 = L12_2

  L13_2(L14_2, L15_2, L16_2, L17_2)

  L13_2 = TriggerEvent

  L14_2 = "rahe-speakers:server:discordLog"

  L15_2 = A0_2

  L16_2 = L8_2

  L17_2 = "Speaker created"

  L18_2 = {}

  L18_2.location = L6_2

  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)

  L13_2 = speakers

  L13_2 = L13_2[L8_2]

  L13_2 = L13_2.permanent

  if L13_2 then

    L13_2 = insertPermanentSpeaker

    L14_2 = A0_2

    L15_2 = speakers

    L15_2 = L15_2[L8_2]

    L13_2(L14_2, L15_2)

  end

  return L8_2

end

createSpeaker = L0_1

function L0_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L2_2 = speakers

  L2_2 = L2_2[A1_2]

  if not L2_2 then

    return

  end

  L3_2 = isActionPermitted

  L4_2 = A0_2

  L5_2 = PERMISSION_STORE

  L6_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L3_2 = L2_2.groupId

  if L3_2 then

    L3_2 = notifyPlayer

    L4_2 = A0_2

    L5_2 = locale

    L6_2 = "This action isn't possible on a speaker linked to a group."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = L2_2.netId

  if L3_2 then

    L3_2 = notifyPlayer

    L4_2 = A0_2

    L5_2 = locale

    L6_2 = "The speaker cannot be stored while it is being carried or while it is inside a vehicle."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = L2_2.permanent

  if L3_2 then

    L3_2 = getPlayerIdentifier

    L4_2 = A0_2

    L3_2 = L3_2(L4_2)

    L4_2 = MySQL

    L4_2 = L4_2.query

    L5_2 = "DELETE FROM ra_speakers WHERE uuid = ?"

    L6_2 = {}

    L7_2 = A1_2

    L6_2[1] = L7_2

    L4_2(L5_2, L6_2)

  end

  L3_2 = L2_2.soundId

  if L3_2 then

    L3_2 = exports

    L3_2 = L3_2["rahe-audio"]

    L4_2 = L3_2

    L3_2 = L3_2.removeSound

    L5_2 = L2_2.soundId

    L3_2(L4_2, L5_2)

  end

  L3_2 = L2_2.netId

  if L3_2 then

  end

  L3_2 = speakers

  L3_2[A1_2] = nil

  L3_2 = notifyPlayer

  L4_2 = A0_2

  L5_2 = locale

  L6_2 = "Speaker stored."

  L5_2 = L5_2(L6_2)

  L6_2 = "success"

  L3_2(L4_2, L5_2, L6_2)

  L3_2 = removePoint

  L4_2 = A1_2

  L3_2(L4_2)

  L3_2 = svConfig

  L3_2 = L3_2.creationMethod

  if "inventory" == L3_2 then

    L3_2 = getSpeakerTypeById

    L4_2 = L2_2.typeId

    L3_2 = L3_2(L4_2)

    L4_2 = getItemDataForSpeakerType

    L5_2 = L3_2

    L4_2, L5_2 = L4_2(L5_2)

    L6_2 = framework

    L6_2 = L6_2.giveItem

    L7_2 = A0_2

    L8_2 = L4_2

    L9_2 = 1

    L10_2 = L5_2

    L6_2(L7_2, L8_2, L9_2, L10_2)

  end

  L3_2 = TriggerEvent

  L4_2 = "rahe-speakers:server:speakerStored"

  L5_2 = A0_2

  L6_2 = A1_2

  L3_2(L4_2, L5_2, L6_2)

  L3_2 = TriggerEvent

  L4_2 = "rahe-speakers:server:discordLog"

  L5_2 = A0_2

  L6_2 = A1_2

  L7_2 = "Speaker stored"

  L3_2(L4_2, L5_2, L6_2, L7_2)

end

removeSpeaker = L0_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:createSpeaker"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2

  L1_2 = source

  L2_2 = getSpeakerTypeById

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L3_2 = createSpeaker

  L4_2 = L1_2

  L5_2 = L2_2

  L3_2(L4_2, L5_2)

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:removeSpeaker"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = source

  L2_2 = removeSpeaker

  L3_2 = L1_2

  L4_2 = A0_2

  L2_2(L3_2, L4_2)

end

L0_1(L1_1, L2_1)


           

           

           

           

           

           

           


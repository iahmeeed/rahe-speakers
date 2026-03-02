           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2

  L1_2 = getPlayerIdentifier

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  L2_2 = {}

  L3_2 = {}

  L2_2.speakers = L3_2

  L3_2 = {}

  L2_2.group = L3_2

  if not L1_2 then

    return L2_2

  end

  L3_2 = pairs

  L4_2 = speakers

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    L9_2 = L8_2.groupId

    if not L9_2 then

      L9_2 = L8_2.identifier

      if L9_2 ~= L1_2 then

      else

        L9_2 = table

        L9_2 = L9_2.insert

        L10_2 = L2_2.speakers

        L11_2 = {}

        L12_2 = L8_2.id

        L11_2.id = L12_2

        L12_2 = L8_2.name

        L11_2.name = L12_2

        L9_2(L10_2, L11_2)

      end

    end

  end

  L3_2 = getPlayerAccessedSpeakerGroup

  L4_2 = L1_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    return L2_2

  end

  L4_2 = {}

  L5_2 = L3_2.id

  L4_2.id = L5_2

  L5_2 = L3_2.name

  L4_2.name = L5_2

  L2_2.group = L4_2

  return L2_2

end

getAvailableCastPoints = L0_1

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2

  L3_2 = speakers

  L3_2 = L3_2[A1_2]

  if not L3_2 then

    return

  end

  L4_2 = isActionPermitted

  L5_2 = A0_2

  L6_2 = PERMISSION_PLAY_MUSIC

  L7_2 = L3_2

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  if not L4_2 then

    return

  end

  L4_2 = A2_2[1]

  if L4_2 then

    L5_2 = L4_2.url

    if L5_2 then

      goto lbl_21

    end

  end

  do return end

  ::lbl_21::

  L5_2 = isValidYouTubeUrl

  L6_2 = L4_2.url

  L5_2 = L5_2(L6_2)

  if not L5_2 then

    return

  end

  L5_2 = L3_2.groupId

  if L5_2 then

    L5_2 = notifyPlayer

    L6_2 = A0_2

    L7_2 = locale

    L8_2 = "This action isn't possible on a speaker linked to a group."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = getYouTubeIds

  L6_2 = L4_2.url

  L5_2 = L5_2(L6_2)

  if not L5_2 then

    return

  end

  L6_2 = playSong

  L7_2 = L3_2.id

  L8_2 = L5_2

  L6_2(L7_2, L8_2)

  L6_2 = ipairs

  L7_2 = A2_2

  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)

  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do

    if 1 == L10_2 then

    else

      L12_2 = getYouTubeIds

      L13_2 = L11_2.url

      L12_2 = L12_2(L13_2)

      if L12_2 then

        L13_2 = L11_2.title

        if not L13_2 then

        else

          L13_2 = addToQueueInternal

          L14_2 = L3_2.id

          L15_2 = L12_2

          L16_2 = L11_2.title

          L13_2(L14_2, L15_2, L16_2)

        end

      end

    end

  end

  L6_2 = true

  return L6_2

end

castToSpeaker = L0_1

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2

  L3_2 = groups

  L3_2 = L3_2[A1_2]

  if not L3_2 then

    return

  end

  L4_2 = A2_2[1]

  if L4_2 then

    L5_2 = L4_2.url

    if L5_2 then

      goto lbl_13

    end

  end

  do return end

  ::lbl_13::

  L5_2 = isValidYouTubeUrl

  L6_2 = L4_2.url

  L5_2 = L5_2(L6_2)

  if not L5_2 then

    return

  end

  L5_2 = getYouTubeIds

  L6_2 = L4_2.url

  L5_2 = L5_2(L6_2)

  if not L5_2 then

    return

  end

  L6_2 = playGroupSong

  L7_2 = L3_2

  L8_2 = L5_2

  L6_2(L7_2, L8_2)

  L6_2 = ipairs

  L7_2 = A2_2

  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)

  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do

    if 1 == L10_2 then

    else

      L12_2 = getYouTubeIds

      L13_2 = L11_2.url

      L12_2 = L12_2(L13_2)

      if L12_2 then

        L13_2 = L11_2.title

        if not L13_2 then

        else

          L13_2 = addToGroupQueueInternal

          L14_2 = L3_2.id

          L15_2 = L12_2

          L16_2 = L11_2.title

          L13_2(L14_2, L15_2, L16_2)

        end

      end

    end

  end

  L6_2 = true

  return L6_2

end

castToSpeakerGroup = L0_1

function L0_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = speakers

  L2_2 = L2_2[A1_2]

  if not L2_2 then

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

  L3_2 = L2_2.soundId

  if L3_2 then

    L3_2 = exports

    L3_2 = L3_2["rahe-audio"]

    L4_2 = L3_2

    L3_2 = L3_2.removeSound

    L5_2 = L2_2.soundId

    L3_2(L4_2, L5_2)

  end

  L2_2.playedFor = 0

  L2_2.paused = true

  L2_2.soundAdded = false

  L3_2 = true

  return L3_2

end

stopCastingToSpeaker = L0_1

function L0_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2

  L2_2 = groups

  L2_2 = L2_2[A1_2]

  if not L2_2 then

    return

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

  L2_2.playedFor = 0

  L2_2.paused = true

  L2_2.soundAdded = false

  L3_2 = true

  return L3_2

end

stopCastingToSpeakerGroup = L0_1

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2

  L3_2 = speakers

  L3_2 = L3_2[A1_2]

  if not L3_2 then

    return

  end

  L4_2 = isActionPermitted

  L5_2 = A0_2

  L6_2 = PERMISSION_PAUSE_RESUME

  L7_2 = L3_2

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  if not L4_2 then

    return

  end

  L4_2 = L3_2.groupId

  if L4_2 then

    L4_2 = notifyPlayer

    L5_2 = A0_2

    L6_2 = locale

    L7_2 = "This action isn't possible on a speaker linked to a group."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  if A2_2 then

    L4_2 = exports

    L4_2 = L4_2["rahe-audio"]

    L5_2 = L4_2

    L4_2 = L4_2.pauseSound

    L6_2 = L3_2.soundId

    L4_2(L5_2, L6_2)

  else

    L4_2 = exports

    L4_2 = L4_2["rahe-audio"]

    L5_2 = L4_2

    L4_2 = L4_2.resumeSound

    L6_2 = L3_2.soundId

    L4_2(L5_2, L6_2)

  end

  L3_2.paused = A2_2

end

setSpeakerPaused = L0_1

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2

  L3_2 = groups

  L3_2 = L3_2[A1_2]

  if not L3_2 then

    return

  end

  L4_2 = L3_2.soundAdded

  if not L4_2 then

    L4_2 = notifyPlayer

    L5_2 = A0_2

    L6_2 = locale

    L7_2 = "Play something first."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = L3_2.paused

  if L4_2 then

    L4_2 = exports

    L4_2 = L4_2["rahe-audio"]

    L5_2 = L4_2

    L4_2 = L4_2.resumeSound

    L6_2 = L3_2.soundId

    L4_2(L5_2, L6_2)

  else

    L4_2 = exports

    L4_2 = L4_2["rahe-audio"]

    L5_2 = L4_2

    L4_2 = L4_2.pauseSound

    L6_2 = L3_2.soundId

    L4_2(L5_2, L6_2)

  end

  L3_2.paused = A2_2

end

setSpeakerGroupPaused = L0_1

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L3_2 = speakers

  L3_2 = L3_2[A1_2]

  if not L3_2 then

    return

  end

  L4_2 = isActionPermitted

  L5_2 = A0_2

  L6_2 = PERMISSION_VOLUME_RANGE

  L7_2 = L3_2

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  if not L4_2 then

    return

  end

  L4_2 = L3_2.groupId

  if L4_2 then

    L4_2 = notifyPlayer

    L5_2 = A0_2

    L6_2 = locale

    L7_2 = "This action isn't possible on a speaker linked to a group."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = math

  L4_2 = L4_2.min

  L5_2 = A2_2

  L6_2 = 100

  L4_2 = L4_2(L5_2, L6_2)

  A2_2 = L4_2

  L4_2 = math

  L4_2 = L4_2.max

  L5_2 = A2_2

  L6_2 = 0

  L4_2 = L4_2(L5_2, L6_2)

  A2_2 = L4_2

  L4_2 = getSoundIds

  L5_2 = L3_2

  L4_2, L5_2 = L4_2(L5_2)

  if not L4_2 or not L5_2 then

    L6_2 = notifyPlayer

    L7_2 = A0_2

    L8_2 = locale

    L9_2 = "Play something first."

    L8_2 = L8_2(L9_2)

    L9_2 = "error"

    L6_2(L7_2, L8_2, L9_2)

    return

  end

  L6_2 = getSourceDataForSpeaker

  L7_2 = L3_2

  L6_2 = L6_2(L7_2)

  L7_2 = percent

  L8_2 = L3_2.maxVolume

  L9_2 = A2_2

  L7_2 = L7_2(L8_2, L9_2)

  L3_2.volume = L7_2

  L7_2 = L3_2.volume

  L6_2.volume = L7_2

  L7_2 = exports

  L7_2 = L7_2["rahe-audio"]

  L8_2 = L7_2

  L7_2 = L7_2.updateSoundSource

  L9_2 = L4_2

  L10_2 = L5_2

  L11_2 = L6_2

  L7_2(L8_2, L9_2, L10_2, L11_2)

  L7_2 = true

  return L7_2

end

setSpeakerVolume = L0_1

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L3_2 = groups

  L3_2 = L3_2[A1_2]

  if not L3_2 then

    return

  end

  L4_2 = math

  L4_2 = L4_2.min

  L5_2 = A2_2

  L6_2 = 100

  L4_2 = L4_2(L5_2, L6_2)

  A2_2 = L4_2

  L4_2 = math

  L4_2 = L4_2.max

  L5_2 = A2_2

  L6_2 = 0

  L4_2 = L4_2(L5_2, L6_2)

  A2_2 = L4_2

  L4_2 = {}

  L5_2 = pairs

  L6_2 = L3_2.speakerSources

  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)

  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do

    L11_2 = speakers

    L11_2 = L11_2[L9_2]

    if not L11_2 then

    else

      L12_2 = percent

      L13_2 = L11_2.maxVolume

      L14_2 = A2_2

      L12_2 = L12_2(L13_2, L14_2)

      L11_2.volume = L12_2

      L12_2 = L11_2.volume

      L4_2[L10_2] = L12_2

    end

  end

  L5_2 = exports

  L5_2 = L5_2["rahe-audio"]

  L6_2 = L5_2

  L5_2 = L5_2.updateSoundSourcesVolumes

  L7_2 = L3_2.soundId

  L8_2 = L4_2

  L5_2(L6_2, L7_2, L8_2)

  L5_2 = true

  return L5_2

end

setSpeakerGroupVolume = L0_1

L0_1 = {}

L0_1.all = true

L0_1.dmca = true

L0_1.nothing = true

L1_1 = {}

L2_1 = {}

L3_1 = {}

function L4_1(A0_2)

  local L1_2, L2_2, L3_2

  L1_2 = GetPlayerIdentifierByType

  L2_2 = A0_2

  L3_2 = "license"

  L1_2 = L1_2(L2_2, L3_2)

  if not L1_2 then

    L1_2 = GetPlayerIdentifierByType

    L2_2 = A0_2

    L3_2 = "license2"

    L1_2 = L1_2(L2_2, L3_2)

  end

  return L1_2

end

getAccountId = L4_1

L4_1 = CreateThread

function L5_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L0_2 = json

  L0_2 = L0_2.decode

  L1_2 = GetResourceKvpString

  L2_2 = "rahe-safety-preferences"

  L1_2 = L1_2(L2_2)

  if not L1_2 then

    L1_2 = "{}"

  end

  L0_2 = L0_2(L1_2)

  L1_1 = L0_2

  L0_2 = pairs

  L1_2 = GetPlayers

  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L1_2()

  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)

  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do

    L6_2 = getAccountId

    L7_2 = L5_2

    L6_2 = L6_2(L7_2)

    L7_2 = L1_1

    L7_2 = L7_2[L6_2]

    if not L7_2 then

      L7_2 = "all"

    end

    if "dmca" == L7_2 then

      L8_2 = L2_1

      L8_2[L5_2] = true

    end

    if "all" ~= L7_2 then

      L8_2 = TriggerClientEvent

      L9_2 = "rahe-speakers:client:setSafetyPreference"

      L10_2 = L5_2

      L11_2 = L7_2

      L8_2(L9_2, L10_2, L11_2)

    end

  end

end

L4_1(L5_1)

L4_1 = AddEventHandler

L5_1 = "playerJoining"

function L6_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L0_2 = source

  L1_2 = getAccountId

  L2_2 = L0_2

  L1_2 = L1_2(L2_2)

  L2_2 = L1_1

  L2_2 = L2_2[L1_2]

  if not L2_2 or "all" == L2_2 then

    return

  end

  L3_2 = false

  L4_2 = "dmca" == L2_2

  if L4_2 then

    L5_2 = L2_1

    L5_2[L0_2] = true

    L3_2 = L3_1

  end

  L5_2 = TriggerClientEvent

  L6_2 = "rahe-speakers:client:setSafetyPreference"

  L7_2 = L0_2

  L8_2 = L2_2

  L9_2 = L3_2

  L5_2(L6_2, L7_2, L8_2, L9_2)

end

L4_1(L5_1, L6_1)

function L4_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L2_2 = L0_1

  L2_2 = L2_2[A1_2]

  if not L2_2 then

    return

  end

  L2_2 = getAccountId

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  L3_2 = L1_1

  L3_2[L2_2] = A1_2

  L3_2 = false

  L4_2 = "dmca" == A1_2

  if L4_2 then

    L5_2 = L2_1

    L5_2[A0_2] = true

    L3_2 = L3_1

  end

  L5_2 = TriggerClientEvent

  L6_2 = "rahe-speakers:client:setSafetyPreference"

  L7_2 = A0_2

  L8_2 = A1_2

  L9_2 = L3_2

  L5_2(L6_2, L7_2, L8_2, L9_2)

  L5_2 = true

  return L5_2

end

setSafetyPreference = L4_1

function L4_1(A0_2)

  local L1_2, L2_2

  L1_2 = getAccountId

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  if not L1_2 then

    L2_2 = "all"

    return L2_2

  end

  L2_2 = L1_1

  L2_2 = L2_2[L1_2]

  if not L2_2 then

    L2_2 = "all"

  end

  return L2_2

end

getSafetyPreference = L4_1

L4_1 = AddEventHandler

L5_1 = "rahe-speakers:server:setSoundIdLicensedStatus"

function L6_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2

  if A1_2 then

    L2_2 = L3_1

    L2_2[A0_2] = A1_2

  else

    L2_2 = L3_1

    L2_2[A0_2] = nil

  end

  L2_2 = pairs

  L3_2 = L2_1

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    if L7_2 then

      L8_2 = TriggerClientEvent

      L9_2 = "rahe-speakers:client:setSoundIdLicensedStatus"

      L10_2 = L6_2

      L11_2 = A0_2

      L12_2 = A1_2

      L8_2(L9_2, L10_2, L11_2, L12_2)

    end

  end

end

L4_1(L5_1, L6_1)

L4_1 = AddEventHandler

L5_1 = "playerDropped"

function L6_1(A0_2)

  local L1_2, L2_2

  L1_2 = source

  L2_2 = L2_1

  L2_2[L1_2] = nil

end

L4_1(L5_1, L6_1)

L4_1 = AddEventHandler

L5_1 = "onResourceStop"

function L6_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = GetCurrentResourceName

  L1_2 = L1_2()

  if A0_2 ~= L1_2 then

    return

  end

  L1_2 = SetResourceKvp

  L2_2 = "rahe-safety-preferences"

  L3_2 = json

  L3_2 = L3_2.encode

  L4_2 = L1_1

  L3_2, L4_2 = L3_2(L4_2)

  L1_2(L2_2, L3_2, L4_2)

end

L4_1(L5_1, L6_1)

L4_1 = CreateThread

function L5_1()

  local L0_2, L1_2, L2_2, L3_2

  while true do

    L0_2 = Wait

    L1_2 = 300000

    L0_2(L1_2)

    L0_2 = SetResourceKvp

    L1_2 = "rahe-safety-preferences"

    L2_2 = json

    L2_2 = L2_2.encode

    L3_2 = L1_1

    L2_2, L3_2 = L2_2(L3_2)

    L0_2(L1_2, L2_2, L3_2)

  end

end

L4_1(L5_1)


           

           

           

           

           

           

           


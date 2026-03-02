           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:playMusic"

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2

  L2_2 = source

  L3_2 = speakersKilled

  if L3_2 then

    L3_2 = notifyPlayer

    L4_2 = L2_2

    L5_2 = "This action is currently disabled."

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  if not A1_2 then

    return

  end

  L3_2 = speakers

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    return

  end

  L4_2 = isActionPermitted

  L5_2 = L2_2

  L6_2 = PERMISSION_PLAY_MUSIC

  L7_2 = L3_2

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  if not L4_2 then

    return

  end

  L4_2 = isValidYouTubeUrl

  L5_2 = A1_2[1]

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L4_2 = notifyPlayer

    L5_2 = L2_2

    L6_2 = locale

    L7_2 = "Invalid Youtube URL."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = L3_2.groupId

  if L4_2 then

    L4_2 = notifyPlayer

    L5_2 = L2_2

    L6_2 = locale

    L7_2 = "This action isn't possible on a speaker linked to a group."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = L3_2.volume

  if not L4_2 then

    L4_2 = svConfig

    L4_2 = L4_2.defaultVolume

  end

  L5_2 = L3_2.range

  if not L5_2 then

    L5_2 = svConfig

    L5_2 = L5_2.defaultRange

  end

  L6_2 = getYouTubeIds

  L7_2 = A1_2[1]

  L6_2, L7_2, L8_2 = L6_2(L7_2)

  if not L8_2 then

    L9_2 = tonumber

    L10_2 = A1_2[2]

    L9_2 = L9_2(L10_2)

    L8_2 = L9_2

  end

  if not L6_2 then

    return

  end

  L9_2 = apiKeyCheck

  L10_2 = L2_2

  L9_2 = L9_2(L10_2)

  if L9_2 then

    return

  end

  L9_2 = playSong

  L10_2 = L3_2.id

  L11_2 = L6_2

  L12_2 = L4_2

  L13_2 = L5_2

  L14_2 = L8_2

  L15_2 = true

  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)

  L9_2 = createMusicHistory

  L10_2 = L2_2

  L11_2 = L6_2

  L12_2 = L7_2

  L13_2 = A1_2[1]

  L9_2(L10_2, L11_2, L12_2, L13_2)

  L9_2 = notifyPlayer

  L10_2 = L2_2

  L11_2 = locale

  L12_2 = "Song successfully played."

  L11_2 = L11_2(L12_2)

  L12_2 = "success"

  L9_2(L10_2, L11_2, L12_2)

  L9_2 = TriggerEvent

  L10_2 = "rahe-speakers:server:discordLog"

  L11_2 = L2_2

  L12_2 = A0_2

  L13_2 = "Song played"

  L14_2 = {}

  L15_2 = A1_2[1]

  L14_2.url = L15_2

  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)

  L3_2.playlistId = L7_2

  L3_2.nextPageToken = nil

  if not L7_2 then

    return

  end

  L9_2 = queueVideosToSpeaker

  L10_2 = L3_2.id

  L11_2 = L7_2

  L9_2(L10_2, L11_2)

end

L0_1(L1_1, L2_1)

function L0_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)

  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2

  if not A4_2 then

    A4_2 = 0

  end

  L6_2 = speakers

  L6_2 = L6_2[A0_2]

  if not L6_2 then

    return

  end

  L7_2 = L6_2.soundId

  if not L7_2 then

    L7_2 = exports

    L7_2 = L7_2["rahe-audio"]

    L8_2 = L7_2

    L7_2 = L7_2.createSound

    L7_2 = L7_2(L8_2)

    L6_2.soundId = L7_2

  end

  L7_2 = L6_2.sourceId

  if not L7_2 then

    L7_2 = exports

    L7_2 = L7_2["rahe-audio"]

    L8_2 = L7_2

    L7_2 = L7_2.addSoundSource

    L9_2 = L6_2.soundId

    L10_2 = A2_2

    L11_2 = A3_2

    L12_2 = getSourceDataForSpeaker

    L13_2 = L6_2

    L12_2, L13_2 = L12_2(L13_2)

    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)

    L6_2.sourceId = L7_2

  end

  if A2_2 then

    L6_2.volume = A2_2

  end

  if A3_2 then

    L6_2.range = A3_2

  end

  L6_2.playedFor = A4_2

  L6_2.paused = false

  L7_2 = L6_2.soundAdded

  if L7_2 then

    L7_2 = exports

    L7_2 = L7_2["rahe-audio"]

    L8_2 = L7_2

    L7_2 = L7_2.updateSoundUrl

    L9_2 = L6_2.soundId

    L10_2 = A1_2

    L11_2 = A4_2

    L7_2(L8_2, L9_2, L10_2, L11_2)

  else

    L7_2 = exports

    L7_2 = L7_2["rahe-audio"]

    L8_2 = L7_2

    L7_2 = L7_2.addSound

    L9_2 = L6_2.soundId

    L10_2 = A1_2

    L11_2 = A4_2

    L7_2(L8_2, L9_2, L10_2, L11_2)

    L6_2.soundAdded = true

  end

  L7_2 = attachVideoTitleAndDurationToObject

  L8_2 = L6_2

  L9_2 = A1_2

  L10_2 = L6_2.soundId

  L7_2(L8_2, L9_2, L10_2)

  if not A5_2 then

    L7_2 = L6_2.playlistId

    if L7_2 then

      L7_2 = L6_2.nextPageToken

      if L7_2 then

        L7_2 = queue

        L8_2 = L6_2.id

        L7_2 = L7_2[L8_2]

        if L7_2 then

          L7_2 = queue

          L8_2 = L6_2.id

          L7_2 = L7_2[L8_2]

          L7_2 = #L7_2

          if L7_2 <= 1 then

            L7_2 = queueVideosToSpeaker

            L8_2 = L6_2.id

            L9_2 = L6_2.playlistId

            L10_2 = L6_2.nextPageToken

            L7_2(L8_2, L9_2, L10_2)

          end

        end

      end

    end

  end

end

playSong = L0_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:pauseResume"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = source

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = isActionPermitted

  L4_2 = L1_2

  L5_2 = PERMISSION_PAUSE_RESUME

  L6_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L3_2 = L2_2.groupId

  if L3_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "This action isn't possible on a speaker linked to a group."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = L2_2.playedFor

  if L3_2 then

    L3_2 = L2_2.playedFor

    if 0 ~= L3_2 then

      goto lbl_40

    end

  end

  L3_2 = notifyPlayer

  L4_2 = L1_2

  L5_2 = locale

  L6_2 = "Play something first."

  L5_2 = L5_2(L6_2)

  L6_2 = "error"

  L3_2(L4_2, L5_2, L6_2)

  do return end

  ::lbl_40::

  L3_2 = L2_2.paused

  if L3_2 then

    L3_2 = exports

    L3_2 = L3_2["rahe-audio"]

    L4_2 = L3_2

    L3_2 = L3_2.resumeSound

    L5_2 = L2_2.soundId

    L3_2(L4_2, L5_2)

  else

    L3_2 = exports

    L3_2 = L3_2["rahe-audio"]

    L4_2 = L3_2

    L3_2 = L3_2.pauseSound

    L5_2 = L2_2.soundId

    L3_2(L4_2, L5_2)

  end

  L3_2 = L2_2.paused

  L3_2 = not L3_2

  L2_2.paused = L3_2

  L3_2 = notifyPlayer

  L4_2 = L1_2

  L5_2 = L2_2.paused

  if L5_2 then

    L5_2 = locale

    L6_2 = "Audio is now paused."

    L5_2 = L5_2(L6_2)

    if L5_2 then

      goto lbl_70

    end

  end

  L5_2 = locale

  L6_2 = "Audio is now resumed."

  L5_2 = L5_2(L6_2)

  ::lbl_70::

  L6_2 = "success"

  L3_2(L4_2, L5_2, L6_2)

  L3_2 = TriggerEvent

  L4_2 = "rahe-speakers:server:discordLog"

  L5_2 = L1_2

  L6_2 = A0_2

  L7_2 = "Pause/resume clicked"

  L8_2 = {}

  L9_2 = L2_2.paused

  L8_2.paused = L9_2

  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:changeVolumeRange"

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2

  L2_2 = source

  if not A1_2 then

    return

  end

  L3_2 = speakers

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    return

  end

  L4_2 = isActionPermitted

  L5_2 = L2_2

  L6_2 = PERMISSION_VOLUME_RANGE

  L7_2 = L3_2

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  if not L4_2 then

    return

  end

  L4_2 = L3_2.soundId

  if not L4_2 then

    L4_2 = L3_2.groupId

    if not L4_2 then

      L4_2 = notifyPlayer

      L5_2 = L2_2

      L6_2 = locale

      L7_2 = "Play something first."

      L6_2 = L6_2(L7_2)

      L7_2 = "error"

      L4_2(L5_2, L6_2, L7_2)

      return

    end

  end

  L4_2 = getSoundIds

  L5_2 = L3_2

  L4_2, L5_2 = L4_2(L5_2)

  if not L4_2 or not L5_2 then

    L6_2 = notifyPlayer

    L7_2 = L2_2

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

  L7_2 = math

  L7_2 = L7_2.min

  L8_2 = L3_2.maxVolume

  L9_2 = A1_2[1]

  L7_2 = L7_2(L8_2, L9_2)

  L3_2.volume = L7_2

  L7_2 = math

  L7_2 = L7_2.min

  L8_2 = L3_2.maxRange

  L9_2 = A1_2[2]

  L7_2 = L7_2(L8_2, L9_2)

  L3_2.range = L7_2

  L7_2 = L3_2.volume

  L6_2.volume = L7_2

  L7_2 = L3_2.range

  L6_2.range = L7_2

  L7_2 = exports

  L7_2 = L7_2["rahe-audio"]

  L8_2 = L7_2

  L7_2 = L7_2.updateSoundSource

  L9_2 = L4_2

  L10_2 = L5_2

  L11_2 = L6_2

  L7_2(L8_2, L9_2, L10_2, L11_2)

  L7_2 = notifyPlayer

  L8_2 = L2_2

  L9_2 = locale

  L10_2 = "Volume and range successfully changed."

  L9_2 = L9_2(L10_2)

  L10_2 = "success"

  L7_2(L8_2, L9_2, L10_2)

  L7_2 = L3_2.permanent

  if L7_2 then

    L7_2 = MySQL

    L7_2 = L7_2.update

    L8_2 = "UPDATE ra_speakers SET `volume` = ?, `range` = ? WHERE `uuid` = ?"

    L9_2 = {}

    L10_2 = L3_2.volume

    L11_2 = L3_2.range

    L12_2 = L3_2.id

    L9_2[1] = L10_2

    L9_2[2] = L11_2

    L9_2[3] = L12_2

    L7_2(L8_2, L9_2)

  end

  L7_2 = TriggerEvent

  L8_2 = "rahe-speakers:server:discordLog"

  L9_2 = L2_2

  L10_2 = A0_2

  L11_2 = "Volume/range changed"

  L12_2 = {}

  L13_2 = L3_2.volume

  L12_2.volume = L13_2

  L13_2 = L3_2.range

  L12_2.range = L13_2

  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)

end

L0_1(L1_1, L2_1)

L0_1 = lib

L0_1 = L0_1.callback

L0_1 = L0_1.register

L1_1 = "rahe-speakers:server:getInteractionData"

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2

  L2_2 = speakers

  L2_2 = L2_2[A1_2]

  if not L2_2 then

    L3_2 = false

    return L3_2

  end

  L3_2 = hasSpeakerPermissions

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    L3_2 = false

    return L3_2

  end

  L3_2 = hasAdminPermissions

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  L4_2 = getPlayerIdentifier

  L5_2 = A0_2

  L4_2 = L4_2(L5_2)

  L5_2 = L2_2.identifier

  L5_2 = L5_2 == L4_2

  if not L3_2 then

    L6_2 = L2_2.public

    if not L6_2 and not L5_2 then

      L6_2 = false

      return L6_2

    end

  end

  L6_2 = lib

  L6_2 = L6_2.table

  L6_2 = L6_2.clone

  L7_2 = L2_2.permissions

  L6_2 = L6_2(L7_2)

  L7_2 = {}

  L8_2 = pairs

  L9_2 = L6_2

  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)

  for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do

    if not L3_2 and not L5_2 then

      L14_2 = L2_2.public

      if not L14_2 then

        goto lbl_58

      end

      L14_2 = isPublicPermission

      L15_2 = L12_2

      L14_2 = L14_2(L15_2)

      if not L14_2 then

        goto lbl_58

      end

    end

    L7_2[L12_2] = true

    ::lbl_58::

  end

  L8_2 = {}

  L9_2 = L2_2.name

  L8_2.name = L9_2

  L9_2 = L2_2.range

  L8_2.range = L9_2

  L9_2 = L2_2.volume

  L8_2.volume = L9_2

  L9_2 = L2_2.public

  L8_2.public = L9_2

  L9_2 = L2_2.groupId

  L8_2.groupId = L9_2

  L9_2 = L2_2.maxRange

  L8_2.maxRange = L9_2

  L9_2 = L2_2.maxVolume

  L8_2.maxVolume = L9_2

  L9_2 = L2_2.permanent

  L8_2.permanent = L9_2

  L8_2.permissions = L7_2

  L9_2 = L2_2.filters

  L8_2.filters = L9_2

  L9_2 = L2_2.allowedFilters

  if not L9_2 then

    L9_2 = {}

  end

  L8_2.allowedFilters = L9_2

  if L3_2 or L5_2 then

    L8_2.allowAll = true

  end

  L9_2 = true

  L10_2 = L8_2

  return L9_2, L10_2

end

L0_1(L1_1, L2_1)


           

           

           

           

           

           

           


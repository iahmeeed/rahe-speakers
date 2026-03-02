           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1

L0_1 = {}

groups = L0_1

L0_1 = {}

function L1_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = groups

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.connectCode

    if L7_2 == A0_2 then

      return L6_2

    end

  end

end

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:addToGroup"

function L4_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L2_2 = source

  L3_2 = speakers

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    return

  end

  L4_2 = isActionPermitted

  L5_2 = L2_2

  L6_2 = PERMISSION_ADD_GROUP

  L7_2 = L3_2

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  if not L4_2 then

    return

  end

  L4_2 = L1_1

  L5_2 = A1_2[1]

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L5_2 = notifyPlayer

    L6_2 = L2_2

    L7_2 = locale

    L8_2 = "Group not found."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = addSpeakerToGroup

  L6_2 = L2_2

  L7_2 = A0_2

  L8_2 = L4_2.id

  L5_2(L6_2, L7_2, L8_2)

  L5_2 = notifyPlayer

  L6_2 = L2_2

  L7_2 = locale

  L8_2 = "Speaker is now connected to a group %s."

  L9_2 = L4_2.name

  L7_2 = L7_2(L8_2, L9_2)

  L8_2 = "success"

  L5_2(L6_2, L7_2, L8_2)

  L5_2 = shConfig

  L5_2 = L5_2.useTargeting

  if L5_2 then

    L5_2 = updatePointData

    L6_2 = A0_2

    L5_2(L6_2)

  end

end

L2_1(L3_1, L4_1)

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:removeFromGroup"

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  L1_2 = source

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = isActionPermitted

  L4_2 = L1_2

  L5_2 = PERMISSION_ADD_GROUP

  L6_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L3_2 = removeSpeakerFromGroup

  L4_2 = L1_2

  L5_2 = A0_2

  L3_2(L4_2, L5_2)

  L3_2 = notifyPlayer

  L4_2 = L1_2

  L5_2 = locale

  L6_2 = "Speaker disconnected."

  L5_2 = L5_2(L6_2)

  L6_2 = "success"

  L3_2(L4_2, L5_2, L6_2)

  L3_2 = shConfig

  L3_2 = L3_2.useTargeting

  if L3_2 then

    L3_2 = updatePointData

    L4_2 = A0_2

    L3_2(L4_2)

  end

end

L2_1(L3_1, L4_1)

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:playSoundGroup"

function L4_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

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

  L3_2 = groups

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    return

  end

  L4_2 = getPlayerIdentifier

  L5_2 = L2_2

  L4_2 = L4_2(L5_2)

  L5_2 = isValidYouTubeUrl

  L6_2 = A1_2[1]

  L5_2 = L5_2(L6_2)

  if not L5_2 then

    L5_2 = notifyPlayer

    L6_2 = L2_2

    L7_2 = locale

    L8_2 = "Invalid Youtube URL."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = getYouTubeIds

  L6_2 = A1_2[1]

  L5_2, L6_2, L7_2 = L5_2(L6_2)

  if not L7_2 then

    L8_2 = tonumber

    L9_2 = A1_2[2]

    L8_2 = L8_2(L9_2)

    L7_2 = L8_2

  end

  if not L5_2 then

    return

  end

  L8_2 = apiKeyCheck

  L9_2 = L2_2

  L8_2 = L8_2(L9_2)

  if L8_2 then

    return

  end

  L8_2 = playGroupSong

  L9_2 = L3_2

  L10_2 = L5_2

  L11_2 = L7_2

  L12_2 = true

  L8_2(L9_2, L10_2, L11_2, L12_2)

  L8_2 = notifyPlayer

  L9_2 = L2_2

  L10_2 = locale

  L11_2 = "Song successfully played."

  L10_2 = L10_2(L11_2)

  L11_2 = "success"

  L8_2(L9_2, L10_2, L11_2)

  L8_2 = createMusicHistory

  L9_2 = L2_2

  L10_2 = L5_2

  L11_2 = L6_2

  L12_2 = A1_2[1]

  L8_2(L9_2, L10_2, L11_2, L12_2)

  L8_2 = TriggerEvent

  L9_2 = "rahe-speakers:server:discordLog"

  L10_2 = L2_2

  L11_2 = A0_2

  L12_2 = "Song played (group)"

  L13_2 = {}

  L14_2 = A1_2[1]

  L13_2.url = L14_2

  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)

  L3_2.playlistId = L6_2

  L3_2.nextPageToken = nil

  if not L6_2 then

    return

  end

  L8_2 = queueVideosToGroup

  L9_2 = L3_2.id

  L10_2 = L6_2

  L8_2(L9_2, L10_2)

end

L2_1(L3_1, L4_1)

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:pauseResumeGroup"

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = source

  L2_2 = groups

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = L2_2.soundAdded

  if not L3_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "Play something first."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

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

      goto lbl_48

    end

  end

  L5_2 = locale

  L6_2 = "Audio is now resumed."

  L5_2 = L5_2(L6_2)

  ::lbl_48::

  L6_2 = "success"

  L3_2(L4_2, L5_2, L6_2)

  L3_2 = TriggerEvent

  L4_2 = "rahe-speakers:server:discordLog"

  L5_2 = L1_2

  L6_2 = A0_2

  L7_2 = "Pause/resume clicked (group)"

  L8_2 = {}

  L9_2 = L2_2.paused

  L8_2.paused = L9_2

  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)

end

L2_1(L3_1, L4_1)

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:createSpeakerGroup"

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2

  L1_2 = source

  L2_2 = A0_2[1]

  if L2_2 then

    L2_2 = A0_2[2]

    if L2_2 then

      L2_2 = A0_2[3]

      if L2_2 then

        goto lbl_12

      end

    end

  end

  do return end

  ::lbl_12::

  L2_2 = A0_2[1]

  L3_2 = A0_2[2]

  L4_2 = A0_2[3]

  L5_2 = canSpeakerGroupBeCreated

  L6_2 = L3_2

  L7_2 = L4_2

  L5_2 = L5_2(L6_2, L7_2)

  if not L5_2 then

    L5_2 = notifyPlayer

    L6_2 = L1_2

    L7_2 = locale

    L8_2 = "This connect code or access code can't be used."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = getPlayerIdentifier

  L6_2 = L1_2

  L5_2 = L5_2(L6_2)

  L6_2 = createSpeakerGroup

  L7_2 = L5_2

  L8_2 = L2_2

  L9_2 = L3_2

  L10_2 = L4_2

  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)

  L7_2 = L0_1

  L8_2 = L6_2.id

  L7_2[L5_2] = L8_2

  L7_2 = notifyPlayer

  L8_2 = L1_2

  L9_2 = locale

  L10_2 = "New speaker group created."

  L9_2 = L9_2(L10_2)

  L10_2 = "success"

  L7_2(L8_2, L9_2, L10_2)

  L7_2 = openSpeakerGroupMenu

  L8_2 = L1_2

  L7_2(L8_2)

  L7_2 = TriggerEvent

  L8_2 = "rahe-speakers:server:discordLog"

  L9_2 = L1_2

  L10_2 = L6_2.id

  L11_2 = "Speaker group created"

  L12_2 = {}

  L12_2.name = L2_2

  L12_2.connectCode = L3_2

  L12_2.accessCode = L4_2

  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)

end

L2_1(L3_1, L4_1)

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:accessSpeakerGroup"

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L1_2 = source

  if not A0_2 then

    return

  end

  L2_2 = getSpeakerGroupByAccessCode

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "Group not found."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = getPlayerIdentifier

  L4_2 = L1_2

  L3_2 = L3_2(L4_2)

  L4_2 = L0_1

  L5_2 = L2_2.id

  L4_2[L3_2] = L5_2

  L4_2 = notifyPlayer

  L5_2 = L1_2

  L6_2 = locale

  L7_2 = "Connected successfully."

  L6_2 = L6_2(L7_2)

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

  L4_2 = openSpeakerGroupMenu

  L5_2 = L1_2

  L4_2(L5_2)

  L4_2 = TriggerEvent

  L5_2 = "rahe-speakers:server:discordLog"

  L6_2 = L1_2

  L7_2 = L2_2.id

  L8_2 = "Speaker group accessed"

  L4_2(L5_2, L6_2, L7_2, L8_2)

end

L2_1(L3_1, L4_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)

  local L4_2, L5_2, L6_2, L7_2, L8_2

  if not A2_2 then

    A2_2 = 0

  end

  A0_2.playedFor = A2_2

  A0_2.paused = false

  L4_2 = A0_2.soundAdded

  if L4_2 then

    L4_2 = exports

    L4_2 = L4_2["rahe-audio"]

    L5_2 = L4_2

    L4_2 = L4_2.updateSoundUrl

    L6_2 = A0_2.soundId

    L7_2 = A1_2

    L8_2 = A2_2

    L4_2(L5_2, L6_2, L7_2, L8_2)

  else

    L4_2 = exports

    L4_2 = L4_2["rahe-audio"]

    L5_2 = L4_2

    L4_2 = L4_2.addSound

    L6_2 = A0_2.soundId

    L7_2 = A1_2

    L8_2 = A2_2

    L4_2(L5_2, L6_2, L7_2, L8_2)

    A0_2.soundAdded = true

  end

  L4_2 = attachVideoTitleAndDurationToObject

  L5_2 = A0_2

  L6_2 = A1_2

  L7_2 = A0_2.soundId

  L4_2(L5_2, L6_2, L7_2)

  if not A3_2 then

    L4_2 = A0_2.playlistId

    if L4_2 then

      L4_2 = A0_2.nextPageToken

      if L4_2 then

        L4_2 = groupQueue

        L5_2 = A0_2.id

        L4_2 = L4_2[L5_2]

        if L4_2 then

          L4_2 = groupQueue

          L5_2 = A0_2.id

          L4_2 = L4_2[L5_2]

          L4_2 = #L4_2

          if L4_2 <= 1 then

            L4_2 = queueVideosToGroup

            L5_2 = A0_2.id

            L6_2 = A0_2.playlistId

            L7_2 = A0_2.nextPageToken

            L4_2(L5_2, L6_2, L7_2)

          end

        end

      end

    end

  end

end

playGroupSong = L2_1

function L2_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2

  L3_2 = groups

  L3_2 = L3_2[A2_2]

  if not L3_2 then

    L4_2 = notifyPlayer

    L5_2 = A0_2

    L6_2 = locale

    L7_2 = "Group not found."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    L4_2 = print

    L5_2 = "failed addSpeakerToGroup no group"

    L6_2 = A1_2

    L7_2 = A2_2

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = speakers

  L4_2 = L4_2[A1_2]

  if not L4_2 then

    L5_2 = print

    L6_2 = "failed addSpeakerToGroup no speaker"

    L7_2 = A1_2

    L8_2 = A2_2

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = L4_2.groupId

  if L5_2 then

    L5_2 = notifyPlayer

    L6_2 = A0_2

    L7_2 = locale

    L8_2 = "This action isn't possible on a speaker linked to a group."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    L5_2 = print

    L6_2 = "failed addSpeakerToGroup - speaker already in group"

    L7_2 = A1_2

    L8_2 = A2_2

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = L4_2.soundId

  if L5_2 then

    L5_2 = L4_2.soundAdded

    if L5_2 then

      L5_2 = L4_2.paused

      if not L5_2 then

        L5_2 = exports

        L5_2 = L5_2["rahe-audio"]

        L6_2 = L5_2

        L5_2 = L5_2.pauseSound

        L7_2 = L4_2.soundId

        L5_2(L6_2, L7_2)

        L4_2.paused = true

      end

    end

  end

  L4_2.groupId = A2_2

  L5_2 = exports

  L5_2 = L5_2["rahe-audio"]

  L6_2 = L5_2

  L5_2 = L5_2.addSoundSource

  L7_2 = L3_2.soundId

  L8_2 = L4_2.volume

  L9_2 = L4_2.range

  L10_2 = getSourceDataForSpeaker

  L11_2 = L4_2

  L10_2, L11_2, L12_2 = L10_2(L11_2)

  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)

  L6_2 = L3_2.speakerSources

  L6_2[A1_2] = L5_2

  L6_2 = L4_2.permanent

  if L6_2 then

    L6_2 = MySQL

    L6_2 = L6_2.update

    L7_2 = "UPDATE ra_speakers SET group_id = ? WHERE uuid = ?"

    L8_2 = {}

    L9_2 = L4_2.groupId

    L10_2 = A1_2

    L8_2[1] = L9_2

    L8_2[2] = L10_2

    L6_2(L7_2, L8_2)

  end

  L6_2 = TriggerEvent

  L7_2 = "rahe-speakers:server:discordLog"

  L8_2 = A0_2

  L9_2 = A1_2

  L10_2 = "Speaker connected to a group"

  L11_2 = {}

  L12_2 = L4_2.groupId

  L11_2.groupId = L12_2

  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)

  return A2_2

end

addSpeakerToGroup = L2_1

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L2_2 = speakers

  L2_2 = L2_2[A1_2]

  if not L2_2 then

    L3_2 = print

    L4_2 = "failed removeSpeakerFromGroup no speaker"

    L5_2 = A1_2

    L3_2(L4_2, L5_2)

    return

  end

  L3_2 = L2_2.groupId

  if not L3_2 then

    L3_2 = notifyPlayer

    L4_2 = A0_2

    L5_2 = locale

    L6_2 = "This action is possible only on a speaker linked to a group."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    L3_2 = print

    L4_2 = "failed removeSpeakerFromGroup - speaker not in group"

    L5_2 = A1_2

    L6_2 = groupId

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = L2_2.groupId

  L4_2 = groups

  L4_2 = L4_2[L3_2]

  if not L4_2 then

    L5_2 = notifyPlayer

    L6_2 = A0_2

    L7_2 = locale

    L8_2 = "Group not found."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    L5_2 = print

    L6_2 = "failed removeSpeakerFromGroup no group"

    L7_2 = A1_2

    L8_2 = L3_2

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = L4_2.speakerSources

  L5_2 = L5_2[A1_2]

  if not L5_2 then

    L5_2 = print

    L6_2 = "failed removeSpeakerFromGroup no source id"

    L7_2 = A1_2

    L8_2 = L3_2

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = exports

  L5_2 = L5_2["rahe-audio"]

  L6_2 = L5_2

  L5_2 = L5_2.removeSoundSource

  L7_2 = L4_2.soundId

  L8_2 = L4_2.speakerSources

  L8_2 = L8_2[A1_2]

  L5_2(L6_2, L7_2, L8_2)

  L2_2.groupId = nil

  L5_2 = L4_2.speakerSources

  L5_2[A1_2] = nil

  L5_2 = L2_2.permanent

  if L5_2 then

    L5_2 = MySQL

    L5_2 = L5_2.update

    L6_2 = "UPDATE ra_speakers SET group_id = NULL WHERE uuid = ?"

    L7_2 = {}

    L8_2 = A1_2

    L7_2[1] = L8_2

    L5_2(L6_2, L7_2)

  end

  L5_2 = TriggerEvent

  L6_2 = "rahe-speakers:server:discordLog"

  L7_2 = A0_2

  L8_2 = A1_2

  L9_2 = "Speaker disconnected from a group"

  L10_2 = {}

  L10_2.groupId = L3_2

  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)

end

removeSpeakerFromGroup = L2_1

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = MySQL

  L2_2 = L2_2.single

  L2_2 = L2_2.await

  L3_2 = "SELECT id FROM ra_speaker_groups WHERE connect_code = ? OR access_code = ?"

  L4_2 = {}

  L5_2 = A0_2

  L6_2 = A1_2

  L4_2[1] = L5_2

  L4_2[2] = L6_2

  L2_2 = L2_2(L3_2, L4_2)

  L2_2 = nil == L2_2

  return L2_2

end

canSpeakerGroupBeCreated = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2)

  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L4_2 = MySQL

  L4_2 = L4_2.insert

  L4_2 = L4_2.await

  L5_2 = "INSERT INTO ra_speaker_groups (name, connect_code, access_code, player_identifier) VALUES (?, ?, ?, ?)"

  L6_2 = {}

  L7_2 = A1_2

  L8_2 = A2_2

  L9_2 = A3_2

  L10_2 = A0_2

  L6_2[1] = L7_2

  L6_2[2] = L8_2

  L6_2[3] = L9_2

  L6_2[4] = L10_2

  L4_2 = L4_2(L5_2, L6_2)

  L5_2 = groups

  L6_2 = {}

  L6_2.id = L4_2

  L6_2.name = A1_2

  L6_2.connectCode = A2_2

  L6_2.accessCode = A3_2

  L6_2.identifier = A0_2

  L7_2 = exports

  L7_2 = L7_2["rahe-audio"]

  L8_2 = L7_2

  L7_2 = L7_2.createSound

  L7_2 = L7_2(L8_2)

  L6_2.soundId = L7_2

  L7_2 = {}

  L6_2.speakerSources = L7_2

  L5_2[L4_2] = L6_2

  L5_2 = groups

  L5_2 = L5_2[L4_2]

  return L5_2

end

createSpeakerGroup = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = groups

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.identifier

    if L7_2 == A0_2 then

      return L6_2

    end

  end

end

getPlayerSpeakerGroup = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L1_2 = getPlayerIdentifier

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  L2_2 = L0_1

  L2_2 = L2_2[L1_2]

  L3_2 = groups

  L4_2 = L2_2 or L4_2

  if not L2_2 then

    L4_2 = "x"

  end

  L3_2 = L3_2[L4_2]

  L4_2 = {}

  if L3_2 then

    L5_2 = pairs

    L6_2 = speakers

    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)

    for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do

      L11_2 = L10_2.groupId

      L12_2 = L3_2.id

      if L11_2 == L12_2 then

        L11_2 = table

        L11_2 = L11_2.insert

        L12_2 = L4_2

        L13_2 = {}

        L14_2 = L10_2.id

        L13_2.id = L14_2

        L14_2 = L10_2.name

        L13_2.name = L14_2

        L14_2 = L10_2.range

        L13_2.range = L14_2

        L14_2 = L10_2.volume

        L13_2.volume = L14_2

        L14_2 = L10_2.maxRange

        L13_2.maxRange = L14_2

        L14_2 = L10_2.maxVolume

        L13_2.maxVolume = L14_2

        L11_2(L12_2, L13_2)

      end

    end

  end

  L5_2 = TriggerClientEvent

  L6_2 = "rahe-speakers:client:speakerGroupMenu"

  L7_2 = A0_2

  L8_2 = L3_2

  L9_2 = L4_2

  L5_2(L6_2, L7_2, L8_2, L9_2)

end

openSpeakerGroupMenu = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = groups

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.accessCode

    if L7_2 == A0_2 then

      return L6_2

    end

  end

end

getSpeakerGroupByAccessCode = L2_1

function L2_1(A0_2)

  local L1_2, L2_2

  L1_2 = L0_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L2_2 = groups

  L2_2 = L2_2[L1_2]

  return L2_2

end

getPlayerAccessedSpeakerGroup = L2_1


           

           

           

           

           

           

           


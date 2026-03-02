           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1

L0_1 = {}

L1_1 = "https://www.youtube.com/watch?v=x7ES7ueI7p0"

L2_1 = CreateThread

function L3_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L0_2 = {}

  L1_2 = {}

  L2_2 = locale

  L3_2 = "Play music"

  L2_2 = L2_2(L3_2)

  L1_2.title = L2_2

  L2_2 = locale

  L3_2 = "Youtube videos and playlists supported."

  L2_2 = L2_2(L3_2)

  L1_2.description = L2_2

  L1_2.icon = "play"

  L1_2.key = "playMusic"

  L1_2.disableOnGroup = true

  function L2_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3

    L1_3 = lib

    L1_3 = L1_3.inputDialog

    L2_3 = locale

    L3_3 = "Play music"

    L2_3 = L2_3(L3_3)

    L3_3 = {}

    L4_3 = {}

    L4_3.type = "input"

    L5_3 = locale

    L6_3 = "Youtube URL"

    L5_3 = L5_3(L6_3)

    L4_3.label = L5_3

    L5_3 = locale

    L6_3 = "Youtube videos and playlists supported."

    L5_3 = L5_3(L6_3)

    L4_3.description = L5_3

    L4_3.required = true

    L4_3.icon = "music"

    L4_3.min = 30

    L4_3.max = 130

    L5_3 = {}

    L5_3.type = "number"

    L6_3 = locale

    L7_3 = "Timestamp"

    L6_3 = L6_3(L7_3)

    L5_3.label = L6_3

    L6_3 = locale

    L7_3 = "Skip time in seconds. URL overrides this."

    L6_3 = L6_3(L7_3)

    L5_3.description = L6_3

    L5_3.required = true

    L5_3.icon = "clock"

    L5_3.default = 0

    L5_3.min = 0

    L5_3.max = 1000

    L3_3[1] = L4_3

    L3_3[2] = L5_3

    L1_3 = L1_3(L2_3, L3_3)

    if not L1_3 then

      return

    end

    L2_3 = TriggerServerEvent

    L3_3 = "rahe-speakers:server:playMusic"

    L4_3 = A0_3.speakerId

    L5_3 = L1_3

    L2_3(L3_3, L4_3, L5_3)

  end

  L1_2.onSelect = L2_2

  L2_2 = {}

  L3_2 = locale

  L4_2 = "Queue music"

  L3_2 = L3_2(L4_2)

  L2_2.title = L3_2

  L3_2 = locale

  L4_2 = "Add a song to the queue."

  L3_2 = L3_2(L4_2)

  L2_2.description = L3_2

  L2_2.icon = "list-ol"

  L2_2.key = "useQueue"

  L2_2.disableOnGroup = true

  function L3_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3

    L1_3 = lib

    L1_3 = L1_3.inputDialog

    L2_3 = locale

    L3_3 = "Queue music"

    L2_3 = L2_3(L3_3)

    L3_3 = {}

    L4_3 = {}

    L4_3.type = "input"

    L5_3 = locale

    L6_3 = "Youtube URL"

    L5_3 = L5_3(L6_3)

    L4_3.label = L5_3

    L5_3 = locale

    L6_3 = "Youtube videos and playlists supported."

    L5_3 = L5_3(L6_3)

    L4_3.description = L5_3

    L4_3.required = true

    L4_3.icon = "music"

    L4_3.min = 30

    L4_3.max = 130

    L3_3[1] = L4_3

    L1_3 = L1_3(L2_3, L3_3)

    if not L1_3 then

      return

    end

    L2_3 = TriggerServerEvent

    L3_3 = "rahe-speakers:server:addToQueue"

    L4_3 = A0_3.speakerId

    L5_3 = L1_3

    L2_3(L3_3, L4_3, L5_3)

  end

  L2_2.onSelect = L3_2

  L3_2 = {}

  L4_2 = locale

  L5_2 = "Next song"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L4_2 = locale

  L5_2 = "Play the next song in the queue."

  L4_2 = L4_2(L5_2)

  L3_2.description = L4_2

  L3_2.icon = "forward"

  L3_2.key = "useQueue"

  L3_2.disableOnGroup = true

  function L4_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:nextQueuedSong"

    L3_3 = A0_3.speakerId

    L4_3 = input

    L1_3(L2_3, L3_3, L4_3)

  end

  L3_2.onSelect = L4_2

  L4_2 = {}

  L5_2 = locale

  L6_2 = "Pause/resume music"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L5_2 = locale

  L6_2 = "Pause or resume the current song."

  L5_2 = L5_2(L6_2)

  L4_2.description = L5_2

  L4_2.icon = "pause"

  L4_2.key = "pauseResume"

  L4_2.disableOnGroup = true

  function L5_2(A0_3)

    local L1_3, L2_3, L3_3

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:pauseResume"

    L3_3 = A0_3.speakerId

    L1_3(L2_3, L3_3)

  end

  L4_2.onSelect = L5_2

  L5_2 = {}

  L6_2 = locale

  L7_2 = "Change volume/range"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L6_2 = locale

  L7_2 = "Adjust music volume or range."

  L6_2 = L6_2(L7_2)

  L5_2.description = L6_2

  L5_2.icon = "volume-up"

  L5_2.key = "volumeRange"

  function L6_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3

    L1_3 = lib

    L1_3 = L1_3.inputDialog

    L2_3 = locale

    L3_3 = "Change volume/range"

    L2_3 = L2_3(L3_3)

    L3_3 = {}

    L4_3 = {}

    L4_3.type = "number"

    L5_3 = locale

    L6_3 = "Volume (0.10-%s)"

    L7_3 = A0_3.maxVolume

    L5_3 = L5_3(L6_3, L7_3)

    L4_3.label = L5_3

    L4_3.icon = "volume-high"

    L5_3 = A0_3.volume

    L4_3.default = L5_3

    L4_3.step = 0.1

    L4_3.precision = 2

    L4_3.min = 0.1

    L5_3 = A0_3.maxVolume

    L4_3.max = L5_3

    L4_3.required = true

    L5_3 = {}

    L5_3.type = "number"

    L6_3 = locale

    L7_3 = "Music range (1.0-%s)"

    L8_3 = A0_3.maxRange

    L6_3 = L6_3(L7_3, L8_3)

    L5_3.label = L6_3

    L5_3.icon = "radio"

    L6_3 = A0_3.range

    L5_3.default = L6_3

    L5_3.min = 0.1

    L6_3 = A0_3.maxRange

    L5_3.max = L6_3

    L5_3.precision = 1

    L5_3.required = true

    L3_3[1] = L4_3

    L3_3[2] = L5_3

    L1_3 = L1_3(L2_3, L3_3)

    if not L1_3 then

      return

    end

    L2_3 = TriggerServerEvent

    L3_3 = "rahe-speakers:server:changeVolumeRange"

    L4_3 = A0_3.speakerId

    L5_3 = L1_3

    L2_3(L3_3, L4_3, L5_3)

  end

  L5_2.onSelect = L6_2

  L6_2 = {}

  L7_2 = locale

  L8_2 = "Hold speaker"

  L7_2 = L7_2(L8_2)

  L6_2.title = L7_2

  L7_2 = locale

  L8_2 = "Carry the speaker around."

  L7_2 = L7_2(L8_2)

  L6_2.description = L7_2

  L6_2.icon = "hand-paper"

  L6_2.key = "carry"

  function L7_2(A0_3)

    local L1_3, L2_3, L3_3

    L1_3 = hideTextUI

    L1_3()

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:carrySpeaker"

    L3_3 = A0_3.speakerId

    L1_3(L2_3, L3_3)

  end

  L6_2.onSelect = L7_2

  L7_2 = {}

  L8_2 = locale

  L9_2 = "Store speaker"

  L8_2 = L8_2(L9_2)

  L7_2.title = L8_2

  L8_2 = locale

  L9_2 = "Stash the speaker away."

  L8_2 = L8_2(L9_2)

  L7_2.description = L8_2

  L7_2.icon = "trash"

  L7_2.key = "store"

  L7_2.disableOnGroup = true

  function L8_2(A0_3)

    local L1_3, L2_3, L3_3

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:removeSpeaker"

    L3_3 = A0_3.speakerId

    L1_3(L2_3, L3_3)

  end

  L7_2.onSelect = L8_2

  L8_2 = {}

  L9_2 = locale

  L10_2 = "Other"

  L9_2 = L9_2(L10_2)

  L8_2.title = L9_2

  L9_2 = locale

  L10_2 = "Manage queue, history, other."

  L9_2 = L9_2(L10_2)

  L8_2.description = L9_2

  L8_2.icon = "cog"

  L8_2.key = "settings"

  L8_2.event = "rahe-speakers:client:speakerSettings"

  L0_2[1] = L1_2

  L0_2[2] = L2_2

  L0_2[3] = L3_2

  L0_2[4] = L4_2

  L0_2[5] = L5_2

  L0_2[6] = L6_2

  L0_2[7] = L7_2

  L0_2[8] = L8_2

  L0_1 = L0_2

end

L2_1(L3_1)

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2

  L1_2 = lib

  L1_2 = L1_2.callback

  L1_2 = L1_2.await

  L2_2 = "rahe-speakers:server:getInteractionData"

  L3_2 = nil

  L4_2 = A0_2

  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)

  if not L1_2 then

    L3_2 = notifyPlayer

    L4_2 = locale

    L5_2 = "You don't have the necessary permissions."

    L4_2 = L4_2(L5_2)

    L5_2 = "error"

    L3_2(L4_2, L5_2)

    return

  end

  L3_2 = {}

  L4_2 = locale

  L5_2 = "Not allowed on this speaker type."

  L4_2 = L4_2(L5_2)

  L5_2 = ipairs

  L6_2 = L0_1

  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)

  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do

    L11_2 = L10_2.skipOnGroup

    if L11_2 then

      L11_2 = L2_2.groupId

      if L11_2 then

    end

    else

      L11_2 = L10_2.requireGroup

      if L11_2 then

        L11_2 = L2_2.groupId

        if not L11_2 then

      end

      else

        L11_2 = L2_2.permissions

        L12_2 = L10_2.key

        L11_2 = L11_2[L12_2]

        L11_2 = not L11_2

        if L11_2 then

        else

          L12_2 = {}

          L13_2 = L10_2.title

          L12_2.title = L13_2

          L13_2 = L2_2.permissions

          L14_2 = L10_2.key

          L13_2 = L13_2[L14_2]

          if L13_2 then

            L13_2 = L10_2.description

            if L13_2 then

              goto lbl_60

            end

          end

          L13_2 = L4_2

          ::lbl_60::

          L12_2.description = L13_2

          L13_2 = L10_2.icon

          L12_2.icon = L13_2

          L13_2 = L2_2.permissions

          L14_2 = L10_2.key

          L13_2 = L13_2[L14_2]

          L13_2 = not L13_2

          L12_2.disabled = L13_2

          L13_2 = {}

          L13_2.speakerId = A0_2

          L14_2 = L2_2.volume

          L13_2.volume = L14_2

          L14_2 = L2_2.range

          L13_2.range = L14_2

          L14_2 = L2_2.maxRange

          L13_2.maxRange = L14_2

          L14_2 = L2_2.maxVolume

          L13_2.maxVolume = L14_2

          L14_2 = L2_2.permanent

          L13_2.permanent = L14_2

          L14_2 = L2_2.public

          L13_2.public = L14_2

          L14_2 = L2_2.name

          L13_2.name = L14_2

          L14_2 = L2_2.groupId

          L13_2.groupId = L14_2

          L12_2.args = L13_2

          L13_2 = L10_2.key

          if "settings" == L13_2 then

            L13_2 = L12_2.args

            L14_2 = L2_2.filters

            L13_2.filters = L14_2

            L13_2 = L12_2.args

            L14_2 = L2_2.permissions

            L13_2.permissions = L14_2

            L13_2 = L12_2.args

            L14_2 = L2_2.allowedFilters

            L13_2.allowedFilters = L14_2

          end

          L13_2 = L10_2.event

          if L13_2 then

            L13_2 = L10_2.event

            L12_2.event = L13_2

          end

          L13_2 = L10_2.onSelect

          if L13_2 then

            L13_2 = L10_2.onSelect

            L12_2.onSelect = L13_2

          end

          L13_2 = L10_2.disableOnGroup

          if L13_2 then

            L13_2 = L2_2.groupId

            if L13_2 then

              L12_2.disabled = true

            end

          end

          L13_2 = table

          L13_2 = L13_2.insert

          L14_2 = L3_2

          L15_2 = L12_2

          L13_2(L14_2, L15_2)

        end

      end

    end

  end

  L5_2 = lib

  L5_2 = L5_2.registerContext

  L6_2 = {}

  L6_2.id = "speaker-interact"

  L7_2 = locale

  L8_2 = "Speaker interaction"

  L7_2 = L7_2(L8_2)

  L6_2.title = L7_2

  L6_2.options = L3_2

  L5_2(L6_2)

  L5_2 = lib

  L5_2 = L5_2.showContext

  L6_2 = "speaker-interact"

  L5_2(L6_2)

end

interactSpeaker = L2_1

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L2_2 = IsPedInAnyVehicle

  L3_2 = cache

  L3_2 = L3_2.ped

  L4_2 = true

  L2_2 = L2_2(L3_2, L4_2)

  if not L2_2 then

    L2_2 = IsPedGettingIntoAVehicle

    L3_2 = cache

    L3_2 = L3_2.ped

    L2_2 = L2_2(L3_2)

    if not L2_2 then

      goto lbl_21

    end

  end

  L2_2 = notifyPlayer

  L3_2 = locale

  L4_2 = "This can't be done while inside a vehicle."

  L3_2 = L3_2(L4_2)

  L4_2 = "error"

  L2_2(L3_2, L4_2)

  do return end

  ::lbl_21::

  L2_2 = interactionCheck

  L2_2 = L2_2()

  if not L2_2 then

    return

  end

  L2_2 = lib

  L2_2 = L2_2.callback

  L2_2 = L2_2.await

  L3_2 = "rahe-speakers:server:getInteractionData"

  L4_2 = nil

  L5_2 = A0_2

  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)

  if not L2_2 then

    L4_2 = notifyPlayer

    L5_2 = locale

    L6_2 = "You don't have the necessary permissions."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L4_2(L5_2, L6_2)

    return

  end

  L4_2 = L3_2.permissions

  L4_2 = L4_2[A1_2]

  if not L4_2 then

    L4_2 = notifyPlayer

    L5_2 = locale

    L6_2 = "This action is not supported on this type of speaker."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L4_2(L5_2, L6_2)

    return

  end

  if "playMusic" == A1_2 then

    L4_2 = lib

    L4_2 = L4_2.inputDialog

    L5_2 = locale

    L6_2 = "Play music"

    L5_2 = L5_2(L6_2)

    L6_2 = {}

    L7_2 = {}

    L7_2.type = "input"

    L8_2 = locale

    L9_2 = "Youtube URL"

    L8_2 = L8_2(L9_2)

    L7_2.label = L8_2

    L8_2 = locale

    L9_2 = "Youtube videos and playlists supported."

    L8_2 = L8_2(L9_2)

    L7_2.description = L8_2

    L7_2.required = true

    L7_2.icon = "music"

    L7_2.min = 30

    L7_2.max = 130

    L8_2 = {}

    L8_2.type = "number"

    L9_2 = locale

    L10_2 = "Timestamp"

    L9_2 = L9_2(L10_2)

    L8_2.label = L9_2

    L9_2 = locale

    L10_2 = "Skip time in seconds. URL overrides this."

    L9_2 = L9_2(L10_2)

    L8_2.description = L9_2

    L8_2.required = true

    L8_2.icon = "clock"

    L8_2.default = 0

    L8_2.min = 0

    L8_2.max = 1000

    L6_2[1] = L7_2

    L6_2[2] = L8_2

    L4_2 = L4_2(L5_2, L6_2)

    if not L4_2 then

      return

    end

    L5_2 = TriggerServerEvent

    L6_2 = "rahe-speakers:server:playMusic"

    L7_2 = A0_2

    L8_2 = L4_2

    L5_2(L6_2, L7_2, L8_2)

  elseif "volumeRange" == A1_2 then

    L4_2 = lib

    L4_2 = L4_2.inputDialog

    L5_2 = locale

    L6_2 = "Change volume/range"

    L5_2 = L5_2(L6_2)

    L6_2 = {}

    L7_2 = {}

    L7_2.type = "number"

    L8_2 = locale

    L9_2 = "Volume (0.10-%s)"

    L10_2 = L3_2.maxVolume

    L8_2 = L8_2(L9_2, L10_2)

    L7_2.label = L8_2

    L7_2.icon = "volume-high"

    L8_2 = L3_2.volume

    L7_2.default = L8_2

    L7_2.step = 0.1

    L7_2.precision = 2

    L7_2.min = 0.1

    L8_2 = L3_2.maxVolume

    L7_2.max = L8_2

    L7_2.required = true

    L8_2 = {}

    L8_2.type = "number"

    L9_2 = locale

    L10_2 = "Music range (1.0-%s)"

    L11_2 = L3_2.maxRange

    L9_2 = L9_2(L10_2, L11_2)

    L8_2.label = L9_2

    L8_2.icon = "radio"

    L9_2 = L3_2.range

    L8_2.default = L9_2

    L8_2.min = 0.1

    L9_2 = L3_2.maxRange

    L8_2.max = L9_2

    L8_2.precision = 1

    L8_2.required = true

    L6_2[1] = L7_2

    L6_2[2] = L8_2

    L4_2 = L4_2(L5_2, L6_2)

    if not L4_2 then

      return

    end

    L5_2 = TriggerServerEvent

    L6_2 = "rahe-speakers:server:changeVolumeRange"

    L7_2 = A0_2

    L8_2 = L4_2

    L5_2(L6_2, L7_2, L8_2)

  elseif "carry" == A1_2 then

    L4_2 = hideTextUI

    L4_2()

    L4_2 = TriggerServerEvent

    L5_2 = "rahe-speakers:server:carrySpeaker"

    L6_2 = A0_2

    L4_2(L5_2, L6_2)

  elseif "store" == A1_2 then

    L4_2 = TriggerServerEvent

    L5_2 = "rahe-speakers:server:removeSpeaker"

    L6_2 = A0_2

    L4_2(L5_2, L6_2)

  elseif "addGroup" == A1_2 then

    L4_2 = lib

    L4_2 = L4_2.inputDialog

    L5_2 = locale

    L6_2 = "Connect"

    L5_2 = L5_2(L6_2)

    L6_2 = {}

    L7_2 = {}

    L7_2.type = "input"

    L8_2 = locale

    L9_2 = "Group code"

    L8_2 = L8_2(L9_2)

    L7_2.label = L8_2

    L8_2 = locale

    L9_2 = "Connect code of the group you want to connect to."

    L8_2 = L8_2(L9_2)

    L7_2.description = L8_2

    L7_2.icon = "hashtag"

    L6_2[1] = L7_2

    L4_2 = L4_2(L5_2, L6_2)

    if not L4_2 then

      return

    end

    L5_2 = TriggerServerEvent

    L6_2 = "rahe-speakers:server:addToGroup"

    L7_2 = A0_2

    L8_2 = L4_2

    L5_2(L6_2, L7_2, L8_2)

  end

end

interactSpeakerTarget = L2_1


           

           

           

           

           

           

           


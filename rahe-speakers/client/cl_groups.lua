           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:client:speakerGroupMenu"

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2

  L2_2 = #A1_2

  L2_2 = 0 == L2_2

  L3_2 = {}

  if A0_2 then

    L4_2 = table

    L4_2 = L4_2.insert

    L5_2 = L3_2

    L6_2 = {}

    L7_2 = locale

    L8_2 = "Speaker group"

    L7_2 = L7_2(L8_2)

    L6_2.title = L7_2

    L7_2 = locale

    L8_2 = "Current group: %s. Connect code: %s."

    L9_2 = A0_2.name

    L10_2 = A0_2.connectCode

    L7_2 = L7_2(L8_2, L9_2, L10_2)

    L6_2.description = L7_2

    L6_2.icon = "link"

    L4_2(L5_2, L6_2)

  end

  L4_2 = table

  L4_2 = L4_2.insert

  L5_2 = L3_2

  L6_2 = {}

  L7_2 = locale

  L8_2 = "Create group"

  L7_2 = L7_2(L8_2)

  L6_2.title = L7_2

  L7_2 = locale

  L8_2 = "Create a new speaker group."

  L7_2 = L7_2(L8_2)

  L6_2.description = L7_2

  L6_2.icon = "plus"

  function L7_2()

    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3

    L0_3 = lib

    L0_3 = L0_3.inputDialog

    L1_3 = locale

    L2_3 = "Access group"

    L1_3 = L1_3(L2_3)

    L2_3 = {}

    L3_3 = {}

    L3_3.type = "input"

    L4_3 = locale

    L5_3 = "Name"

    L4_3 = L4_3(L5_3)

    L3_3.label = L4_3

    L4_3 = locale

    L5_3 = "Name of the new speaker group."

    L4_3 = L4_3(L5_3)

    L3_3.description = L4_3

    L3_3.icon = "tag"

    L4_3 = {}

    L4_3.type = "input"

    L5_3 = locale

    L6_3 = "Connect code"

    L5_3 = L5_3(L6_3)

    L4_3.label = L5_3

    L5_3 = locale

    L6_3 = "Code which other speakers can connect by."

    L5_3 = L5_3(L6_3)

    L4_3.description = L5_3

    L4_3.icon = "link"

    L5_3 = {}

    L5_3.type = "input"

    L6_3 = locale

    L7_3 = "Access code"

    L6_3 = L6_3(L7_3)

    L5_3.label = L6_3

    L6_3 = locale

    L7_3 = "Code which you can control the speaker group."

    L6_3 = L6_3(L7_3)

    L5_3.description = L6_3

    L5_3.icon = "key"

    L2_3[1] = L3_3

    L2_3[2] = L4_3

    L2_3[3] = L5_3

    L0_3 = L0_3(L1_3, L2_3)

    if not L0_3 then

      return

    end

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:createSpeakerGroup"

    L3_3 = L0_3

    L1_3(L2_3, L3_3)

  end

  L6_2.onSelect = L7_2

  L4_2(L5_2, L6_2)

  L4_2 = table

  L4_2 = L4_2.insert

  L5_2 = L3_2

  L6_2 = {}

  L7_2 = locale

  L8_2 = "Access group"

  L7_2 = L7_2(L8_2)

  L6_2.title = L7_2

  L7_2 = locale

  L8_2 = "Access another group."

  L7_2 = L7_2(L8_2)

  L6_2.description = L7_2

  L6_2.icon = "circle-nodes"

  function L7_2()

    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3

    L0_3 = lib

    L0_3 = L0_3.inputDialog

    L1_3 = locale

    L2_3 = "Access group"

    L1_3 = L1_3(L2_3)

    L2_3 = {}

    L3_3 = {}

    L3_3.type = "input"

    L4_3 = locale

    L5_3 = "Access code"

    L4_3 = L4_3(L5_3)

    L3_3.label = L4_3

    L4_3 = locale

    L5_3 = "Code of the group you are trying to access."

    L4_3 = L4_3(L5_3)

    L3_3.description = L4_3

    L3_3.icon = "music"

    L3_3.required = true

    L3_3.min = 3

    L3_3.max = 30

    L2_3[1] = L3_3

    L0_3 = L0_3(L1_3, L2_3)

    if not L0_3 then

      return

    end

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:accessSpeakerGroup"

    L3_3 = L0_3[1]

    L1_3(L2_3, L3_3)

  end

  L6_2.onSelect = L7_2

  L4_2(L5_2, L6_2)

  if A0_2 then

    L4_2 = table

    L4_2 = L4_2.insert

    L5_2 = L3_2

    L6_2 = {}

    L7_2 = locale

    L8_2 = "Play music"

    L7_2 = L7_2(L8_2)

    L6_2.title = L7_2

    L7_2 = locale

    L8_2 = "Youtube videos and playlists supported."

    L7_2 = L7_2(L8_2)

    L6_2.description = L7_2

    L6_2.icon = "play"

    L6_2.key = "playMusic"

    L6_2.disabled = L2_2

    function L7_2(A0_3)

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

      L3_3 = "rahe-speakers:server:playSoundGroup"

      L4_3 = A0_2.id

      L5_3 = L1_3

      L2_3(L3_3, L4_3, L5_3)

    end

    L6_2.onSelect = L7_2

    L4_2(L5_2, L6_2)

    L4_2 = table

    L4_2 = L4_2.insert

    L5_2 = L3_2

    L6_2 = {}

    L7_2 = locale

    L8_2 = "Queue music"

    L7_2 = L7_2(L8_2)

    L6_2.title = L7_2

    L7_2 = locale

    L8_2 = "Add a song to the queue."

    L7_2 = L7_2(L8_2)

    L6_2.description = L7_2

    L6_2.icon = "list-ol"

    L6_2.key = "useQueue"

    L6_2.disabled = L2_2

    function L7_2(A0_3)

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

      L3_3 = "rahe-speakers:server:addToGroupQueue"

      L4_3 = A0_2.id

      L5_3 = L1_3

      L2_3(L3_3, L4_3, L5_3)

    end

    L6_2.onSelect = L7_2

    L4_2(L5_2, L6_2)

    L4_2 = table

    L4_2 = L4_2.insert

    L5_2 = L3_2

    L6_2 = {}

    L7_2 = locale

    L8_2 = "Pause/resume music"

    L7_2 = L7_2(L8_2)

    L6_2.title = L7_2

    L7_2 = locale

    L8_2 = "Pause or resume the current song."

    L7_2 = L7_2(L8_2)

    L6_2.description = L7_2

    L6_2.icon = "pause"

    L6_2.key = "pauseResume"

    L6_2.disabled = L2_2

    function L7_2(A0_3)

      local L1_3, L2_3, L3_3

      L1_3 = TriggerServerEvent

      L2_3 = "rahe-speakers:server:pauseResumeGroup"

      L3_3 = A0_2.id

      L1_3(L2_3, L3_3)

    end

    L6_2.onSelect = L7_2

    L4_2(L5_2, L6_2)

    L4_2 = table

    L4_2 = L4_2.insert

    L5_2 = L3_2

    L6_2 = {}

    L7_2 = locale

    L8_2 = "Manage queue"

    L7_2 = L7_2(L8_2)

    L6_2.title = L7_2

    L7_2 = locale

    L8_2 = "Play now, remove, etc."

    L7_2 = L7_2(L8_2)

    L6_2.description = L7_2

    L6_2.icon = "list-ol"

    L6_2.arrow = true

    function L7_2(A0_3)

      local L1_3, L2_3, L3_3

      L1_3 = TriggerServerEvent

      L2_3 = "rahe-speakers:server:requestGroupQueue"

      L3_3 = A0_2.id

      L1_3(L2_3, L3_3)

    end

    L6_2.onSelect = L7_2

    L4_2(L5_2, L6_2)

    L4_2 = pairs

    L5_2 = A1_2 or L5_2

    if not A1_2 then

      L5_2 = {}

    end

    L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)

    for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do

      L10_2 = table

      L10_2 = L10_2.insert

      L11_2 = L3_2

      L12_2 = {}

      L13_2 = L9_2.name

      L12_2.title = L13_2

      L13_2 = locale

      L14_2 = "Volume: %s/%s, range: %s/%s"

      L15_2 = L9_2.volume

      L16_2 = L9_2.maxVolume

      L17_2 = L9_2.range

      L18_2 = L9_2.maxRange

      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)

      L12_2.description = L13_2

      L12_2.icon = "volume-high"

      L12_2.iconColor = "#009F6B"

      L12_2.arrow = true

      L12_2.event = "rahe-speakers:client:speakerGroupSpeaker"

      L12_2.args = L9_2

      L10_2(L11_2, L12_2)

    end

  end

  L4_2 = lib

  L4_2 = L4_2.registerContext

  L5_2 = {}

  L5_2.id = "speaker-group"

  L6_2 = locale

  L7_2 = "Speaker group"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L5_2.options = L3_2

  L4_2(L5_2)

  L4_2 = lib

  L4_2 = L4_2.showContext

  L5_2 = "speaker-group"

  L4_2(L5_2)

end

L0_1(L1_1, L2_1)

L0_1 = AddEventHandler

L1_1 = "rahe-speakers:client:speakerGroupSpeaker"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = lib

  L1_2 = L1_2.registerContext

  L2_2 = {}

  L2_2.id = "speaker-group-speaker"

  L3_2 = locale

  L4_2 = "Speaker %s"

  L5_2 = A0_2.name

  L3_2 = L3_2(L4_2, L5_2)

  L2_2.title = L3_2

  L2_2.menu = "speaker-group"

  L3_2 = {}

  L4_2 = {}

  L5_2 = locale

  L6_2 = "Change volume/range"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L5_2 = locale

  L6_2 = "Adjust music volume or range."

  L5_2 = L5_2(L6_2)

  L4_2.description = L5_2

  L4_2.icon = "volume-up"

  L4_2.key = "volumeRange"

  function L5_2()

    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3

    L0_3 = lib

    L0_3 = L0_3.inputDialog

    L1_3 = locale

    L2_3 = "Change volume/range"

    L1_3 = L1_3(L2_3)

    L2_3 = {}

    L3_3 = {}

    L3_3.type = "number"

    L4_3 = locale

    L5_3 = "Volume (0.10-%s)"

    L6_3 = A0_2.maxVolume

    if not L6_3 then

      L6_3 = 2.0

    end

    L4_3 = L4_3(L5_3, L6_3)

    L3_3.label = L4_3

    L3_3.icon = "volume-high"

    L4_3 = A0_2.volume

    L3_3.default = L4_3

    L3_3.required = true

    L3_3.step = 0.1

    L3_3.precision = 2

    L3_3.min = 0.1

    L3_3.max = 2.0

    L4_3 = {}

    L4_3.type = "number"

    L5_3 = locale

    L6_3 = "Music range (1.0-%s)"

    L7_3 = A0_2.maxRange

    L5_3 = L5_3(L6_3, L7_3)

    L4_3.label = L5_3

    L4_3.icon = "radio"

    L5_3 = A0_2.range

    L4_3.default = L5_3

    L4_3.required = true

    L4_3.min = 0.1

    L5_3 = A0_2.maxRange

    L4_3.max = L5_3

    L4_3.precision = 1

    L2_3[1] = L3_3

    L2_3[2] = L4_3

    L0_3 = L0_3(L1_3, L2_3)

    if not L0_3 then

      return

    end

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:changeVolumeRange"

    L3_3 = A0_2.id

    L4_3 = L0_3

    L1_3(L2_3, L3_3, L4_3)

  end

  L4_2.onSelect = L5_2

  L5_2 = {}

  L6_2 = locale

  L7_2 = "Disconnect"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L6_2 = locale

  L7_2 = "Disconnect speaker from a group."

  L6_2 = L6_2(L7_2)

  L5_2.description = L6_2

  L5_2.icon = "fa-brands fa-bluetooth"

  function L6_2()

    local L0_3, L1_3, L2_3

    L0_3 = TriggerServerEvent

    L1_3 = "rahe-speakers:server:removeFromGroup"

    L2_3 = A0_2.id

    L0_3(L1_3, L2_3)

  end

  L5_2.onSelect = L6_2

  L3_2[1] = L4_2

  L3_2[2] = L5_2

  L2_2.options = L3_2

  L1_2(L2_2)

  L1_2 = lib

  L1_2 = L1_2.showContext

  L2_2 = "speaker-group-speaker"

  L1_2(L2_2)

end

L0_1(L1_1, L2_1)


           

           

           

           

           

           

           


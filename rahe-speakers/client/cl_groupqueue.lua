           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:client:receiveGroupQueue"

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L2_2 = {}

  L3_2 = pairs

  L4_2 = A1_2 or L4_2

  if not A1_2 then

    L4_2 = {}

  end

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    L9_2 = table

    L9_2 = L9_2.insert

    L10_2 = L2_2

    L11_2 = {}

    L12_2 = L8_2.title

    if not L12_2 then

      L12_2 = L8_2.videoId

    end

    L11_2.title = L12_2

    L12_2 = "fa-%s"

    L13_2 = L12_2

    L12_2 = L12_2.format

    L14_2 = L7_2

    L12_2 = L12_2(L13_2, L14_2)

    L11_2.icon = L12_2

    L11_2.iconColor = "#0066b2"

    L11_2.arrow = true

    L11_2.event = "rahe-speakers:client:groupQueueOption"

    L12_2 = {}

    L13_2 = A0_2

    L14_2 = L7_2

    L12_2[1] = L13_2

    L12_2[2] = L14_2

    L11_2.args = L12_2

    L9_2(L10_2, L11_2)

  end

  L3_2 = lib

  L3_2 = L3_2.registerContext

  L4_2 = {}

  L4_2.id = "speaker-group-queue"

  L5_2 = locale

  L6_2 = "Speaker queue"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.options = L2_2

  L4_2.menu = "speaker-group"

  L3_2(L4_2)

  L3_2 = lib

  L3_2 = L3_2.showContext

  L4_2 = "speaker-group-queue"

  L3_2(L4_2)

end

L0_1(L1_1, L2_1)

L0_1 = AddEventHandler

L1_1 = "rahe-speakers:client:groupQueueOption"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  L1_2 = {}

  L2_2 = {}

  L3_2 = locale

  L4_2 = "Play now"

  L3_2 = L3_2(L4_2)

  L2_2.title = L3_2

  L2_2.icon = "play"

  L2_2.iconColor = "green"

  L2_2.serverEvent = "rahe-speakers:server:playGroupQueuedSong"

  L3_2 = {}

  L4_2 = A0_2[1]

  L5_2 = A0_2[2]

  L3_2[1] = L4_2

  L3_2[2] = L5_2

  L2_2.args = L3_2

  L3_2 = {}

  L4_2 = locale

  L5_2 = "Remove from queue"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L3_2.icon = "trash"

  L3_2.iconColor = "#8A0707"

  L3_2.serverEvent = "rahe-speakers:server:deleteGroupQueuedSong"

  L4_2 = {}

  L5_2 = A0_2[1]

  L6_2 = A0_2[2]

  L4_2[1] = L5_2

  L4_2[2] = L6_2

  L3_2.args = L4_2

  L1_2[1] = L2_2

  L1_2[2] = L3_2

  L2_2 = lib

  L2_2 = L2_2.registerContext

  L3_2 = {}

  L3_2.id = "speaker-group-queue-select"

  L4_2 = locale

  L5_2 = "Select action"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L3_2.options = L1_2

  L3_2.menu = "speaker-group-queue"

  L2_2(L3_2)

  L2_2 = lib

  L2_2 = L2_2.showContext

  L3_2 = "speaker-group-queue-select"

  L2_2(L3_2)

end

L0_1(L1_1, L2_1)


           

           

           

           

           

           

           


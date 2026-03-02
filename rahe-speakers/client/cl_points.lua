           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

L0_1 = {}

L1_1 = {}

L2_1 = nil

L3_1 = nil

targetResource = nil

function L4_1(A0_2)

  local L1_2, L2_2, L3_2

  L1_2 = IsPedInAnyVehicle

  L2_2 = cache

  L2_2 = L2_2.ped

  L3_2 = true

  L1_2 = L1_2(L2_2, L3_2)

  if not L1_2 then

    L1_2 = IsPedGettingIntoAVehicle

    L2_2 = cache

    L2_2 = L2_2.ped

    L1_2 = L1_2(L2_2)

    if not L1_2 then

      goto lbl_21

    end

  end

  L1_2 = notifyPlayer

  L2_2 = locale

  L3_2 = "This can't be done while inside a vehicle."

  L2_2 = L2_2(L3_2)

  L3_2 = "error"

  L1_2(L2_2, L3_2)

  do return end

  ::lbl_21::

  L1_2 = interactSpeaker

  L2_2 = A0_2

  L1_2(L2_2)

end

L5_1 = CreateThread

function L6_1()

  local L0_2, L1_2, L2_2, L3_2

  L0_2 = shConfig

  L0_2 = L0_2.useTargeting

  if L0_2 then

    L0_2 = GetResourceState

    L1_2 = "ox_target"

    L0_2 = L0_2(L1_2)

    if "missing" ~= L0_2 then

      targetResource = "ox_target"

    else

      L0_2 = GetResourceState

      L1_2 = "qb-target"

      L0_2 = L0_2(L1_2)

      if "missing" ~= L0_2 then

        targetResource = "qb-target"

      end

    end

    L0_2 = targetResource

    if L0_2 then

      return

    end

    L0_2 = print

    L1_2 = "[^1ERROR^7] useTargeting in '/editable_shared/config.lua' is set to true but couldn't detect ox_target or qb-target. Setting useTargeting to false."

    L0_2(L1_2)

    L0_2 = shConfig

    L0_2.useTargeting = false

  end

  L0_2 = lib

  L0_2 = L0_2.addKeybind

  L1_2 = {}

  L1_2.name = "speaker-interact"

  L2_2 = locale

  L3_2 = "Interact with closest speaker"

  L2_2 = L2_2(L3_2)

  L1_2.description = L2_2

  L2_2 = shConfig

  L2_2 = L2_2.interactDefaultKey

  L1_2.defaultKey = L2_2

  function L2_2(A0_3)

    local L1_3, L2_3

    L1_3 = L4_1

    L2_3 = L3_1

    L1_3(L2_3)

  end

  L1_2.onPressed = L2_2

  L1_2.disabled = true

  L0_2 = L0_2(L1_2)

  L2_1 = L0_2

end

L5_1(L6_1)

function L5_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2

  if not A0_2 then

    return

  end

  L1_2 = L0_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L2_2 = showTextUI

  L3_2 = locale

  L4_2 = "[E] Interact"

  L3_2 = L3_2(L4_2)

  L4_2 = {}

  L5_2 = clConfig

  L5_2 = L5_2.interactIcon

  L4_2.icon = L5_2

  L5_2 = clConfig

  L5_2 = L5_2.interactIconColor

  L4_2.iconColor = L5_2

  L5_2 = clConfig

  L5_2 = L5_2.interactionUiPosition

  L4_2.position = L5_2

  L2_2(L3_2, L4_2)

  L2_2 = L1_2.speakerId

  L3_1 = L2_2

  L2_2 = setInteractKeybindDisabled

  L3_2 = false

  L2_2(L3_2)

end

function L6_1(A0_2)

  local L1_2, L2_2, L3_2

  if not A0_2 then

    return

  end

  L1_2 = L0_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L2_2 = hideTextUI

  L2_2()

  L2_2 = nil

  L3_1 = L2_2

  L2_2 = setInteractKeybindDisabled

  L3_2 = true

  L2_2(L3_2)

end

function L7_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2

  L3_2 = lib

  L3_2 = L3_2.points

  L3_2 = L3_2.new

  L4_2 = A1_2

  L5_2 = 2.5

  L6_2 = {}

  L6_2.speakerId = A0_2

  L6_2.bucketId = A2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  function L4_2(A0_3)

    local L1_3, L2_3

    L1_3 = currentBucketId

    L2_3 = A0_3.bucketId

    if L1_3 ~= L2_3 then

      return

    end

    L1_3 = L5_1

    L2_3 = A0_3.speakerId

    L1_3(L2_3)

  end

  L3_2.onEnter = L4_2

  function L4_2(A0_3)

    local L1_3, L2_3

    L1_3 = L6_1

    L2_3 = A0_3.speakerId

    L1_3(L2_3)

  end

  L3_2.onExit = L4_2

  L4_2 = L0_1

  L4_2[A0_2] = L3_2

end

function L8_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2

  L3_2 = shConfig

  L3_2 = L3_2.useTargeting

  if not L3_2 then

    return

  end

  L3_2 = targetResource

  if "ox_target" == L3_2 then

    L3_2 = exports

    L3_2 = L3_2.ox_target

    L4_2 = L3_2

    L3_2 = L3_2.addLocalEntity

    L5_2 = {}

    L6_2 = A0_2

    L5_2[1] = L6_2

    L6_2 = {}

    L7_2 = {}

    L8_2 = locale

    L9_2 = "Play music"

    L8_2 = L8_2(L9_2)

    L7_2.label = L8_2

    L7_2.icon = "fa-solid fa-play"

    L7_2.name = "r-speaker-play"

    L7_2.distance = 2.0

    function L8_2()

      local L0_3, L1_3, L2_3

      L0_3 = interactSpeakerTarget

      L1_3 = A1_2

      L2_3 = "playMusic"

      L0_3(L1_3, L2_3)

    end

    L7_2.onSelect = L8_2

    L8_2 = {}

    L9_2 = locale

    L10_2 = "Change volume/range"

    L9_2 = L9_2(L10_2)

    L8_2.label = L9_2

    L8_2.icon = "fa-solid fa-pause"

    L8_2.name = "r-speaker-range"

    L8_2.distance = 2.0

    function L9_2()

      local L0_3, L1_3, L2_3

      L0_3 = interactSpeakerTarget

      L1_3 = A1_2

      L2_3 = "volumeRange"

      L0_3(L1_3, L2_3)

    end

    L8_2.onSelect = L9_2

    L9_2 = {}

    L10_2 = locale

    L11_2 = "Hold speaker"

    L10_2 = L10_2(L11_2)

    L9_2.label = L10_2

    L9_2.icon = "fa-solid fa-hand-paper"

    L9_2.name = "r-speaker-pickup"

    L9_2.distance = 2.0

    function L10_2()

      local L0_3, L1_3, L2_3

      L0_3 = interactSpeakerTarget

      L1_3 = A1_2

      L2_3 = "carry"

      L0_3(L1_3, L2_3)

    end

    L9_2.onSelect = L10_2

    L10_2 = {}

    L11_2 = locale

    L12_2 = "Connect"

    L11_2 = L11_2(L12_2)

    L10_2.label = L11_2

    L10_2.icon = "fa-brands fa-bluetooth"

    L10_2.name = "r-speaker-group"

    L10_2.distance = 2.0

    function L11_2()

      local L0_3, L1_3, L2_3

      L0_3 = interactSpeakerTarget

      L1_3 = A1_2

      L2_3 = "addGroup"

      L0_3(L1_3, L2_3)

    end

    L10_2.onSelect = L11_2

    function L11_2()

      local L0_3, L1_3

      L0_3 = A2_2.groupId

      L0_3 = not L0_3

      return L0_3

    end

    L10_2.canInteract = L11_2

    L11_2 = {}

    L12_2 = locale

    L13_2 = "Disconnect"

    L12_2 = L12_2(L13_2)

    L11_2.label = L12_2

    L11_2.icon = "fa-brands fa-bluetooth"

    L11_2.name = "r-speaker-group"

    L11_2.distance = 2.0

    function L12_2()

      local L0_3, L1_3, L2_3

      L0_3 = TriggerServerEvent

      L1_3 = "rahe-speakers:server:removeFromGroup"

      L2_3 = A1_2

      L0_3(L1_3, L2_3)

    end

    L11_2.onSelect = L12_2

    function L12_2()

      local L0_3, L1_3

      L0_3 = A2_2.groupId

      return L0_3

    end

    L11_2.canInteract = L12_2

    L12_2 = {}

    L13_2 = locale

    L14_2 = "Store speaker"

    L13_2 = L13_2(L14_2)

    L12_2.label = L13_2

    L12_2.icon = "fa-solid fa-trash"

    L12_2.name = "r-speaker-store"

    L12_2.distance = 2.0

    function L13_2()

      local L0_3, L1_3, L2_3

      L0_3 = interactSpeakerTarget

      L1_3 = A1_2

      L2_3 = "store"

      L0_3(L1_3, L2_3)

    end

    L12_2.onSelect = L13_2

    L13_2 = {}

    L14_2 = locale

    L15_2 = "Other"

    L14_2 = L14_2(L15_2)

    L13_2.label = L14_2

    L13_2.icon = "fa-solid fa-cog"

    L13_2.name = "r-speaker-other"

    L13_2.distance = 2.0

    function L14_2()

      local L0_3, L1_3

      L0_3 = L4_1

      L1_3 = A1_2

      L0_3(L1_3)

    end

    L13_2.onSelect = L14_2

    L6_2[1] = L7_2

    L6_2[2] = L8_2

    L6_2[3] = L9_2

    L6_2[4] = L10_2

    L6_2[5] = L11_2

    L6_2[6] = L12_2

    L6_2[7] = L13_2

    L3_2(L4_2, L5_2, L6_2)

  else

    L3_2 = targetResource

    if "qb-target" == L3_2 then

      L3_2 = exports

      L3_2 = L3_2["qb-target"]

      L4_2 = L3_2

      L3_2 = L3_2.AddTargetEntity

      L5_2 = A0_2

      L6_2 = {}

      L7_2 = {}

      L8_2 = {}

      L9_2 = locale

      L10_2 = "Play music"

      L9_2 = L9_2(L10_2)

      L8_2.label = L9_2

      L8_2.icon = "fa-solid fa-play"

      L8_2.num = 1

      function L9_2()

        local L0_3, L1_3, L2_3

        L0_3 = interactSpeakerTarget

        L1_3 = A1_2

        L2_3 = "playMusic"

        L0_3(L1_3, L2_3)

      end

      L8_2.action = L9_2

      L9_2 = {}

      L10_2 = locale

      L11_2 = "Change volume/range"

      L10_2 = L10_2(L11_2)

      L9_2.label = L10_2

      L9_2.icon = "fa-solid fa-pause"

      L9_2.num = 2

      function L10_2()

        local L0_3, L1_3, L2_3

        L0_3 = interactSpeakerTarget

        L1_3 = A1_2

        L2_3 = "volumeRange"

        L0_3(L1_3, L2_3)

      end

      L9_2.action = L10_2

      L10_2 = {}

      L11_2 = locale

      L12_2 = "Hold speaker"

      L11_2 = L11_2(L12_2)

      L10_2.label = L11_2

      L10_2.icon = "fa-solid fa-hand-paper"

      L10_2.num = 3

      function L11_2()

        local L0_3, L1_3, L2_3

        L0_3 = interactSpeakerTarget

        L1_3 = A1_2

        L2_3 = "carry"

        L0_3(L1_3, L2_3)

      end

      L10_2.action = L11_2

      L11_2 = {}

      L12_2 = locale

      L13_2 = "Connect"

      L12_2 = L12_2(L13_2)

      L11_2.label = L12_2

      L11_2.icon = "fa-brands fa-bluetooth"

      L11_2.num = 4

      function L12_2()

        local L0_3, L1_3, L2_3

        L0_3 = interactSpeakerTarget

        L1_3 = A1_2

        L2_3 = "addGroup"

        L0_3(L1_3, L2_3)

      end

      L11_2.action = L12_2

      function L12_2()

        local L0_3, L1_3

        L0_3 = A2_2.groupId

        L0_3 = not L0_3

        return L0_3

      end

      L11_2.canInteract = L12_2

      L12_2 = {}

      L13_2 = locale

      L14_2 = "Disconnect"

      L13_2 = L13_2(L14_2)

      L12_2.label = L13_2

      L12_2.icon = "fa-brands fa-bluetooth"

      L12_2.num = 5

      function L13_2()

        local L0_3, L1_3, L2_3

        L0_3 = TriggerServerEvent

        L1_3 = "rahe-speakers:server:removeFromGroup"

        L2_3 = A1_2

        L0_3(L1_3, L2_3)

      end

      L12_2.action = L13_2

      function L13_2()

        local L0_3, L1_3

        L0_3 = A2_2.groupId

        return L0_3

      end

      L12_2.canInteract = L13_2

      L13_2 = {}

      L14_2 = locale

      L15_2 = "Store speaker"

      L14_2 = L14_2(L15_2)

      L13_2.label = L14_2

      L13_2.icon = "fa-solid fa-trash"

      L13_2.num = 6

      function L14_2()

        local L0_3, L1_3, L2_3

        L0_3 = interactSpeakerTarget

        L1_3 = A1_2

        L2_3 = "store"

        L0_3(L1_3, L2_3)

      end

      L13_2.action = L14_2

      L14_2 = {}

      L15_2 = locale

      L16_2 = "Other"

      L15_2 = L15_2(L16_2)

      L14_2.label = L15_2

      L14_2.icon = "fa-solid fa-cog"

      L14_2.num = 7

      function L15_2()

        local L0_3, L1_3

        L0_3 = L4_1

        L1_3 = A1_2

        L0_3(L1_3)

      end

      L14_2.action = L15_2

      L7_2[1] = L8_2

      L7_2[2] = L9_2

      L7_2[3] = L10_2

      L7_2[4] = L11_2

      L7_2[5] = L12_2

      L7_2[6] = L13_2

      L7_2[7] = L14_2

      L6_2.options = L7_2

      L6_2.distance = 2.0

      L3_2(L4_2, L5_2, L6_2)

    end

  end

end

function L9_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2

  L1_2 = shConfig

  L1_2 = L1_2.useTargeting

  if not L1_2 then

    return

  end

  L1_2 = targetResource

  if "ox_target" == L1_2 then

    L1_2 = exports

    L1_2 = L1_2.ox_target

    L2_2 = L1_2

    L1_2 = L1_2.removeLocalEntity

    L3_2 = {}

    L4_2 = A0_2

    L3_2[1] = L4_2

    L4_2 = {}

    L5_2 = "r-speaker-play"

    L6_2 = "r-speaker-range"

    L7_2 = "r-speaker-pickup"

    L8_2 = "r-speaker-store"

    L9_2 = "r-speaker-group"

    L10_2 = "r-speaker-other"

    L4_2[1] = L5_2

    L4_2[2] = L6_2

    L4_2[3] = L7_2

    L4_2[4] = L8_2

    L4_2[5] = L9_2

    L4_2[6] = L10_2

    L1_2(L2_2, L3_2, L4_2)

  else

    L1_2 = targetResource

    if "qb-target" == L1_2 then

      L1_2 = exports

      L1_2 = L1_2["qb-target"]

      L2_2 = L1_2

      L1_2 = L1_2.RemoveTargetEntity

      L3_2 = A0_2

      L4_2 = {}

      L5_2 = locale

      L6_2 = "Play music"

      L5_2 = L5_2(L6_2)

      L6_2 = locale

      L7_2 = "Change volume/range"

      L6_2 = L6_2(L7_2)

      L7_2 = locale

      L8_2 = "Hold speaker"

      L7_2 = L7_2(L8_2)

      L8_2 = locale

      L9_2 = "Connect"

      L8_2 = L8_2(L9_2)

      L9_2 = locale

      L10_2 = "Disconnect"

      L9_2 = L9_2(L10_2)

      L10_2 = locale

      L11_2 = "Store speaker"

      L10_2 = L10_2(L11_2)

      L11_2 = locale

      L12_2 = "Other"

      L11_2, L12_2 = L11_2(L12_2)

      L4_2[1] = L5_2

      L4_2[2] = L6_2

      L4_2[3] = L7_2

      L4_2[4] = L8_2

      L4_2[5] = L9_2

      L4_2[6] = L10_2

      L4_2[7] = L11_2

      L4_2[8] = L12_2

      L1_2(L2_2, L3_2, L4_2)

    end

  end

end

function L10_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  if not A0_2 then

    return

  end

  L1_2 = L1_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L2_2 = lib

  L2_2 = L2_2.requestModel

  L3_2 = L1_2.model

  L4_2 = 2000

  L2_2(L3_2, L4_2)

  L2_2 = CreateObjectNoOffset

  L3_2 = L1_2.model

  L4_2 = L1_2.coords

  L4_2 = L4_2.x

  L5_2 = L1_2.coords

  L5_2 = L5_2.y

  L6_2 = L1_2.coords

  L6_2 = L6_2.z

  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)

  L3_2 = 0

  while true do

    L4_2 = DoesEntityExist

    L5_2 = L2_2

    L4_2 = L4_2(L5_2)

    if not (not L4_2 and L3_2 < 5) then

      break

    end

    L4_2 = Wait

    L5_2 = 0

    L4_2(L5_2)

    L3_2 = L3_2 + 1

    return

  end

  L4_2 = FreezeEntityPosition

  L5_2 = L2_2

  L6_2 = true

  L4_2(L5_2, L6_2)

  L4_2 = SetEntityRotation

  L5_2 = L2_2

  L6_2 = L1_2.rotation

  L4_2(L5_2, L6_2)

  L1_2.handle = L2_2

  L4_2 = TriggerEvent

  L5_2 = "rahe-audio:client:mapEntityToSource"

  L6_2 = L1_2.soundId

  L7_2 = L1_2.sourceId

  L8_2 = L1_2.handle

  L4_2(L5_2, L6_2, L7_2, L8_2)

  L4_2 = shConfig

  L4_2 = L4_2.useTargeting

  if L4_2 then

    L4_2 = L8_1

    L5_2 = L1_2.handle

    L6_2 = A0_2

    L7_2 = {}

    L8_2 = L1_2.groupId

    L7_2.groupId = L8_2

    L8_2 = L1_2.permissions

    L7_2.permissions = L8_2

    L4_2(L5_2, L6_2, L7_2)

  end

  L4_2 = SetModelAsNoLongerNeeded

  L5_2 = L1_2.model

  L4_2(L5_2)

end

function L11_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  if not A0_2 then

    return

  end

  L1_2 = L1_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L2_2 = shConfig

  L2_2 = L2_2.useTargeting

  if L2_2 then

    L2_2 = L9_1

    L3_2 = L1_2.handle

    L2_2(L3_2)

  end

  L2_2 = DoesEntityExist

  L3_2 = L1_2.handle

  L2_2 = L2_2(L3_2)

  if L2_2 then

    L2_2 = SetEntityAsMissionEntity

    L3_2 = L1_2.handle

    L4_2 = true

    L5_2 = true

    L2_2(L3_2, L4_2, L5_2)

    L2_2 = DeleteObject

    L3_2 = L1_2.handle

    L2_2(L3_2)

  end

  L1_2.handle = nil

  L2_2 = TriggerEvent

  L3_2 = "rahe-audio:client:mapEntityToSource"

  L4_2 = L1_2.soundId

  L5_2 = L1_2.sourceId

  L6_2 = nil

  L2_2(L3_2, L4_2, L5_2, L6_2)

end

L12_1 = AddEventHandler

L13_1 = "rahe-speakers:client:routingBucketUpdated"

function L14_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L1_2 = pairs

  L2_2 = L1_1

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.inside

    if not L7_2 then

    else

      L7_2 = L6_2.bucketId

      if L7_2 == A0_2 then

        L7_2 = L10_1

        L8_2 = L5_2

        L7_2(L8_2)

      else

        L7_2 = L11_1

        L8_2 = L5_2

        L7_2(L8_2)

      end

    end

  end

  L1_2 = pairs

  L2_2 = L0_1

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.inside

    if not L7_2 then

    else

      L7_2 = L6_2.bucketId

      if L7_2 == A0_2 then

        L7_2 = L5_1

        L8_2 = L5_2

        L7_2(L8_2)

      else

        L7_2 = L6_1

        L8_2 = L5_2

        L7_2(L8_2)

      end

    end

  end

end

L12_1(L13_1, L14_1)

function L12_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = shConfig

  L2_2 = L2_2.useTargeting

  if not L2_2 then

    L2_2 = L7_1

    L3_2 = A0_2

    L4_2 = A1_2.coords

    L5_2 = A1_2.bucketId

    L2_2(L3_2, L4_2, L5_2)

  end

  L2_2 = lib

  L2_2 = L2_2.points

  L2_2 = L2_2.new

  L3_2 = A1_2.coords

  L4_2 = 150.0

  L5_2 = {}

  L6_2 = A1_2.model

  L5_2.model = L6_2

  L6_2 = A1_2.rotation

  L5_2.rotation = L6_2

  L6_2 = A1_2.soundId

  L5_2.soundId = L6_2

  L6_2 = A1_2.sourceId

  L5_2.sourceId = L6_2

  L6_2 = A1_2.groupId

  L5_2.groupId = L6_2

  L6_2 = A1_2.permissions

  L5_2.permissions = L6_2

  L5_2.speakerId = A0_2

  L6_2 = A1_2.bucketId

  L5_2.bucketId = L6_2

  L2_2 = L2_2(L3_2, L4_2, L5_2)

  function L3_2(A0_3)

    local L1_3, L2_3

    L1_3 = currentBucketId

    L2_3 = A0_3.bucketId

    if L1_3 ~= L2_3 then

      return

    end

    L1_3 = L10_1

    L2_3 = A0_3.speakerId

    L1_3(L2_3)

  end

  L2_2.onEnter = L3_2

  function L3_2(A0_3)

    local L1_3, L2_3

    L1_3 = L11_1

    L2_3 = A0_3.speakerId

    L1_3(L2_3)

  end

  L2_2.onExit = L3_2

  L3_2 = L1_1

  L3_2[A0_2] = L2_2

end

createPoint = L12_1

L12_1 = RegisterNetEvent

L13_1 = "rahe-speakers:client:addPoint"

function L14_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  L2_2 = createPoint

  L3_2 = A0_2

  L4_2 = A1_2

  L2_2(L3_2, L4_2)

end

L12_1(L13_1, L14_1)

L12_1 = RegisterNetEvent

L13_1 = "rahe-speakers:client:removePoint"

function L14_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = L0_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    L1_2 = L1_1

    L1_2 = L1_2[A0_2]

    if not L1_2 then

      return

    end

  end

  L1_2 = L0_1

  L1_2 = L1_2[A0_2]

  if L1_2 then

    L1_2 = L0_1

    L1_2 = L1_2[A0_2]

    L2_2 = L1_2

    L1_2 = L1_2.remove

    L1_2(L2_2)

    L1_2 = L0_1

    L1_2[A0_2] = nil

  end

  L1_2 = L3_1

  if L1_2 == A0_2 then

    L1_2 = hideTextUI

    L1_2()

    L1_2 = nil

    L3_1 = L1_2

    L1_2 = setInteractKeybindDisabled

    L2_2 = true

    L1_2(L2_2)

  end

  L1_2 = L1_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L1_2 = DoesEntityExist

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  L2_2 = L2_2.handle

  L1_2 = L1_2(L2_2)

  if L1_2 then

    L1_2 = L9_1

    L2_2 = L1_1

    L2_2 = L2_2[A0_2]

    L2_2 = L2_2.handle

    L1_2(L2_2)

    L1_2 = SetEntityAsMissionEntity

    L2_2 = L1_1

    L2_2 = L2_2[A0_2]

    L2_2 = L2_2.handle

    L3_2 = true

    L4_2 = true

    L1_2(L2_2, L3_2, L4_2)

    L1_2 = DeleteObject

    L2_2 = L1_1

    L2_2 = L2_2[A0_2]

    L2_2 = L2_2.handle

    L1_2(L2_2)

  end

  L1_2 = L1_1

  L1_2 = L1_2[A0_2]

  L2_2 = L1_2

  L1_2 = L1_2.remove

  L1_2(L2_2)

  L1_2 = L1_1

  L1_2[A0_2] = nil

end

L12_1(L13_1, L14_1)

L12_1 = RegisterNetEvent

L13_1 = "rahe-speakers:client:updatePointCoords"

function L14_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2

  L3_2 = L1_1

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    return

  end

  L3_2 = L0_1

  L3_2 = L3_2[A0_2]

  if L3_2 then

    L3_2 = L0_1

    L3_2 = L3_2[A0_2]

    L3_2.coords = A1_2

  end

  L3_2 = L1_1

  L3_2 = L3_2[A0_2]

  L3_2.coords = A1_2

  L3_2 = L1_1

  L3_2 = L3_2[A0_2]

  L3_2.rotation = A2_2

  L3_2 = L1_1

  L3_2 = L3_2[A0_2]

  L3_2 = L3_2.handle

  if L3_2 then

    L3_2 = DoesEntityExist

    L4_2 = L1_1

    L4_2 = L4_2[A0_2]

    L4_2 = L4_2.handle

    L3_2 = L3_2(L4_2)

    if L3_2 then

      L3_2 = SetEntityCoords

      L4_2 = L1_1

      L4_2 = L4_2[A0_2]

      L4_2 = L4_2.handle

      L5_2 = A1_2

      L3_2(L4_2, L5_2)

      L3_2 = SetEntityRotation

      L4_2 = L1_1

      L4_2 = L4_2[A0_2]

      L4_2 = L4_2.handle

      L5_2 = A2_2

      L3_2(L4_2, L5_2)

    end

  end

end

L12_1(L13_1, L14_1)

L12_1 = RegisterNetEvent

L13_1 = "rahe-speakers:client:updatePointData"

function L14_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  L3_2 = A1_2.groupId

  L2_2.groupId = L3_2

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  L3_2 = A1_2.permissions

  L2_2.permissions = L3_2

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  L2_2 = L2_2.handle

  if L2_2 then

    L3_2 = DoesEntityExist

    L4_2 = L2_2

    L3_2 = L3_2(L4_2)

    if L3_2 then

      L3_2 = L9_1

      L4_2 = L2_2

      L3_2(L4_2)

      L3_2 = L8_1

      L4_2 = L2_2

      L5_2 = A0_2

      L6_2 = A1_2

      L3_2(L4_2, L5_2, L6_2)

    end

  end

end

L12_1(L13_1, L14_1)

L12_1 = lib

L12_1 = L12_1.callback

L12_1 = L12_1.register

L13_1 = "rahe-speakers:client:getCreationCoords"

function L14_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2

  L1_2 = L3_1

  if L1_2 then

    L1_2 = false

    return L1_2

  end

  L1_2 = lib

  L1_2 = L1_2.requestModel

  L2_2 = A0_2

  L1_2(L2_2)

  L1_2 = GetEntityModel

  L2_2 = cache

  L2_2 = L2_2.ped

  L1_2 = L1_2(L2_2)

  L2_2 = GetModelDimensions

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  L3_2 = GetOffsetFromEntityInWorldCoords

  L4_2 = cache

  L4_2 = L4_2.ped

  L5_2 = 0.0

  L6_2 = L2_2.y

  L6_2 = L6_2 + 0.8

  L7_2 = L2_2.z

  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)

  L4_2 = CreateObjectNoOffset

  L5_2 = A0_2

  L6_2 = L3_2.x

  L7_2 = L3_2.y

  L8_2 = L3_2.z

  L8_2 = L8_2 + 0.35

  L9_2 = false

  L10_2 = false

  L11_2 = false

  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)

  L5_2 = SetEntityAsMissionEntity

  L6_2 = L4_2

  L7_2 = true

  L8_2 = true

  L5_2(L6_2, L7_2, L8_2)

  L5_2 = lib

  L5_2 = L5_2.waitFor

  function L6_2()

    local L0_3, L1_3

    L0_3 = DoesEntityExist

    L1_3 = L4_2

    L0_3 = L0_3(L1_3)

    if L0_3 then

      L0_3 = true

      return L0_3

    end

  end

  L7_2 = "speaker with %s model could not be created!"

  L8_2 = L7_2

  L7_2 = L7_2.format

  L9_2 = A0_2

  L7_2 = L7_2(L8_2, L9_2)

  L8_2 = 500

  L5_2 = L5_2(L6_2, L7_2, L8_2)

  if not L5_2 then

    L6_2 = false

    return L6_2

  end

  L6_2 = FreezeEntityPosition

  L7_2 = L4_2

  L6_2(L7_2)

  L6_2 = PlaceObjectOnGroundProperly

  L7_2 = L4_2

  L6_2(L7_2)

  L6_2 = GetEntityCoords

  L7_2 = L4_2

  L6_2 = L6_2(L7_2)

  L7_2 = DeleteEntity

  L8_2 = L4_2

  L7_2(L8_2)

  L7_2 = GetEntityRotation

  L8_2 = cache

  L8_2 = L8_2.ped

  L7_2 = L7_2(L8_2)

  L8_2 = SetModelAsNoLongerNeeded

  L9_2 = A0_2

  L8_2(L9_2)

  L8_2 = true

  L9_2 = L6_2

  L10_2 = vector3

  L11_2 = 0.0

  L12_2 = 0.0

  L13_2 = 180.0

  L10_2 = L10_2(L11_2, L12_2, L13_2)

  L10_2 = L7_2 + L10_2

  return L8_2, L9_2, L10_2

end

L12_1(L13_1, L14_1)

function L12_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L2_2 = pairs

  L3_2 = L1_1

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = L7_2.soundId

    if L8_2 == A0_2 then

      L8_2 = L7_2.sourceId

      if L8_2 == A1_2 then

        L8_2 = L7_2.handle

        return L8_2

      end

    end

  end

end

getSoundSourceEntity = L12_1

function L12_1(A0_2)

  local L1_2, L2_2, L3_2

  L1_2 = L2_1

  if not L1_2 then

    return

  end

  L1_2 = L2_1

  L2_2 = L1_2

  L1_2 = L1_2.disable

  L3_2 = A0_2

  L1_2(L2_2, L3_2)

end

setInteractKeybindDisabled = L12_1

function L12_1()

  local L0_2, L1_2

  L0_2 = L3_1

  L0_2 = nil ~= L0_2

  return L0_2

end

isCloseToAnotherSpeaker = L12_1

L12_1 = AddEventHandler

L13_1 = "onResourceStop"

function L14_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L1_2 = GetCurrentResourceName

  L1_2 = L1_2()

  if A0_2 ~= L1_2 then

    return

  end

  L1_2 = hideTextUI

  L1_2()

  L1_2 = pairs

  L2_2 = L1_1

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = shConfig

    L7_2 = L7_2.useTargeting

    if L7_2 then

      L7_2 = L9_1

      L8_2 = L6_2.handle

      L7_2(L8_2)

    end

    L7_2 = DoesEntityExist

    L8_2 = L6_2.handle

    L7_2 = L7_2(L8_2)

    if L7_2 then

      L7_2 = SetEntityAsMissionEntity

      L8_2 = L6_2.handle

      L9_2 = true

      L10_2 = true

      L7_2(L8_2, L9_2, L10_2)

      L7_2 = DeleteEntity

      L8_2 = L6_2.handle

      L7_2(L8_2)

    end

  end

end

L12_1(L13_1, L14_1)


           

           

           

           

           

           

           


           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1

L0_1 = nil

L1_1 = nil

L2_1 = nil

L3_1 = nil

L4_1 = false

L5_1 = false

L6_1 = false

L7_1 = CreateThread

function L8_1()

  local L0_2, L1_2, L2_2, L3_2

  L0_2 = lib

  L0_2 = L0_2.addKeybind

  L1_2 = {}

  L1_2.name = "speaker-interact-vehicle-fix"

  L2_2 = locale

  L3_2 = "Interact with speaker inside vehicle"

  L2_2 = L2_2(L3_2)

  L1_2.description = L2_2

  L2_2 = shConfig

  L2_2 = L2_2.interactVehicleDefaultKey

  L1_2.defaultKey = L2_2

  function L2_2(A0_3)

    local L1_3, L2_3

    L1_3 = A0_3.speakerId

    if not L1_3 then

      return

    end

    L1_3 = interactSpeaker

    L2_3 = A0_3.speakerId

    L1_3(L2_3)

  end

  L1_2.onPressed = L2_2

  L1_2.disabled = true

  L0_2 = L0_2(L1_2)

  L3_1 = L0_2

  L0_2 = lib

  L0_2 = L0_2.addKeybind

  L1_2 = {}

  L1_2.name = "speaker-drop"

  L2_2 = locale

  L3_2 = "Drop speaker"

  L2_2 = L2_2(L3_2)

  L1_2.description = L2_2

  L2_2 = shConfig

  L2_2 = L2_2.dropSpeakerDefaultKey

  L1_2.defaultKey = L2_2

  function L2_2(A0_3)

    local L1_3

    L1_3 = dropSpeaker

    L1_3()

  end

  L1_2.onPressed = L2_2

  L1_2.disabled = true

  L0_2 = L0_2(L1_2)

  L0_1 = L0_2

  L0_2 = lib

  L0_2 = L0_2.addKeybind

  L1_2 = {}

  L1_2.name = "speaker-attach"

  L2_2 = locale

  L3_2 = "Attach speaker to a vehicle"

  L2_2 = L2_2(L3_2)

  L1_2.description = L2_2

  L2_2 = shConfig

  L2_2 = L2_2.attachSpeakerDefaultKey

  L1_2.defaultKey = L2_2

  function L2_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3

    L1_3 = interactionCheck

    L1_3 = L1_3()

    if not L1_3 then

      return

    end

    L1_3 = L4_1

    if not L1_3 then

      return

    end

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:attachToVehicle"

    L3_3 = VehToNet

    L4_3 = L4_1

    L3_3 = L3_3(L4_3)

    L4_3 = GetVehicleClass

    L5_3 = L4_1

    L4_3 = L4_3(L5_3)

    L5_3 = GetEntityRotation

    L6_3 = L4_1

    L5_3, L6_3 = L5_3(L6_3)

    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)

  end

  L1_2.onPressed = L2_2

  L1_2.disabled = true

  L0_2 = L0_2(L1_2)

  L1_1 = L0_2

  L0_2 = lib

  L0_2 = L0_2.addKeybind

  L1_2 = {}

  L1_2.name = "speaker-detach"

  L2_2 = locale

  L3_2 = "Detach speaker from a vehicle"

  L2_2 = L2_2(L3_2)

  L1_2.description = L2_2

  L2_2 = shConfig

  L2_2 = L2_2.detachSpeakerDefaultKey

  L1_2.defaultKey = L2_2

  function L2_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3

    L1_3 = interactionCheck

    L1_3 = L1_3()

    if not L1_3 then

      return

    end

    L1_3 = L5_1

    if not L1_3 then

      return

    end

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:detachFromVehicle"

    L3_3 = VehToNet

    L4_3 = L5_1

    L3_3, L4_3 = L3_3(L4_3)

    L1_3(L2_3, L3_3, L4_3)

  end

  L1_2.onPressed = L2_2

  L1_2.disabled = true

  L0_2 = L0_2(L1_2)

  L2_1 = L0_2

end

L7_1(L8_1)

function L7_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = 20

  while true do

    L2_2 = NetworkDoesNetworkIdExist

    L3_2 = A0_2

    L2_2 = L2_2(L3_2)

    if not (not L2_2 and L1_2 > 0) then

      break

    end

    L2_2 = Wait

    L3_2 = 100

    L2_2(L3_2)

    L1_2 = L1_2 - 1

  end

  if L1_2 < 1 then

    return

  end

  L2_2 = targetResource

  if "ox_target" == L2_2 then

    L2_2 = exports

    L2_2 = L2_2.ox_target

    L3_2 = L2_2

    L2_2 = L2_2.addEntity

    L4_2 = {}

    L5_2 = A0_2

    L4_2[1] = L5_2

    L5_2 = {}

    L6_2 = {}

    L7_2 = locale

    L8_2 = "Detach speaker"

    L7_2 = L7_2(L8_2)

    L6_2.label = L7_2

    L6_2.icon = "fa-solid fa-paperclip"

    L6_2.name = "r-speaker-detach"

    L6_2.distance = 1.4

    function L7_2(A0_3)

      local L1_3, L2_3, L3_3, L4_3

      L1_3 = interactionCheck

      L1_3 = L1_3()

      if not L1_3 then

        return

      end

      L1_3 = VehToNet

      L2_3 = A0_3.entity

      L1_3 = L1_3(L2_3)

      L2_3 = TriggerServerEvent

      L3_3 = "rahe-speakers:server:detachFromVehicle"

      L4_3 = L1_3

      L2_3(L3_3, L4_3)

    end

    L6_2.onSelect = L7_2

    function L7_2(A0_3)

      local L1_3, L2_3

      L1_3 = GetEntityHealth

      L2_3 = A0_3

      L1_3 = L1_3(L2_3)

      L2_3 = 200

      L1_3 = L1_3 > L2_3

      return L1_3

    end

    L6_2.canInteract = L7_2

    L5_2[1] = L6_2

    L2_2(L3_2, L4_2, L5_2)

  else

    L2_2 = targetResource

    if "qb-target" == L2_2 then

      L2_2 = exports

      L2_2 = L2_2["qb-target"]

      L3_2 = L2_2

      L2_2 = L2_2.AddTargetEntity

      L4_2 = {}

      L5_2 = NetToVeh

      L6_2 = A0_2

      L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)

      L4_2[1] = L5_2

      L4_2[2] = L6_2

      L4_2[3] = L7_2

      L4_2[4] = L8_2

      L4_2[5] = L9_2

      L5_2 = {}

      L6_2 = {}

      L7_2 = {}

      L8_2 = locale

      L9_2 = "Detach speaker"

      L8_2 = L8_2(L9_2)

      L7_2.label = L8_2

      L7_2.icon = "fa-solid fa-paperclip"

      L7_2.num = 1

      function L8_2(A0_3)

        local L1_3, L2_3, L3_3, L4_3

        L1_3 = interactionCheck

        L1_3 = L1_3()

        if not L1_3 then

          return

        end

        L1_3 = VehToNet

        L2_3 = A0_3

        L1_3 = L1_3(L2_3)

        L2_3 = TriggerServerEvent

        L3_3 = "rahe-speakers:server:detachFromVehicle"

        L4_3 = L1_3

        L2_3(L3_3, L4_3)

      end

      L7_2.action = L8_2

      function L8_2(A0_3)

        local L1_3, L2_3

        L1_3 = GetEntityHealth

        L2_3 = A0_3

        L1_3 = L1_3(L2_3)

        L2_3 = 200

        L1_3 = L1_3 > L2_3

        return L1_3

      end

      L7_2.canInteract = L8_2

      L6_2[1] = L7_2

      L5_2.options = L6_2

      L5_2.distance = 1.7

      L2_2(L3_2, L4_2, L5_2)

    end

  end

end

function L8_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = targetResource

  if "ox_target" == L1_2 then

    L1_2 = exports

    L1_2 = L1_2.ox_target

    L2_2 = L1_2

    L1_2 = L1_2.addGlobalVehicle

    L3_2 = {}

    L4_2 = {}

    L5_2 = locale

    L6_2 = "Attach speaker"

    L5_2 = L5_2(L6_2)

    L4_2.label = L5_2

    L4_2.icon = "fa-solid fa-paperclip"

    L4_2.name = "r-speaker-attach"

    L4_2.distance = 1.4

    function L5_2(A0_3)

      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3

      L1_3 = interactionCheck

      L1_3 = L1_3()

      if not L1_3 then

        return

      end

      L1_3 = VehToNet

      L2_3 = A0_3.entity

      L1_3 = L1_3(L2_3)

      L2_3 = TriggerServerEvent

      L3_3 = "rahe-speakers:server:attachToVehicle"

      L4_3 = L1_3

      L5_3 = GetVehicleClass

      L6_3 = entity

      L5_3 = L5_3(L6_3)

      L6_3 = GetEntityRotation

      L7_3 = entity

      L6_3, L7_3 = L6_3(L7_3)

      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)

    end

    L4_2.onSelect = L5_2

    function L5_2(A0_3)

      local L1_3, L2_3, L3_3, L4_3

      L1_3 = GetEntityHealth

      L2_3 = A0_3

      L1_3 = L1_3(L2_3)

      L2_3 = 200

      L1_3 = lib

      L1_3 = L1_3.table

      L1_3 = L1_3.contains

      L2_3 = A0_2

      L3_3 = GetVehicleClass

      L4_3 = A0_3

      L3_3, L4_3 = L3_3(L4_3)

      L1_3 = L1_3 > L2_3 and L1_3

      return L1_3

    end

    L4_2.canInteract = L5_2

    L3_2[1] = L4_2

    L1_2(L2_2, L3_2)

  else

    L1_2 = targetResource

    if "qb-target" == L1_2 then

      L1_2 = exports

      L1_2 = L1_2["qb-target"]

      L2_2 = L1_2

      L1_2 = L1_2.AddGlobalVehicle

      L3_2 = {}

      L4_2 = {}

      L5_2 = {}

      L6_2 = locale

      L7_2 = "Attach speaker"

      L6_2 = L6_2(L7_2)

      L5_2.label = L6_2

      L5_2.icon = "fa-solid fa-paperclip"

      L5_2.num = 1

      function L6_2(A0_3)

        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3

        L1_3 = interactionCheck

        L1_3 = L1_3()

        if not L1_3 then

          return

        end

        L1_3 = VehToNet

        L2_3 = A0_3

        L1_3 = L1_3(L2_3)

        L2_3 = TriggerServerEvent

        L3_3 = "rahe-speakers:server:attachToVehicle"

        L4_3 = L1_3

        L5_3 = GetVehicleClass

        L6_3 = A0_3

        L5_3 = L5_3(L6_3)

        L6_3 = GetEntityRotation

        L7_3 = A0_3

        L6_3, L7_3 = L6_3(L7_3)

        L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)

      end

      L5_2.action = L6_2

      function L6_2(A0_3)

        local L1_3, L2_3, L3_3, L4_3

        L1_3 = GetEntityHealth

        L2_3 = A0_3

        L1_3 = L1_3(L2_3)

        L2_3 = 200

        L1_3 = lib

        L1_3 = L1_3.table

        L1_3 = L1_3.contains

        L2_3 = A0_2

        L3_3 = GetVehicleClass

        L4_3 = A0_3

        L3_3, L4_3 = L3_3(L4_3)

        L1_3 = L1_3 > L2_3 and L1_3

        return L1_3

      end

      L5_2.canInteract = L6_2

      L4_2[1] = L5_2

      L3_2.options = L4_2

      L3_2.distance = 1.7

      L1_2(L2_2, L3_2)

    end

  end

end

function L9_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2

  L0_2 = shConfig

  L0_2 = L0_2.useTargeting

  if not L0_2 then

    return

  end

  L0_2 = targetResource

  if "ox_target" == L0_2 then

    L0_2 = exports

    L0_2 = L0_2.ox_target

    L1_2 = L0_2

    L0_2 = L0_2.removeGlobalVehicle

    L2_2 = {}

    L3_2 = "r-speaker-attach"

    L2_2[1] = L3_2

    L0_2(L1_2, L2_2)

  else

    L0_2 = targetResource

    if "qb-target" == L0_2 then

      L0_2 = exports

      L0_2 = L0_2["qb-target"]

      L1_2 = L0_2

      L0_2 = L0_2.RemoveGlobalVehicle

      L2_2 = {}

      L3_2 = locale

      L4_2 = "Attach speaker"

      L3_2, L4_2 = L3_2(L4_2)

      L2_2[1] = L3_2

      L2_2[2] = L4_2

      L0_2(L1_2, L2_2)

    end

  end

end

function L10_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  L1_2 = targetResource

  if "ox_target" == L1_2 then

    L1_2 = exports

    L1_2 = L1_2.ox_target

    L2_2 = L1_2

    L1_2 = L1_2.removeEntity

    L3_2 = {}

    L4_2 = A0_2

    L3_2[1] = L4_2

    L4_2 = {}

    L5_2 = "r-speaker-detach"

    L4_2[1] = L5_2

    L1_2(L2_2, L3_2, L4_2)

  else

    L1_2 = targetResource

    if "qb-target" == L1_2 then

      L1_2 = exports

      L1_2 = L1_2["qb-target"]

      L2_2 = L1_2

      L1_2 = L1_2.RemoveTargetEntity

      L3_2 = {}

      L4_2 = NetToVeh

      L5_2 = A0_2

      L4_2, L5_2, L6_2 = L4_2(L5_2)

      L3_2[1] = L4_2

      L3_2[2] = L5_2

      L3_2[3] = L6_2

      L4_2 = {}

      L5_2 = locale

      L6_2 = "Detach speaker"

      L5_2, L6_2 = L5_2(L6_2)

      L4_2[1] = L5_2

      L4_2[2] = L6_2

      L1_2(L2_2, L3_2, L4_2)

    end

  end

end

function L11_1()

  local L0_2, L1_2, L2_2

  L0_2 = isCloseToAnotherSpeaker

  L0_2 = L0_2()

  if L0_2 then

    L0_2 = notifyPlayer

    L1_2 = locale

    L2_2 = "You are too close to another speaker."

    L1_2 = L1_2(L2_2)

    L2_2 = "error"

    L0_2(L1_2, L2_2)

    return

  end

  L0_2 = interactionCheck

  L0_2 = L0_2()

  if not L0_2 then

    return

  end

  L0_2 = shConfig

  L0_2 = L0_2.useTargeting

  if L0_2 then

    L0_2 = L9_1

    L0_2()

  end

  L0_2 = L0_1

  L1_2 = L0_2

  L0_2 = L0_2.disable

  L2_2 = true

  L0_2(L1_2, L2_2)

  L0_2 = false

  L6_1 = L0_2

  L0_2 = TriggerServerEvent

  L1_2 = "rahe-speakers:server:dropSpeaker"

  L0_2(L1_2)

end

dropSpeaker = L11_1

function L11_1(A0_2)

  local L1_2, L2_2

  L1_2 = lib

  L1_2 = L1_2.requestAnimDict

  L2_2 = A0_2.animationDict

  L1_2(L2_2)

  L1_2 = CreateThread

  function L2_2()

    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3

    while true do

      L0_3 = L6_1

      if not L0_3 then

        break

      end

      L0_3 = Wait

      L1_3 = 1

      L0_3(L1_3)

      L0_3 = IsEntityPlayingAnim

      L1_3 = cache

      L1_3 = L1_3.ped

      L2_3 = A0_2.animationDict

      L3_3 = A0_2.animationName

      L4_3 = 3

      L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)

      if not L0_3 then

        L0_3 = TaskPlayAnim

        L1_3 = cache

        L1_3 = L1_3.ped

        L2_3 = A0_2.animationDict

        L3_3 = A0_2.animationName

        L4_3 = A0_2.blendInSpeed

        L5_3 = A0_2.blendOutSpeed

        L6_3 = A0_2.duration

        L7_3 = A0_2.flag

        L8_3 = A0_2.playbackRate

        L9_3 = A0_2.lockX

        L10_3 = A0_2.lockY

        L11_3 = A0_2.lockZ

        L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)

      end

    end

    L0_3 = Wait

    L1_3 = 100

    L0_3(L1_3)

    L0_3 = ClearPedTasksImmediately

    L1_3 = cache

    L1_3 = L1_3.ped

    L0_3(L1_3)

  end

  L1_2(L2_2)

end

function L12_1(A0_2, A1_2)

  local L2_2, L3_2

  L2_2 = shConfig

  L2_2 = L2_2.useTargeting

  if not L2_2 then

    L2_2 = vehicleCloseLoop

    L2_2()

    return

  end

  if "direct" == A0_2 or "gizmo" == A0_2 or "both" == A0_2 then

    L2_2 = L8_1

    L3_2 = A1_2

    L2_2(L3_2)

  end

end

function L13_1(A0_2)

  local L1_2, L2_2, L3_2

  L1_2 = true

  L6_1 = L1_2

  L1_2 = CreateThread

  function L2_2()

    local L0_3, L1_3, L2_3

    while true do

      L0_3 = L6_1

      if not L0_3 then

        break

      end

      L0_3 = Wait

      L1_3 = 1

      L0_3(L1_3)

      L0_3 = IsPedGettingIntoAVehicle

      L1_3 = cache

      L1_3 = L1_3.ped

      L0_3 = L0_3(L1_3)

      if L0_3 then

        L0_3 = notifyPlayer

        L1_3 = locale

        L2_3 = "You can't enter a vehicle while holding a speaker."

        L1_3 = L1_3(L2_3)

        L2_3 = "error"

        L0_3(L1_3, L2_3)

        L0_3 = ClearPedTasksImmediately

        L1_3 = cache

        L1_3 = L1_3.ped

        L0_3(L1_3)

      end

    end

  end

  L1_2(L2_2)

  L1_2 = CreateThread

  function L2_2()

    local L0_3, L1_3, L2_3, L3_3

    L0_3 = Wait

    L1_3 = 500

    L0_3(L1_3)

    L0_3 = L0_1

    L1_3 = L0_3

    L0_3 = L0_3.disable

    L2_3 = false

    L0_3(L1_3, L2_3)

    L0_3 = showTextUI

    L1_3 = locale

    L2_3 = "[%s] Drop speaker"

    L3_3 = L0_1.currentKey

    L1_3 = L1_3(L2_3, L3_3)

    L2_3 = {}

    L3_3 = clConfig

    L3_3 = L3_3.interactionUiPosition

    L2_3.position = L3_3

    L3_3 = clConfig

    L3_3 = L3_3.interactIcon

    L2_3.icon = L3_3

    L0_3(L1_3, L2_3)

    L0_3 = Wait

    L1_3 = 1500

    L0_3(L1_3)

    L0_3 = hideTextUI

    L0_3()

  end

  L1_2(L2_2)

  L1_2 = A0_2.animationData

  if L1_2 then

    L1_2 = L11_1

    L2_2 = A0_2.animationData

    L1_2(L2_2)

  end

  L1_2 = L12_1

  L2_2 = A0_2.vehicleAttach

  L3_2 = A0_2.vehicleClasses

  L1_2(L2_2, L3_2)

end

function L14_1()

  local L0_2, L1_2

  L0_2 = CreateThread

  function L1_2()

    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3

    L0_3 = false

    L1_3 = nil

    while true do

      L2_3 = L6_1

      if not L2_3 then

        break

      end

      L2_3 = Wait

      L3_3 = 500

      L2_3(L3_3)

      L2_3 = GetEntityCoords

      L3_3 = cache

      L3_3 = L3_3.ped

      L2_3 = L2_3(L3_3)

      L3_3 = getNearestVehicle

      L4_3 = L2_3.x

      L5_3 = L2_3.y

      L6_3 = L2_3.z

      L7_3 = 0.75

      L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)

      if L3_3 then

        L4_1 = L3_3

        L4_3 = GetDisplayNameFromVehicleModel

        L5_3 = GetEntityModel

        L6_3 = L3_3

        L5_3, L6_3, L7_3, L8_3 = L5_3(L6_3)

        L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)

        if L1_3 ~= L4_3 then

          L1_3 = L4_3

          L0_3 = false

          L5_3 = hideTextUI

          L5_3()

        end

        if not L0_3 then

          L0_3 = true

          L5_3 = showTextUI

          L6_3 = locale

          L7_3 = "[G] Attach to %s"

          L8_3 = L4_3

          L6_3 = L6_3(L7_3, L8_3)

          L7_3 = {}

          L8_3 = clConfig

          L8_3 = L8_3.attachToVehicleUiPosition

          L7_3.position = L8_3

          L8_3 = clConfig

          L8_3 = L8_3.attachToVehicleIcon

          L7_3.icon = L8_3

          L5_3(L6_3, L7_3)

          L5_3 = L1_1

          L6_3 = L5_3

          L5_3 = L5_3.disable

          L7_3 = false

          L5_3(L6_3, L7_3)

        end

      else

        if L0_3 then

          L0_3 = false

          L4_3 = hideTextUI

          L4_3()

          L4_3 = L1_1

          L5_3 = L4_3

          L4_3 = L4_3.disable

          L6_3 = true

          L4_3(L5_3, L6_3)

        end

        L4_3 = false

        L4_1 = L4_3

      end

    end

    L2_3 = false

    L4_1 = L2_3

    if L0_3 then

      L2_3 = hideTextUI

      L2_3()

    end

    L2_3 = L1_1

    L3_3 = L2_3

    L2_3 = L2_3.disable

    L4_3 = true

    L2_3(L3_3, L4_3)

  end

  L0_2(L1_2)

end

vehicleCloseLoop = L14_1

L14_1 = RegisterNetEvent

L15_1 = "rahe-speakers:client:carrySpeaker"

function L16_1(A0_2)

  local L1_2, L2_2

  L1_2 = L13_1

  L2_2 = A0_2

  L1_2(L2_2)

end

L14_1(L15_1, L16_1)

L14_1 = {}

L15_1 = {}

L16_1 = {}

L17_1 = false

L18_1 = CreateThread

function L19_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  while true do

    L0_2 = Wait

    L1_2 = 1000

    L0_2(L1_2)

    L0_2 = ipairs

    L1_2 = L14_1

    L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)

    for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do

      L6_2 = L15_1

      L6_2 = L6_2[L5_2]

      if L6_2 then

        L6_2 = DoesEntityExist

        L7_2 = L15_1

        L7_2 = L7_2[L5_2]

        L6_2 = L6_2(L7_2)

        if L6_2 then

      end

      else

        L6_2 = NetworkDoesEntityExistWithNetworkId

        L7_2 = L5_2

        L6_2 = L6_2(L7_2)

        if not L6_2 then

          L6_2 = L15_1

          L6_2[L5_2] = false

        else

          L6_2 = NetworkGetEntityFromNetworkId

          L7_2 = L5_2

          L6_2 = L6_2(L7_2)

          if not L6_2 or "" == L6_2 or 0 == L6_2 then

            L7_2 = L15_1

            L7_2[L5_2] = false

          end

          L7_2 = L15_1

          L7_2[L5_2] = L6_2

        end

      end

    end

  end

end

L18_1(L19_1)

L18_1 = CreateThread

function L19_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L0_2 = shConfig

  L0_2 = L0_2.useTargeting

  if L0_2 then

    return

  end

  while true do

    L0_2 = GetEntityCoords

    L1_2 = cache

    L1_2 = L1_2.ped

    L0_2 = L0_2(L1_2)

    L1_2 = L17_1

    if L1_2 then

    else

      L1_2 = pairs

      L2_2 = L15_1

      L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

      for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

        L7_2 = GetEntityCoords

        L8_2 = L6_2

        L7_2 = L7_2(L8_2)

        L7_2 = L0_2 - L7_2

        L7_2 = #L7_2

        if L7_2 < 2.0 then

          L5_1 = L6_2

          L8_2 = L2_1.disabled

          if L8_2 then

            L8_2 = L2_1

            L9_2 = L8_2

            L8_2 = L8_2.disable

            L10_2 = false

            L8_2(L9_2, L10_2)

          end

        else

          L8_2 = false

          L5_1 = L8_2

          L8_2 = L2_1.disabled

          if not L8_2 then

            L8_2 = L2_1

            L9_2 = L8_2

            L8_2 = L8_2.disable

            L10_2 = true

            L8_2(L9_2, L10_2)

          end

        end

      end

    end

    L1_2 = Wait

    L2_2 = 2000

    L1_2(L2_2)

  end

end

L18_1(L19_1)

L18_1 = RegisterNetEvent

L19_1 = "rahe-speakers:client:attachedToVehicle"

function L20_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  L2_2 = L16_1

  L2_2[A0_2] = A1_2

  L2_2 = table

  L2_2 = L2_2.insert

  L3_2 = L14_1

  L4_2 = A0_2

  L2_2(L3_2, L4_2)

  L2_2 = shConfig

  L2_2 = L2_2.useTargeting

  if L2_2 then

    L2_2 = L7_1

    L3_2 = A0_2

    L2_2(L3_2)

  end

end

L18_1(L19_1, L20_1)

L18_1 = RegisterNetEvent

L19_1 = "rahe-speakers:client:speakerAttached"

function L20_1()

  local L0_2, L1_2, L2_2

  L0_2 = false

  L6_1 = L0_2

  L0_2 = L0_1

  L1_2 = L0_2

  L0_2 = L0_2.disable

  L2_2 = true

  L0_2(L1_2, L2_2)

  L0_2 = L9_1

  L0_2()

end

L18_1(L19_1, L20_1)

L18_1 = RegisterNetEvent

L19_1 = "rahe-speakers:client:detachedFromVehicle"

function L20_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = L16_1

  L1_2[A0_2] = nil

  L1_2 = pairs

  L2_2 = L14_1

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    if L6_2 == A0_2 then

      L7_2 = table

      L7_2 = L7_2.remove

      L8_2 = L14_1

      L9_2 = L5_2

      L7_2(L8_2, L9_2)

    end

  end

  L1_2 = L15_1

  L1_2[A0_2] = nil

  L1_2 = shConfig

  L1_2 = L1_2.useTargeting

  if L1_2 then

    L1_2 = L10_1

    L2_2 = A0_2

    L1_2(L2_2)

  end

end

L18_1(L19_1, L20_1)

L18_1 = CreateThread

function L19_1()

  local L0_2, L1_2, L2_2

  L0_2 = lib

  L0_2 = L0_2.onCache

  L1_2 = "vehicle"

  function L2_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3, L5_3

    L1_3 = false ~= A0_3

    L17_1 = L1_3

    L1_3 = L17_1

    if not L1_3 then

      L1_3 = L3_1

      L2_3 = L1_3

      L1_3 = L1_3.disable

      L3_3 = true

      L1_3(L2_3, L3_3)

      L1_3 = L2_1

      L2_3 = L1_3

      L1_3 = L1_3.disable

      L3_3 = true

      L1_3(L2_3, L3_3)

      L3_1.speakerId = nil

    end

    L1_3 = L17_1

    if L1_3 then

      L1_3 = VehToNet

      L2_3 = A0_3

      L1_3 = L1_3(L2_3)

      L2_3 = VehToNet

      L3_3 = A0_3

      L2_3 = L2_3(L3_3)

      L3_3 = L16_1

      L2_3 = L3_3[L2_3]

      if not L2_3 then

        L3_1.speakerId = nil

        return

      end

      L3_3 = setInteractKeybindDisabled

      L4_3 = true

      L3_3(L4_3)

      L3_3 = L3_1

      L4_3 = L3_3

      L3_3 = L3_3.disable

      L5_3 = false

      L3_3(L4_3, L5_3)

      L3_1.speakerId = L2_3

    end

  end

  L0_2(L1_2, L2_2)

end

L18_1(L19_1)


           

           

           

           

           

           

           


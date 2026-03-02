           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

L0_1 = {}

L1_1 = {}

L2_1 = {}

L3_1 = CreateThread

function L4_1()

  local L0_2, L1_2

  L0_2 = Wait

  L1_2 = 1000

  L0_2(L1_2)

  L0_2 = TriggerServerEvent

  L1_2 = "rahe-speakers:server:requestAttachRegistry"

  L0_2(L1_2)

end

L3_1(L4_1)

L3_1 = RegisterNetEvent

L4_1 = "rahe-speakers:client:receiveAttachRegistry"

function L5_1(A0_2)

  local L1_2

  L0_1 = A0_2

end

L3_1(L4_1, L5_1)

L3_1 = RegisterNetEvent

L4_1 = "rahe-speakers:client:updateRegistry"

function L5_1(A0_2, A1_2)

  local L2_2

  L2_2 = L0_1

  L2_2[A0_2] = A1_2

end

L3_1(L4_1, L5_1)

function L3_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2

  L2_2 = GetPlayerFromServerId

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  L3_2 = GetPlayerPed

  L4_2 = L2_2

  L3_2 = L3_2(L4_2)

  L4_2 = DoesEntityExist

  L5_2 = L3_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    return

  end

  L4_2 = IsEntityVisible

  L5_2 = L3_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    return

  end

  L4_2 = GetEntityCoords

  L5_2 = L3_2

  L4_2 = L4_2(L5_2)

  L5_2 = pairs

  L6_2 = A1_2

  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)

  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do

    L11_2 = L10_2.handle

    if L11_2 then

      L11_2 = DoesEntityExist

      L12_2 = L10_2.handle

      L11_2 = L11_2(L12_2)

      if L11_2 then

    end

    else

      L12_2 = L10_2.name

      L11_2 = L0_1

      L11_2 = L11_2[L12_2]

      if not L11_2 then

      else

        L12_2 = lib

        L12_2 = L12_2.requestModel

        L13_2 = L11_2.model

        L12_2(L13_2)

        L12_2 = CreateObjectNoOffset

        L13_2 = L11_2.model

        L14_2 = L4_2.x

        L15_2 = L4_2.y

        L16_2 = L4_2.z

        L17_2 = false

        L18_2 = false

        L19_2 = false

        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)

        L10_2.handle = L12_2

        L12_2 = SetEntityAsMissionEntity

        L13_2 = L10_2.handle

        L14_2 = true

        L15_2 = true

        L12_2(L13_2, L14_2, L15_2)

        L12_2 = SetEntityCollision

        L13_2 = L10_2.handle

        L14_2 = false

        L15_2 = false

        L12_2(L13_2, L14_2, L15_2)

        L12_2 = L11_2.offset

        L13_2 = L11_2.rotation

        L14_2 = AttachEntityToEntity

        L15_2 = L10_2.handle

        L16_2 = L3_2

        L17_2 = GetPedBoneIndex

        L18_2 = L3_2

        L19_2 = L11_2.bone

        L17_2 = L17_2(L18_2, L19_2)

        L18_2 = L12_2.x

        L19_2 = L12_2.y

        L20_2 = L12_2.z

        L21_2 = L13_2.x

        L22_2 = L13_2.y

        L23_2 = L13_2.z

        L24_2 = true

        L25_2 = true

        L26_2 = false

        L27_2 = true

        L28_2 = 1

        L29_2 = true

        L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)

        L14_2 = SetModelAsNoLongerNeeded

        L15_2 = L11_2.model

        L14_2(L15_2)

      end

    end

  end

end

L4_1 = RegisterNetEvent

L5_1 = "rahe-speakers:client:attachObject"

function L6_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  L2_2 = L2_1

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    L2_2 = L2_1

    L3_2 = {}

    L2_2[A0_2] = L3_2

  end

  L2_2 = table

  L2_2 = L2_2.insert

  L3_2 = L2_1

  L3_2 = L3_2[A0_2]

  L4_2 = {}

  L4_2.name = A1_2

  L2_2(L3_2, L4_2)

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L2_2 = L3_1

  L3_2 = A0_2

  L4_2 = L2_1

  L4_2 = L4_2[A0_2]

  L2_2(L3_2, L4_2)

end

L4_1(L5_1, L6_1)

function L4_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L2_2 = L2_1

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    L2_2 = false

    return L2_2

  end

  L2_2 = pairs

  L3_2 = L2_1

  L3_2 = L3_2[A0_2]

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = L7_2.name

    if L8_2 == A1_2 then

      L8_2 = L7_2.handle

      return L8_2

    end

  end

end

getAttachedEntityIdHandleByKey = L4_1

L4_1 = RegisterNetEvent

L5_1 = "rahe-speakers:client:detachObject"

function L6_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L2_2 = L2_1

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L2_2 = pairs

  L3_2 = L2_1

  L3_2 = L3_2[A0_2]

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = L7_2.handle

    if L8_2 then

      L8_2 = DoesEntityExist

      L9_2 = L7_2.handle

      L8_2 = L8_2(L9_2)

      if L8_2 then

        L8_2 = SetEntityAsMissionEntity

        L9_2 = L7_2.handle

        L10_2 = true

        L11_2 = true

        L8_2(L9_2, L10_2, L11_2)

        L8_2 = DeleteEntity

        L9_2 = L7_2.handle

        L8_2(L9_2)

      end

    end

    L8_2 = L7_2.name

    if L8_2 == A1_2 then

      L8_2 = table

      L8_2 = L8_2.remove

      L9_2 = L2_1

      L9_2 = L9_2[A0_2]

      L10_2 = L6_2

      L8_2(L9_2, L10_2)

    end

  end

end

L4_1(L5_1, L6_1)

L4_1 = CreateThread

function L5_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L0_2 = GetActivePlayers

  L0_2 = L0_2()

  L1_2 = pairs

  L2_2 = L0_2

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = GetPlayerServerId

    L8_2 = L6_2

    L7_2 = L7_2(L8_2)

    L8_2 = L1_1

    L8_2[L7_2] = true

  end

end

L4_1(L5_1)

L4_1 = RegisterNetEvent

L5_1 = "onPlayerJoining"

function L6_1(A0_2)

  local L1_2

  L1_2 = L1_1

  L1_2[A0_2] = true

end

L4_1(L5_1, L6_1)

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L1_2 = L2_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L2_2 = pairs

  L3_2 = L1_2

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = L7_2.handle

    if L8_2 then

      L8_2 = DoesEntityExist

      L9_2 = L7_2.handle

      L8_2 = L8_2(L9_2)

      if L8_2 then

        L8_2 = SetEntityAsMissionEntity

        L9_2 = L7_2.handle

        L10_2 = true

        L11_2 = true

        L8_2(L9_2, L10_2, L11_2)

        L8_2 = DeleteEntity

        L9_2 = L7_2.handle

        L8_2(L9_2)

      end

    end

    L7_2.handle = nil

  end

end

L5_1 = RegisterNetEvent

L6_1 = "onPlayerDropped"

function L7_1(A0_2)

  local L1_2, L2_2

  L1_2 = L1_1

  L1_2[A0_2] = nil

  L1_2 = L4_1

  L2_2 = A0_2

  L1_2(L2_2)

end

L5_1(L6_1, L7_1)

function L5_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L0_2 = pairs

  L1_2 = L1_1

  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)

  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do

    L6_2 = L2_1

    L6_2 = L6_2[L4_2]

    if not L6_2 then

    else

      L7_2 = L3_1

      L8_2 = L4_2

      L9_2 = L6_2

      L7_2(L8_2, L9_2)

    end

  end

end

L6_1 = CreateThread

function L7_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2

  while true do

    L0_2 = Wait

    L1_2 = 4000

    L0_2(L1_2)

    L0_2 = pcall

    function L1_2()

      local L0_3, L1_3

      L0_3 = L5_1

      L0_3()

    end

    L0_2, L1_2 = L0_2(L1_2)

    if not L0_2 then

      L2_2 = print

      L3_2 = "entity attachment loop failed"

      L4_2 = L1_2

      L2_2(L3_2, L4_2)

    end

  end

end

L6_1(L7_1)

L6_1 = {}

L7_1 = {}

function L8_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2

  L2_2 = DoesEntityExist

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = IsEntityVisible

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = A1_2.handle

  if L2_2 then

    L2_2 = DoesEntityExist

    L3_2 = A1_2.handle

    L2_2 = L2_2(L3_2)

    if L2_2 then

      return

    end

  end

  L2_2 = GetEntityCoords

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  L3_2 = lib

  L3_2 = L3_2.requestModel

  L4_2 = A1_2[1]

  L3_2(L4_2)

  L3_2 = CreateObjectNoOffset

  L4_2 = A1_2[1]

  L5_2 = L2_2.x

  L6_2 = L2_2.y

  L7_2 = L2_2.z

  L8_2 = false

  L9_2 = false

  L10_2 = false

  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)

  A1_2.handle = L3_2

  L3_2 = SetEntityAsMissionEntity

  L4_2 = A1_2.handle

  L5_2 = true

  L6_2 = true

  L3_2(L4_2, L5_2, L6_2)

  L3_2 = SetEntityCollision

  L4_2 = A1_2.handle

  L5_2 = false

  L6_2 = false

  L3_2(L4_2, L5_2, L6_2)

  L3_2 = A1_2[2]

  L4_2 = A1_2[3]

  L5_2 = AttachEntityToEntity

  L6_2 = A1_2.handle

  L7_2 = A0_2

  L8_2 = 0

  L9_2 = L3_2.x

  L10_2 = L3_2.y

  L11_2 = L3_2.z

  L12_2 = L4_2.x

  L13_2 = L4_2.y

  L14_2 = L4_2.z

  L15_2 = false

  L16_2 = false

  L17_2 = false

  L18_2 = false

  L19_2 = 0

  L20_2 = true

  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)

  L5_2 = SetModelAsNoLongerNeeded

  L6_2 = A1_2[1]

  L5_2(L6_2)

end

function L9_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = A0_2.handle

  if L1_2 then

    L1_2 = DoesEntityExist

    L2_2 = A0_2.handle

    L1_2 = L1_2(L2_2)

    if L1_2 then

      L1_2 = SetEntityAsMissionEntity

      L2_2 = A0_2.handle

      L3_2 = true

      L4_2 = true

      L1_2(L2_2, L3_2, L4_2)

      L1_2 = DeleteEntity

      L2_2 = A0_2.handle

      L1_2(L2_2)

    end

  end

  A0_2.handle = nil

end

function L10_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L0_2 = pairs

  L1_2 = L6_1

  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)

  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do

    L6_2 = DoesEntityExist

    L7_2 = L4_2

    L6_2 = L6_2(L7_2)

    if not L6_2 then

      L6_2 = L9_1

      L7_2 = L5_2

      L6_2(L7_2)

    else

      L6_2 = L8_1

      L7_2 = L4_2

      L8_2 = L5_2

      L6_2(L7_2, L8_2)

    end

  end

end

L11_1 = CreateThread

function L12_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2

  while true do

    L0_2 = pcall

    function L1_2()

      local L0_3, L1_3

      L0_3 = L10_1

      L0_3()

    end

    L0_2, L1_2 = L0_2(L1_2)

    if not L0_2 then

      L2_2 = print

      L3_2 = "vehicle object attachment loop failed"

      L4_2 = L1_2

      L2_2(L3_2, L4_2)

    end

    L2_2 = Wait

    L3_2 = 500

    L2_2(L3_2)

  end

end

L11_1(L12_1)

L11_1 = AddStateBagChangeHandler

L12_1 = "raObjectToVehicle"

L13_1 = nil

function L14_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2

  L3_2 = GetEntityFromStateBagName

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  if not L3_2 or 0 == L3_2 then

    return

  end

  L4_2 = L6_1

  L4_2 = L4_2[L3_2]

  if L4_2 then

    L4_2 = L6_1

    L4_2 = L4_2[L3_2]

    L4_2 = L4_2.handle

    if L4_2 then

      L4_2 = DoesEntityExist

      L5_2 = L6_1

      L5_2 = L5_2[L3_2]

      L5_2 = L5_2.handle

      L4_2 = L4_2(L5_2)

      if L4_2 then

        L4_2 = L9_1

        L5_2 = L6_1

        L5_2 = L5_2[L3_2]

        L4_2(L5_2)

      end

    end

  end

  L4_2 = L6_1

  L4_2[L3_2] = A2_2

end

L11_1(L12_1, L13_1, L14_1)

L11_1 = lib

L11_1 = L11_1.callback

L11_1 = L11_1.register

L12_1 = "rahe-speakers:client:getSpeakerAttachOption"

function L13_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = {}

  L2_2 = {}

  L2_2.value = "direct"

  L3_2 = locale

  L4_2 = "Attach directly to vehicle"

  L3_2 = L3_2(L4_2)

  L2_2.label = L3_2

  L3_2 = {}

  L3_2.value = "gizmo"

  L4_2 = locale

  L5_2 = "Attach to vehicle using gizmo"

  L4_2 = L4_2(L5_2)

  L3_2.label = L4_2

  L1_2[1] = L2_2

  L1_2[2] = L3_2

  L2_2 = lib

  L2_2 = L2_2.inputDialog

  L3_2 = locale

  L4_2 = "Attach method"

  L3_2 = L3_2(L4_2)

  L4_2 = {}

  L5_2 = {}

  L5_2.type = "select"

  L6_2 = locale

  L7_2 = "Attach method"

  L6_2 = L6_2(L7_2)

  L5_2.label = L6_2

  L6_2 = locale

  L7_2 = "How would you like to attach the speaker."

  L6_2 = L6_2(L7_2)

  L5_2.description = L6_2

  L5_2.options = L1_2

  L5_2.default = "direct"

  L5_2.required = true

  L4_2[1] = L5_2

  return L2_2(L3_2, L4_2)

end

L11_1(L12_1, L13_1)

L11_1 = AddEventHandler

L12_1 = "onResourceStop"

function L13_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L1_2 = GetCurrentResourceName

  L1_2 = L1_2()

  if A0_2 ~= L1_2 then

    return

  end

  L1_2 = pairs

  L2_2 = L1_1

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L4_1

    L8_2 = L5_2

    L7_2(L8_2)

  end

  L1_2 = pairs

  L2_2 = L6_1

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L9_1

    L8_2 = L6_2

    L7_2(L8_2)

  end

end

L11_1(L12_1, L13_1)


           

           

           

           

           

           

           


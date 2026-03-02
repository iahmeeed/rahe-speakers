           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

L0_1 = nil

L1_1 = nil

L2_1 = nil

L3_1 = nil

L4_1 = nil

L5_1 = nil

function L6_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = showTextUI

  L2_2 = locale

  L3_2 = [[

[Z] Move   

  [R] Rotate   

  [ENTER] Save    

  [ESC] Cancel    

  [RMB] Look around]]

  L2_2, L3_2, L4_2 = L2_2(L3_2)

  L1_2(L2_2, L3_2, L4_2)

  L0_1 = A0_2

  L1_2 = GetEntityCoords

  L2_2 = L0_1

  L1_2 = L1_2(L2_2)

  L2_1 = L1_2

  L1_2 = GetEntityRotation

  L2_2 = L0_1

  L1_2 = L1_2(L2_2)

  L3_1 = L1_2

  L1_2 = SendNUIMessage

  L2_2 = {}

  L2_2.action = "setGizmoEntity"

  L3_2 = {}

  L4_2 = L0_1

  L3_2.handle = L4_2

  L4_2 = L2_1

  L3_2.position = L4_2

  L4_2 = L3_1

  L3_2.rotation = L4_2

  L2_2.data = L3_2

  L1_2(L2_2)

  L1_2 = SetNuiFocus

  L2_2 = true

  L3_2 = true

  L1_2(L2_2, L3_2)

  L1_2 = SetNuiFocusKeepInput

  L2_2 = true

  L1_2(L2_2)

  L1_2 = CreateThread

  function L2_2()

    local L0_3, L1_3, L2_3, L3_3

    while true do

      L0_3 = L0_1

      if not L0_3 then

        break

      end

      L0_3 = SendNUIMessage

      L1_3 = {}

      L1_3.action = "setCameraPosition"

      L2_3 = {}

      L3_3 = GetFinalRenderedCamCoord

      L3_3 = L3_3()

      L2_3.position = L3_3

      L3_3 = GetFinalRenderedCamRot

      L3_3 = L3_3()

      L2_3.rotation = L3_3

      L1_3.data = L2_3

      L0_3(L1_3)

      L0_3 = Wait

      L1_3 = 0

      L0_3(L1_3)

    end

  end

  L1_2(L2_2)

  L1_2 = CreateThread

  function L2_2()

    local L0_3, L1_3, L2_3, L3_3

    while true do

      L0_3 = L0_1

      if not L0_3 then

        break

      end

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 0

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 1

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 2

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 16

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 17

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 22

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 23

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 24

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 25

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 26

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 36

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 37

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 44

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 47

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 55

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 69

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 81

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 82

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 91

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 92

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 99

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 106

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 114

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 115

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 121

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 122

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 135

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 140

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 142

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 199

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 200

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 245

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 257

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 30

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = DisableControlAction

      L1_3 = 0

      L2_3 = 31

      L3_3 = true

      L0_3(L1_3, L2_3, L3_3)

      L0_3 = IsDisabledControlPressed

      L1_3 = 0

      L2_3 = 25

      L0_3 = L0_3(L1_3, L2_3)

      if L0_3 then

        L0_3 = EnableControlAction

        L1_3 = 0

        L2_3 = 1

        L3_3 = true

        L0_3(L1_3, L2_3, L3_3)

        L0_3 = EnableControlAction

        L1_3 = 0

        L2_3 = 2

        L3_3 = true

        L0_3(L1_3, L2_3, L3_3)

        L0_3 = EnableControlAction

        L1_3 = 0

        L2_3 = 30

        L3_3 = true

        L0_3(L1_3, L2_3, L3_3)

        L0_3 = EnableControlAction

        L1_3 = 0

        L2_3 = 31

        L3_3 = true

        L0_3(L1_3, L2_3, L3_3)

        L0_3 = EnableControlAction

        L1_3 = 0

        L2_3 = 22

        L3_3 = true

        L0_3(L1_3, L2_3, L3_3)

        L0_3 = EnableControlAction

        L1_3 = 0

        L2_3 = 23

        L3_3 = true

        L0_3(L1_3, L2_3, L3_3)

      end

      L0_3 = Wait

      L1_3 = 0

      L0_3(L1_3)

    end

    L0_3 = hideTextUI

    L0_3()

  end

  L1_2(L2_2)

end

L7_1 = RegisterNUICallback

L8_1 = "moveEntity"

function L9_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = A1_2

  L3_2 = "ok"

  L2_2(L3_2)

  L2_2 = A0_2.handle

  if not L2_2 then

    return

  end

  L2_2 = DoesEntityExist

  L3_2 = A0_2.handle

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = SetEntityCoords

  L3_2 = A0_2.handle

  L4_2 = A0_2.position

  L4_2 = L4_2.x

  L5_2 = A0_2.position

  L5_2 = L5_2.y

  L6_2 = A0_2.position

  L6_2 = L6_2.z

  L2_2(L3_2, L4_2, L5_2, L6_2)

  L2_2 = SetEntityRotation

  L3_2 = A0_2.handle

  L4_2 = A0_2.rotation

  L4_2 = L4_2.x

  L5_2 = A0_2.rotation

  L5_2 = L5_2.y

  L6_2 = A0_2.rotation

  L6_2 = L6_2.z

  L2_2(L3_2, L4_2, L5_2, L6_2)

end

L7_1(L8_1, L9_1)

L7_1 = RegisterNUICallback

L8_1 = "saveEntity"

function L9_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L2_2 = A1_2

  L3_2 = "ok"

  L2_2(L3_2)

  L2_2 = L1_1

  L3_2 = L2_2

  L2_2 = L2_2.resolve

  L4_2 = {}

  L5_2 = GetEntityCoords

  L6_2 = L0_1

  L5_2 = L5_2(L6_2)

  L6_2 = GetEntityRotation

  L7_2 = L0_1

  L6_2, L7_2 = L6_2(L7_2)

  L4_2[1] = L5_2

  L4_2[2] = L6_2

  L4_2[3] = L7_2

  L2_2(L3_2, L4_2)

  L2_2 = nil

  L0_1 = L2_2

  L2_2 = SetNuiFocus

  L3_2 = false

  L4_2 = false

  L2_2(L3_2, L4_2)

  L2_2 = SetNuiFocusKeepInput

  L3_2 = false

  L2_2(L3_2)

  L2_2 = SendNUIMessage

  L3_2 = {}

  L3_2.action = "setGizmoEntity"

  L4_2 = {}

  L3_2.data = L4_2

  L2_2(L3_2)

  L2_2 = nil

  L1_1 = L2_2

end

L7_1(L8_1, L9_1)

L7_1 = RegisterNUICallback

L8_1 = "cancel"

function L9_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2

  L2_2 = A1_2

  L3_2 = "ok"

  L2_2(L3_2)

  L2_2 = L1_1

  L3_2 = L2_2

  L2_2 = L2_2.resolve

  L4_2 = false

  L2_2(L3_2, L4_2)

  L2_2 = SetNuiFocus

  L3_2 = false

  L4_2 = false

  L2_2(L3_2, L4_2)

  L2_2 = SetNuiFocusKeepInput

  L3_2 = false

  L2_2(L3_2)

  L2_2 = SendNUIMessage

  L3_2 = {}

  L3_2.action = "setGizmoEntity"

  L4_2 = {}

  L3_2.data = L4_2

  L2_2(L3_2)

  L2_2 = L4_1

  if "attach" == L2_2 then

    L2_2 = cache

    L2_2 = L2_2.ped

    L3_2 = vector3

    L4_2 = L5_1.xCoord

    L5_2 = L5_1.yCoord

    L6_2 = L5_1.zCoord

    L3_2 = L3_2(L4_2, L5_2, L6_2)

    L4_2 = vector3

    L5_2 = L5_1.xRotation

    L6_2 = L5_1.yRotation

    L7_2 = L5_1.zRotation

    L4_2 = L4_2(L5_2, L6_2, L7_2)

    L5_2 = AttachEntityToEntity

    L6_2 = L0_1

    L7_2 = L2_2

    L8_2 = GetPedBoneIndex

    L9_2 = L2_2

    L10_2 = L5_1.bone

    L8_2 = L8_2(L9_2, L10_2)

    L9_2 = L3_2.x

    L10_2 = L3_2.y

    L11_2 = L3_2.z

    L12_2 = L4_2.x

    L13_2 = L4_2.y

    L14_2 = L4_2.z

    L15_2 = true

    L16_2 = true

    L17_2 = false

    L18_2 = true

    L19_2 = 1

    L20_2 = true

    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)

    L5_2 = {}

    L5_1 = L5_2

  end

  L2_2 = nil

  L0_1 = L2_2

  L2_2 = nil

  L1_1 = L2_2

end

L7_1(L8_1, L9_1)

L7_1 = lib

L7_1 = L7_1.callback

L7_1 = L7_1.register

L8_1 = "rahe-speakers:client:getAttachOffset"

function L9_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2

  L3_2 = L1_1

  if L3_2 then

    L3_2 = L1_1

    L4_2 = L3_2

    L3_2 = L3_2.resolve

    L5_2 = false

    L3_2(L4_2, L5_2)

    L3_2 = nil

    L1_1 = L3_2

  end

  L3_2 = getAttachedEntityIdHandleByKey

  L4_2 = A0_2

  L5_2 = A1_2.key

  L3_2 = L3_2(L4_2, L5_2)

  if L3_2 then

    L4_2 = DoesEntityExist

    L5_2 = L3_2

    L4_2 = L4_2(L5_2)

    if L4_2 then

      goto lbl_23

    end

  end

  L4_2 = false

  do return L4_2 end

  ::lbl_23::

  L4_2 = "attach"

  L4_1 = L4_2

  L5_1 = A1_2

  L4_2 = DetachEntity

  L5_2 = L3_2

  L4_2(L5_2)

  L4_2 = PlaceObjectOnGroundProperly

  L5_2 = L3_2

  L4_2(L5_2)

  L4_2 = promise

  L5_2 = L4_2

  L4_2 = L4_2.new

  L4_2 = L4_2(L5_2)

  L1_1 = L4_2

  L4_2 = L6_1

  L5_2 = L3_2

  L4_2(L5_2)

  L4_2 = Citizen

  L4_2 = L4_2.Await

  L5_2 = L1_1

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L5_2 = false

    return L5_2

  end

  L5_2 = NetToVeh

  L6_2 = A2_2

  L5_2 = L5_2(L6_2)

  L6_2 = IsEntityTouchingEntity

  L7_2 = L3_2

  L8_2 = L5_2

  L6_2 = L6_2(L7_2, L8_2)

  if not L6_2 then

    L6_2 = cache

    L6_2 = L6_2.ped

    L7_2 = vector3

    L8_2 = L5_1.xCoord

    L9_2 = L5_1.yCoord

    L10_2 = L5_1.zCoord

    L7_2 = L7_2(L8_2, L9_2, L10_2)

    L8_2 = vector3

    L9_2 = L5_1.xRotation

    L10_2 = L5_1.yRotation

    L11_2 = L5_1.zRotation

    L8_2 = L8_2(L9_2, L10_2, L11_2)

    L9_2 = AttachEntityToEntity

    L10_2 = L3_2

    L11_2 = L6_2

    L12_2 = GetPedBoneIndex

    L13_2 = L6_2

    L14_2 = L5_1.bone

    L12_2 = L12_2(L13_2, L14_2)

    L13_2 = L7_2.x

    L14_2 = L7_2.y

    L15_2 = L7_2.z

    L16_2 = L8_2.x

    L17_2 = L8_2.y

    L18_2 = L8_2.z

    L19_2 = true

    L20_2 = true

    L21_2 = false

    L22_2 = true

    L23_2 = 1

    L24_2 = true

    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)

    L9_2 = notifyPlayer

    L10_2 = locale

    L11_2 = "The speaker must be in contact with the vehicle."

    L10_2 = L10_2(L11_2)

    L11_2 = "error"

    L9_2(L10_2, L11_2)

    L9_2 = false

    return L9_2

  end

  L6_2 = L4_2[1]

  L7_2 = L4_2[2]

  L8_2 = GetOffsetFromEntityGivenWorldCoords

  L9_2 = L5_2

  L10_2 = L6_2.x

  L11_2 = L6_2.y

  L12_2 = L6_2.z

  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)

  L9_2 = GetEntityRotation

  L10_2 = L5_2

  L9_2 = L9_2(L10_2)

  L10_2 = vector3

  L11_2 = L7_2.x

  L12_2 = L9_2.x

  L11_2 = L11_2 - L12_2

  L11_2 = L11_2 + 360

  L11_2 = L11_2 % 360

  L12_2 = L7_2.y

  L13_2 = L9_2.y

  L12_2 = L12_2 - L13_2

  L12_2 = L12_2 + 360

  L12_2 = L12_2 % 360

  L13_2 = L7_2.z

  L14_2 = L9_2.z

  L13_2 = L13_2 - L14_2

  L13_2 = L13_2 + 360

  L13_2 = L13_2 % 360

  L10_2 = L10_2(L11_2, L12_2, L13_2)

  L11_2 = {}

  L12_2 = L8_2

  L13_2 = L10_2

  L11_2[1] = L12_2

  L11_2[2] = L13_2

  return L11_2

end

L7_1(L8_1, L9_1)

L7_1 = lib

L7_1 = L7_1.callback

L7_1 = L7_1.register

L8_1 = "rahe-speakers:client:getNewCoords"

function L9_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  L2_2 = L1_1

  if L2_2 then

    L2_2 = L1_1

    L3_2 = L2_2

    L2_2 = L2_2.resolve

    L4_2 = false

    L2_2(L3_2, L4_2)

    L2_2 = nil

    L1_1 = L2_2

  end

  L2_2 = getSoundSourceEntity

  L3_2 = A0_2

  L4_2 = A1_2

  L2_2 = L2_2(L3_2, L4_2)

  if not L2_2 then

    L3_2 = false

    return L3_2

  end

  L3_2 = "move"

  L4_1 = L3_2

  L3_2 = promise

  L4_2 = L3_2

  L3_2 = L3_2.new

  L3_2 = L3_2(L4_2)

  L1_1 = L3_2

  L3_2 = L6_1

  L4_2 = L2_2

  L3_2(L4_2)

  L3_2 = Citizen

  L3_2 = L3_2.Await

  L4_2 = L1_1

  return L3_2(L4_2)

end

L7_1(L8_1, L9_1)


           

           

           

           

           

           

           


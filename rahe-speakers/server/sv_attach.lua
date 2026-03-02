           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1

L0_1 = {}

L1_1 = {}

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:requestAttachRegistry"

function L4_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2

  L0_2 = source

  L1_2 = TriggerClientEvent

  L2_2 = "rahe-speakers:client:receiveAttachRegistry"

  L3_2 = L0_2

  L4_2 = L0_1

  L1_2(L2_2, L3_2, L4_2)

end

L2_1(L3_1, L4_1)

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)

  local L5_2, L6_2, L7_2, L8_2

  L5_2 = L0_1

  L5_2 = L5_2[A0_2]

  if L5_2 then

    L5_2 = print

    L6_2 = "[^1ERROR^7] Speaker attach key ^4%s^7 is already in use. Use a different one."

    L7_2 = L6_2

    L6_2 = L6_2.format

    L8_2 = A0_2

    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = L0_1

  L6_2 = {}

  L6_2.model = A1_2

  L6_2.offset = A2_2

  L6_2.rotation = A3_2

  L6_2.bone = A4_2

  L5_2[A0_2] = L6_2

end

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)

  local L5_2, L6_2, L7_2, L8_2, L9_2

  L5_2 = L0_1

  L6_2 = {}

  L6_2.model = A1_2

  L6_2.offset = A2_2

  L6_2.rotation = A3_2

  L6_2.bone = A4_2

  L5_2[A0_2] = L6_2

  L5_2 = TriggerClientEvent

  L6_2 = "rahe-speakers:client:updateRegistry"

  L7_2 = -1

  L8_2 = A0_2

  L9_2 = L0_1

  L9_2 = L9_2[A0_2]

  L5_2(L6_2, L7_2, L8_2, L9_2)

end

updateRegistry = L3_1

L3_1 = AddEventHandler

L4_1 = "rahe-speakers:server:startupDone"

function L5_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L0_2 = pairs

  L1_2 = svConfig

  L1_2 = L1_2.speakerTypes

  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)

  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do

    L6_2 = L5_2.attachData

    if not L6_2 then

    else

      L7_2 = vector3

      L8_2 = L6_2.xCoord

      L9_2 = L6_2.yCoord

      L10_2 = L6_2.zCoord

      L7_2 = L7_2(L8_2, L9_2, L10_2)

      L8_2 = vector3

      L9_2 = L6_2.xRotation

      L10_2 = L6_2.yRotation

      L11_2 = L6_2.zRotation

      L8_2 = L8_2(L9_2, L10_2, L11_2)

      L9_2 = L2_1

      L10_2 = L6_2.key

      L11_2 = L5_2.model

      L12_2 = L7_2

      L13_2 = L8_2

      L14_2 = L6_2.bone

      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)

    end

  end

end

L3_1(L4_1, L5_1)

function L3_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = L0_1

  L2_2 = L2_2[A1_2]

  if not L2_2 then

    return

  end

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    L2_2 = L1_1

    L3_2 = {}

    L2_2[A0_2] = L3_2

  end

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  L2_2 = L2_2[A1_2]

  if L2_2 then

    return

  end

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  L2_2[A1_2] = true

  L2_2 = TriggerClientEvent

  L3_2 = "rahe-speakers:client:attachObject"

  L4_2 = -1

  L5_2 = A0_2

  L6_2 = A1_2

  L2_2(L3_2, L4_2, L5_2, L6_2)

end

attachObjectToPlayer = L3_1

function L3_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  L2_2 = L2_2[A1_2]

  if not L2_2 then

    return

  end

  L2_2 = L1_1

  L2_2 = L2_2[A0_2]

  L2_2[A1_2] = nil

  L2_2 = TriggerClientEvent

  L3_2 = "rahe-speakers:client:detachObject"

  L4_2 = -1

  L5_2 = A0_2

  L6_2 = A1_2

  L2_2(L3_2, L4_2, L5_2, L6_2)

end

detachObjectFromPlayer = L3_1


           

           

           

           

           

           

           


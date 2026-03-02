           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

currentBucketId = 0

L0_1 = 0

L1_1 = PlayerId

L1_1 = L1_1()

L2_1 = GetPlayerServerId

L3_1 = L1_1

L2_1 = L2_1(L3_1)

L3_1 = AddStateBagChangeHandler

L4_1 = "routingBucket"

L5_1 = "player:%s"

L6_1 = L5_1

L5_1 = L5_1.format

L7_1 = L2_1

L5_1 = L5_1(L6_1, L7_1)

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)

  local L5_2, L6_2, L7_2

  L5_2 = currentBucketId

  if A2_2 ~= L5_2 then

    L5_2 = TriggerEvent

    L6_2 = "rahe-speakers:client:routingBucketUpdated"

    L7_2 = A2_2

    L5_2(L6_2, L7_2)

  end

  currentBucketId = A2_2

end

L3_1(L4_1, L5_1, L6_1)

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = 10

  while true do

    L2_2 = NetworkDoesEntityExistWithNetworkId

    L3_2 = A0_2

    L2_2 = L2_2(L3_2)

    if not (not L2_2 and L1_2 > 0) then

      break

    end

    L1_2 = L1_2 - 1

    L2_2 = Wait

    L3_2 = 100

    L2_2(L3_2)

    L2_2 = print

    L3_2 = "[RAHE SPEAKERS] Waiting for networkId to exist"

    L4_2 = A0_2

    L2_2(L3_2, L4_2)

  end

  L2_2 = NetworkGetEntityFromNetworkId

  L3_2 = A0_2

  return L2_2(L3_2)

end

getEntityIdFromNetId = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)

  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  if not (A0_2 and A1_2) or not A2_2 then

    L4_2 = false

    return L4_2

  end

  if not A3_2 then

    A3_2 = 2.0

  end

  L4_2 = StartShapeTestCapsule

  L5_2 = A0_2

  L6_2 = A1_2

  L7_2 = A2_2

  L8_2 = A0_2

  L9_2 = A1_2

  L10_2 = A2_2

  L11_2 = A3_2

  L12_2 = 10

  L13_2 = cache

  L13_2 = L13_2.ped

  L14_2 = 7

  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)

  L5_2 = GetShapeTestResult

  L6_2 = L4_2

  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)

  if 1 == L6_2 then

    L10_2 = IsEntityAVehicle

    L11_2 = L9_2

    L10_2 = L10_2(L11_2)

    if L10_2 and L9_2 then

      goto lbl_38

      L10_2 = L9_2 or L10_2

    end

  end

  L10_2 = false

  ::lbl_38::

  return L10_2

end

getNearestVehicle = L3_1

function L3_1()

  local L0_2, L1_2, L2_2, L3_2

  L0_2 = GetGameTimer

  L0_2 = L0_2()

  L1_2 = L0_1

  L0_2 = L0_2 - L1_2

  L1_2 = 2000

  L0_2 = L0_2 > L1_2

  if not L0_2 then

    L1_2 = notifyPlayer

    L2_2 = locale

    L3_2 = "Please wait a little."

    L2_2 = L2_2(L3_2)

    L3_2 = "info"

    L1_2(L2_2, L3_2)

  end

  if L0_2 then

    L1_2 = GetGameTimer

    L1_2 = L1_2()

    L0_1 = L1_2

  end

  return L0_2

end

interactionCheck = L3_1


           

           

           

           

           

           

           


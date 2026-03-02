           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = CreateThread

function L1_1()

  local L0_2, L1_2

  L0_2 = Wait

  L1_2 = 1000

  L0_2(L1_2)

  L0_2 = TriggerServerEvent

  L1_2 = "rahe-speakers:server:requestStartup"

  L0_2(L1_2)

end

L0_1(L1_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:client:receiveStartup"

function L2_1(A0_2, A1_2, A2_2, A3_2)

  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2

  L4_2 = LocalPlayer

  L4_2 = L4_2.state

  if L4_2 then

    L5_2 = L4_2.routingBucket

    if L5_2 then

      L5_2 = L4_2.routingBucket

      currentBucketId = L5_2

    end

  end

  L5_2 = pairs

  L6_2 = A0_2

  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)

  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do

    L11_2 = createPoint

    L12_2 = L9_2

    L13_2 = L10_2

    L11_2(L12_2, L13_2)

  end

  L5_2 = TriggerEvent

  L6_2 = "rahe-speakers:client:receiveFilters"

  L7_2 = A1_2

  L8_2 = A2_2

  L5_2(L6_2, L7_2, L8_2)

  L5_2 = A3_2.location

  if L5_2 then

    L5_2 = TriggerEvent

    L6_2 = "rahe-speakers:client:createShop"

    L7_2 = A3_2.location

    L8_2 = A3_2.model

    L9_2 = A3_2.blip

    L5_2(L6_2, L7_2, L8_2, L9_2)

  end

end

L0_1(L1_1, L2_1)


           

           

           

           

           

           

           


           

           

           

           

           

           

           

local L0_1, L1_1

L0_1 = {}

points = L0_1

function L0_1(A0_2, A1_2, A2_2, A3_2)

  local L4_2, L5_2, L6_2, L7_2, L8_2

  L4_2 = points

  L5_2 = {}

  L5_2.coords = A1_2

  L6_2 = speakers

  L6_2 = L6_2[A0_2]

  L6_2 = L6_2.model

  L5_2.model = L6_2

  L6_2 = speakers

  L6_2 = L6_2[A0_2]

  L6_2 = L6_2.rotation

  L5_2.rotation = L6_2

  L5_2.soundId = A2_2

  L5_2.sourceId = A3_2

  L6_2 = speakers

  L6_2 = L6_2[A0_2]

  L6_2 = L6_2.groupId

  L5_2.groupId = L6_2

  L6_2 = speakers

  L6_2 = L6_2[A0_2]

  L6_2 = L6_2.bucketId

  L5_2.bucketId = L6_2

  L6_2 = {}

  L5_2.permissions = L6_2

  L4_2[A0_2] = L5_2

  L4_2 = TriggerClientEvent

  L5_2 = "rahe-speakers:client:addPoint"

  L6_2 = -1

  L7_2 = A0_2

  L8_2 = points

  L8_2 = L8_2[A0_2]

  L4_2(L5_2, L6_2, L7_2, L8_2)

end

createPoint = L0_1

function L0_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = points

  L1_2[A0_2] = nil

  L1_2 = TriggerClientEvent

  L2_2 = "rahe-speakers:client:removePoint"

  L3_2 = -1

  L4_2 = A0_2

  L1_2(L2_2, L3_2, L4_2)

end

removePoint = L0_1

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L3_2 = points

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    return

  end

  L3_2 = points

  L3_2 = L3_2[A0_2]

  L3_2.coords = A1_2

  L3_2 = points

  L3_2 = L3_2[A0_2]

  L3_2.rotation = A2_2

  L3_2 = TriggerClientEvent

  L4_2 = "rahe-speakers:client:updatePointCoords"

  L5_2 = -1

  L6_2 = A0_2

  L7_2 = points

  L7_2 = L7_2[A0_2]

  L7_2 = L7_2.coords

  L8_2 = points

  L8_2 = L8_2[A0_2]

  L8_2 = L8_2.rotation

  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)

end

updatePointCoords = L0_1

function L0_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  L1_2 = points

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    return

  end

  L1_2 = points

  L1_2 = L1_2[A0_2]

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  L2_2 = L2_2.groupId

  L1_2.groupId = L2_2

  L1_2 = points

  L1_2 = L1_2[A0_2]

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  L2_2 = L2_2.permissions

  L1_2.permissions = L2_2

  L1_2 = TriggerClientEvent

  L2_2 = "rahe-speakers:client:updatePointData"

  L3_2 = -1

  L4_2 = A0_2

  L5_2 = {}

  L6_2 = points

  L6_2 = L6_2[A0_2]

  L6_2 = L6_2.groupId

  L5_2.groupId = L6_2

  L6_2 = {}

  L5_2.permissions = L6_2

  L1_2(L2_2, L3_2, L4_2, L5_2)

end

updatePointData = L0_1


           

           

           

           

           

           

           


           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = lib

L0_1 = L0_1.locale

L0_1()

L0_1 = {}

cleanupEntities = L0_1

L0_1 = AddEventHandler

L1_1 = "onResourceStop"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L1_2 = GetCurrentResourceName

  L1_2 = L1_2()

  if A0_2 ~= L1_2 then

    return

  end

  L1_2 = pairs

  L2_2 = cleanupEntities

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = DoesEntityExist

    L8_2 = L6_2

    L7_2 = L7_2(L8_2)

    if L7_2 then

      L7_2 = DeleteEntity

      L8_2 = L6_2

      L7_2(L8_2)

      L7_2 = cleanupEntities

      L7_2[L5_2] = nil

    end

  end

end

L0_1(L1_1, L2_1)


           

           

           

           

           

           

           


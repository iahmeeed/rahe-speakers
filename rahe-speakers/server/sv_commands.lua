           

           

           

           

           

           

           

local L0_1, L1_1

function L0_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L1_2 = {}

  L2_2 = pairs

  L3_2 = svConfig

  L3_2 = L3_2.speakerTypes

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = table

    L8_2 = L8_2.insert

    L9_2 = L1_2

    L10_2 = {}

    L11_2 = L7_2.title

    L10_2.title = L11_2

    L11_2 = L7_2.description

    L10_2.description = L11_2

    L11_2 = L7_2.maxRange

    L10_2.maxRange = L11_2

    L11_2 = L7_2.maxVolume

    L10_2.maxVolume = L11_2

    L11_2 = L7_2.image

    L10_2.image = L11_2

    L11_2 = L7_2.model

    L10_2.model = L11_2

    L11_2 = L7_2.id

    L10_2.id = L11_2

    L8_2(L9_2, L10_2)

  end

  L2_2 = getMaxRangeVolume

  L2_2, L3_2 = L2_2()

  L4_2 = TriggerClientEvent

  L5_2 = "rahe-speakers:client:speakerCreationMenu"

  L6_2 = A0_2

  L7_2 = L1_2

  L8_2 = L2_2

  L9_2 = L3_2

  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)

end

openSpeakersMenu = L0_1


           

           

           

           

           

           

           


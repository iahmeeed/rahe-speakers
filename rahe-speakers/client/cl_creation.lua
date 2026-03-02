           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:client:speakerCreationMenu"

function L2_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2

  L3_2 = {}

  L4_2 = pairs

  L5_2 = A0_2

  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)

  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do

    L10_2 = math

    L10_2 = L10_2.floor

    L11_2 = L9_2.maxRange

    L11_2 = L11_2 / A1_2

    L11_2 = L11_2 * 100

    L10_2 = L10_2(L11_2)

    L11_2 = math

    L11_2 = L11_2.floor

    L12_2 = L9_2.maxVolume

    L12_2 = L12_2 / A2_2

    L12_2 = L12_2 * 100

    L11_2 = L11_2(L12_2)

    L12_2 = table

    L12_2 = L12_2.insert

    L13_2 = L3_2

    L14_2 = {}

    L15_2 = L9_2.title

    L14_2.title = L15_2

    L15_2 = L9_2.description

    L14_2.description = L15_2

    L14_2.maxRange = A1_2

    L15_2 = L9_2.image

    L14_2.icon = L15_2

    L15_2 = L9_2.image

    L14_2.image = L15_2

    L14_2.serverEvent = "rahe-speakers:server:createSpeaker"

    L15_2 = L9_2.id

    L14_2.args = L15_2

    L15_2 = {}

    L16_2 = {}

    L17_2 = locale

    L18_2 = "Range"

    L17_2 = L17_2(L18_2)

    L16_2.label = L17_2

    L17_2 = "%s/%s"

    L18_2 = L17_2

    L17_2 = L17_2.format

    L19_2 = L9_2.maxRange

    L20_2 = A1_2

    L17_2 = L17_2(L18_2, L19_2, L20_2)

    L16_2.value = L17_2

    L16_2.progress = L10_2

    L17_2 = {}

    L18_2 = locale

    L19_2 = "Max volume"

    L18_2 = L18_2(L19_2)

    L17_2.label = L18_2

    L18_2 = "%s/%s"

    L19_2 = L18_2

    L18_2 = L18_2.format

    L20_2 = L9_2.maxVolume

    L21_2 = A2_2

    L18_2 = L18_2(L19_2, L20_2, L21_2)

    L17_2.value = L18_2

    L17_2.progress = L11_2

    L15_2[1] = L16_2

    L15_2[2] = L17_2

    L14_2.metadata = L15_2

    L12_2(L13_2, L14_2)

  end

  L4_2 = lib

  L4_2 = L4_2.registerContext

  L5_2 = {}

  L5_2.id = "speaker-creation"

  L6_2 = locale

  L7_2 = "Create new speaker"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L5_2.options = L3_2

  L4_2(L5_2)

  L4_2 = lib

  L4_2 = L4_2.showContext

  L5_2 = "speaker-creation"

  L4_2(L5_2)

end

L0_1(L1_1, L2_1)


           

           

           

           

           

           

           


           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1

L0_1 = {}

L1_1 = lib

L1_1 = L1_1.callback

L1_1 = L1_1.register

L2_1 = "rahe-speakers:client:getSpeakerOptions"

function L3_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2

  L3_2 = lib

  L3_2 = L3_2.inputDialog

  L4_2 = locale

  L5_2 = "New speaker type"

  L4_2 = L4_2(L5_2)

  L5_2 = {}

  L6_2 = {}

  L6_2.type = "input"

  L7_2 = locale

  L8_2 = "Label"

  L7_2 = L7_2(L8_2)

  L6_2.label = L7_2

  L7_2 = locale

  L8_2 = "Speaker"

  L7_2 = L7_2(L8_2)

  L6_2.placeholder = L7_2

  L7_2 = locale

  L8_2 = "Used in inventory, speakers shop and speakers menu."

  L7_2 = L7_2(L8_2)

  L6_2.description = L7_2

  L6_2.required = true

  L7_2 = {}

  L7_2.type = "input"

  L8_2 = locale

  L9_2 = "Description"

  L8_2 = L8_2(L9_2)

  L7_2.label = L8_2

  L8_2 = locale

  L9_2 = "Large club speaker!"

  L8_2 = L8_2(L9_2)

  L7_2.placeholder = L8_2

  L8_2 = locale

  L9_2 = "Used in inventory, speakers shop and speakers menu."

  L8_2 = L8_2(L9_2)

  L7_2.description = L8_2

  L7_2.required = true

  L8_2 = {}

  L8_2.type = "input"

  L9_2 = locale

  L10_2 = "Image"

  L9_2 = L9_2(L10_2)

  L8_2.label = L9_2

  L9_2 = locale

  L10_2 = "Image URL."

  L9_2 = L9_2(L10_2)

  L8_2.placeholder = L9_2

  L9_2 = locale

  L10_2 = "Used in inventory, speakers shop and speakers menu."

  L9_2 = L9_2(L10_2)

  L8_2.description = L9_2

  L8_2.required = true

  L9_2 = {}

  L9_2.type = "input"

  L10_2 = locale

  L11_2 = "Model"

  L10_2 = L10_2(L11_2)

  L9_2.label = L10_2

  L10_2 = locale

  L11_2 = "prop_boombox_01"

  L10_2 = L10_2(L11_2)

  L9_2.placeholder = L10_2

  L10_2 = locale

  L11_2 = "Speaker entity model."

  L10_2 = L10_2(L11_2)

  L9_2.description = L10_2

  L9_2.required = true

  L10_2 = {}

  L10_2.type = "number"

  L11_2 = locale

  L12_2 = "Max volume"

  L11_2 = L11_2(L12_2)

  L10_2.label = L11_2

  L10_2.icon = "volume-high"

  L10_2.default = 1.0

  L10_2.min = 0.1

  L10_2.max = 3.0

  L10_2.precision = 1

  L10_2.step = 0.1

  L10_2.required = true

  L11_2 = {}

  L11_2.type = "number"

  L12_2 = locale

  L13_2 = "Max range"

  L12_2 = L12_2(L13_2)

  L11_2.label = L12_2

  L11_2.icon = "radio"

  L11_2.default = 25.0

  L11_2.min = 5.0

  L11_2.max = 999.9

  L11_2.precision = 1

  L11_2.required = true

  L12_2 = {}

  L12_2.type = "multi-select"

  L13_2 = locale

  L14_2 = "Permissions"

  L13_2 = L13_2(L14_2)

  L12_2.label = L13_2

  L12_2.required = true

  L12_2.options = A0_2

  L13_2 = {}

  L13_2.type = "multi-select"

  L14_2 = locale

  L15_2 = "Allowed filters"

  L14_2 = L14_2(L15_2)

  L13_2.label = L14_2

  L13_2.options = A1_2

  L14_2 = {}

  L14_2.type = "input"

  L15_2 = locale

  L16_2 = "Inventory item ID"

  L15_2 = L15_2(L16_2)

  L14_2.label = L15_2

  L15_2 = locale

  L16_2 = "Leave this blank if you are are running inventory that supports metadata or are using command creation method."

  L15_2 = L15_2(L16_2)

  L14_2.description = L15_2

  L15_2 = {}

  L15_2.type = "number"

  L16_2 = locale

  L17_2 = "Shop price"

  L16_2 = L16_2(L17_2)

  L15_2.label = L16_2

  L16_2 = locale

  L17_2 = "Leave this blank if you are not using built-in speaker shop."

  L16_2 = L16_2(L17_2)

  L15_2.description = L16_2

  L15_2.icon = "dollar-sign"

  L15_2.min = 1

  L15_2.max = 100000000

  L5_2[1] = L6_2

  L5_2[2] = L7_2

  L5_2[3] = L8_2

  L5_2[4] = L9_2

  L5_2[5] = L10_2

  L5_2[6] = L11_2

  L5_2[7] = L12_2

  L5_2[8] = L13_2

  L5_2[9] = L14_2

  L5_2[10] = L15_2

  L3_2 = L3_2(L4_2, L5_2)

  if not L3_2 then

    return

  end

  return L3_2

end

L1_1(L2_1, L3_1)

L1_1 = lib

L1_1 = L1_1.callback

L1_1 = L1_1.register

L2_1 = "rahe-speakers:client:getExistingSpeakerTypeOptions"

function L3_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2

  L3_2 = {}

  L4_2 = pairs

  L5_2 = A2_2.permissions

  if not L5_2 then

    L5_2 = {}

  end

  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)

  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do

    L10_2 = table

    L10_2 = L10_2.insert

    L11_2 = L3_2

    L12_2 = L8_2

    L10_2(L11_2, L12_2)

  end

  L4_2 = lib

  L4_2 = L4_2.inputDialog

  L5_2 = locale

  L6_2 = "Edit speaker type"

  L5_2 = L5_2(L6_2)

  L6_2 = {}

  L7_2 = {}

  L7_2.type = "input"

  L8_2 = locale

  L9_2 = "Label"

  L8_2 = L8_2(L9_2)

  L7_2.label = L8_2

  L8_2 = locale

  L9_2 = "Speaker"

  L8_2 = L8_2(L9_2)

  L7_2.placeholder = L8_2

  L8_2 = locale

  L9_2 = "Used in inventory, speakers shop and speakers menu."

  L8_2 = L8_2(L9_2)

  L7_2.description = L8_2

  L7_2.required = true

  L8_2 = A2_2.title

  L7_2.default = L8_2

  L8_2 = {}

  L8_2.type = "input"

  L9_2 = locale

  L10_2 = "Description"

  L9_2 = L9_2(L10_2)

  L8_2.label = L9_2

  L9_2 = locale

  L10_2 = "Large club speaker!"

  L9_2 = L9_2(L10_2)

  L8_2.placeholder = L9_2

  L9_2 = locale

  L10_2 = "Used in inventory, speakers shop and speakers menu."

  L9_2 = L9_2(L10_2)

  L8_2.description = L9_2

  L8_2.required = true

  L9_2 = A2_2.description

  L8_2.default = L9_2

  L9_2 = {}

  L9_2.type = "input"

  L10_2 = locale

  L11_2 = "Image"

  L10_2 = L10_2(L11_2)

  L9_2.label = L10_2

  L10_2 = locale

  L11_2 = "Image URL."

  L10_2 = L10_2(L11_2)

  L9_2.placeholder = L10_2

  L10_2 = locale

  L11_2 = "Used in inventory, speakers shop and speakers menu."

  L10_2 = L10_2(L11_2)

  L9_2.description = L10_2

  L9_2.required = true

  L10_2 = A2_2.image

  L9_2.default = L10_2

  L10_2 = {}

  L10_2.type = "input"

  L11_2 = locale

  L12_2 = "Model"

  L11_2 = L11_2(L12_2)

  L10_2.label = L11_2

  L11_2 = locale

  L12_2 = "prop_boombox_01"

  L11_2 = L11_2(L12_2)

  L10_2.placeholder = L11_2

  L11_2 = locale

  L12_2 = "Speaker entity model."

  L11_2 = L11_2(L12_2)

  L10_2.description = L11_2

  L10_2.required = true

  L11_2 = A2_2.textModel

  L10_2.default = L11_2

  L11_2 = {}

  L11_2.type = "number"

  L12_2 = locale

  L13_2 = "Max volume"

  L12_2 = L12_2(L13_2)

  L11_2.label = L12_2

  L11_2.icon = "volume-high"

  L12_2 = A2_2.maxVolume

  if not L12_2 then

    L12_2 = 50.0

  end

  L11_2.default = L12_2

  L11_2.min = 0.1

  L11_2.max = 3.0

  L11_2.precision = 1

  L11_2.step = 0.1

  L11_2.required = true

  L12_2 = {}

  L12_2.type = "number"

  L13_2 = locale

  L14_2 = "Max range"

  L13_2 = L13_2(L14_2)

  L12_2.label = L13_2

  L12_2.icon = "radio"

  L13_2 = A2_2.maxRange

  if not L13_2 then

    L13_2 = 50.0

  end

  L12_2.default = L13_2

  L12_2.min = 5.0

  L12_2.max = 999.0

  L12_2.precision = 1

  L12_2.required = true

  L13_2 = {}

  L13_2.type = "multi-select"

  L14_2 = locale

  L15_2 = "Permissions"

  L14_2 = L14_2(L15_2)

  L13_2.label = L14_2

  L13_2.required = true

  L13_2.options = A0_2

  L13_2.default = L3_2

  L14_2 = {}

  L14_2.type = "multi-select"

  L15_2 = locale

  L16_2 = "Allowed filters"

  L15_2 = L15_2(L16_2)

  L14_2.label = L15_2

  L14_2.options = A1_2

  L15_2 = A2_2.allowedFilters

  if not L15_2 then

    L15_2 = {}

  end

  L14_2.default = L15_2

  L15_2 = {}

  L15_2.type = "input"

  L16_2 = locale

  L17_2 = "Inventory item ID"

  L16_2 = L16_2(L17_2)

  L15_2.label = L16_2

  L16_2 = locale

  L17_2 = "Leave this blank if you are are running inventory that supports metadata or are using command creation method."

  L16_2 = L16_2(L17_2)

  L15_2.description = L16_2

  L16_2 = A2_2.itemId

  L15_2.default = L16_2

  L16_2 = {}

  L16_2.type = "number"

  L17_2 = locale

  L18_2 = "Shop price"

  L17_2 = L17_2(L18_2)

  L16_2.label = L17_2

  L17_2 = locale

  L18_2 = "Leave this blank if you are not using built-in speaker shop."

  L17_2 = L17_2(L18_2)

  L16_2.description = L17_2

  L16_2.icon = "dollar-sign"

  L16_2.min = 1

  L16_2.max = 100000000

  L17_2 = A2_2.price

  L16_2.default = L17_2

  L6_2[1] = L7_2

  L6_2[2] = L8_2

  L6_2[3] = L9_2

  L6_2[4] = L10_2

  L6_2[5] = L11_2

  L6_2[6] = L12_2

  L6_2[7] = L13_2

  L6_2[8] = L14_2

  L6_2[9] = L15_2

  L6_2[10] = L16_2

  L4_2 = L4_2(L5_2, L6_2)

  if not L4_2 then

    return

  end

  return L4_2

end

L1_1(L2_1, L3_1)

L1_1 = lib

L1_1 = L1_1.callback

L1_1 = L1_1.register

L2_1 = "rahe-speakers:client:getSpeakerTypeAttachData"

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2

  L1_2 = {}

  L2_2 = {}

  L2_2.value = "none"

  L3_2 = locale

  L4_2 = "No attaching to vehicles"

  L3_2 = L3_2(L4_2)

  L2_2.label = L3_2

  L3_2 = {}

  L3_2.value = "direct"

  L4_2 = locale

  L5_2 = "Allow without gizmo"

  L4_2 = L4_2(L5_2)

  L3_2.label = L4_2

  L4_2 = {}

  L4_2.value = "gizmo"

  L5_2 = locale

  L6_2 = "Allow with gizmo"

  L5_2 = L5_2(L6_2)

  L4_2.label = L5_2

  L5_2 = {}

  L5_2.value = "both"

  L6_2 = locale

  L7_2 = "Allow both, let playet decide"

  L6_2 = L6_2(L7_2)

  L5_2.label = L6_2

  L1_2[1] = L2_2

  L1_2[2] = L3_2

  L1_2[3] = L4_2

  L1_2[4] = L5_2

  L2_2 = {}

  L3_2 = {}

  L3_2.value = 0

  L4_2 = locale

  L5_2 = "Compacts"

  L4_2 = L4_2(L5_2)

  L3_2.label = L4_2

  L4_2 = {}

  L4_2.value = 1

  L5_2 = locale

  L6_2 = "Sedans"

  L5_2 = L5_2(L6_2)

  L4_2.label = L5_2

  L5_2 = {}

  L5_2.value = 2

  L6_2 = locale

  L7_2 = "SUVs"

  L6_2 = L6_2(L7_2)

  L5_2.label = L6_2

  L6_2 = {}

  L6_2.value = 3

  L7_2 = locale

  L8_2 = "Coupes"

  L7_2 = L7_2(L8_2)

  L6_2.label = L7_2

  L7_2 = {}

  L7_2.value = 4

  L8_2 = locale

  L9_2 = "Muscle"

  L8_2 = L8_2(L9_2)

  L7_2.label = L8_2

  L8_2 = {}

  L8_2.value = 5

  L9_2 = locale

  L10_2 = "Sports Classics"

  L9_2 = L9_2(L10_2)

  L8_2.label = L9_2

  L9_2 = {}

  L9_2.value = 6

  L10_2 = locale

  L11_2 = "Sports"

  L10_2 = L10_2(L11_2)

  L9_2.label = L10_2

  L10_2 = {}

  L10_2.value = 7

  L11_2 = locale

  L12_2 = "Super"

  L11_2 = L11_2(L12_2)

  L10_2.label = L11_2

  L11_2 = {}

  L11_2.value = 8

  L12_2 = locale

  L13_2 = "Motorcycles"

  L12_2 = L12_2(L13_2)

  L11_2.label = L12_2

  L12_2 = {}

  L12_2.value = 9

  L13_2 = locale

  L14_2 = "Off-road"

  L13_2 = L13_2(L14_2)

  L12_2.label = L13_2

  L13_2 = {}

  L13_2.value = 10

  L14_2 = locale

  L15_2 = "Industrial"

  L14_2 = L14_2(L15_2)

  L13_2.label = L14_2

  L14_2 = {}

  L14_2.value = 11

  L15_2 = locale

  L16_2 = "Utility"

  L15_2 = L15_2(L16_2)

  L14_2.label = L15_2

  L15_2 = {}

  L15_2.value = 12

  L16_2 = locale

  L17_2 = "Vans"

  L16_2 = L16_2(L17_2)

  L15_2.label = L16_2

  L16_2 = {}

  L16_2.value = 13

  L17_2 = locale

  L18_2 = "Cycles"

  L17_2 = L17_2(L18_2)

  L16_2.label = L17_2

  L17_2 = {}

  L17_2.value = 14

  L18_2 = locale

  L19_2 = "Boats"

  L18_2 = L18_2(L19_2)

  L17_2.label = L18_2

  L18_2 = {}

  L18_2.value = 15

  L19_2 = locale

  L20_2 = "Helicopters"

  L19_2 = L19_2(L20_2)

  L18_2.label = L19_2

  L19_2 = {}

  L19_2.value = 16

  L20_2 = locale

  L21_2 = "Planes"

  L20_2 = L20_2(L21_2)

  L19_2.label = L20_2

  L20_2 = {}

  L20_2.value = 17

  L21_2 = locale

  L22_2 = "Service"

  L21_2 = L21_2(L22_2)

  L20_2.label = L21_2

  L21_2 = {}

  L21_2.value = 18

  L22_2 = locale

  L23_2 = "Emergency"

  L22_2 = L22_2(L23_2)

  L21_2.label = L22_2

  L22_2 = {}

  L22_2.value = 19

  L23_2 = locale

  L24_2 = "Military"

  L23_2 = L23_2(L24_2)

  L22_2.label = L23_2

  L23_2 = {}

  L23_2.value = 20

  L24_2 = locale

  L25_2 = "Commercial"

  L24_2 = L24_2(L25_2)

  L23_2.label = L24_2

  L24_2 = {}

  L24_2.value = 21

  L25_2 = locale

  L26_2 = "Trains"

  L25_2 = L25_2(L26_2)

  L24_2.label = L25_2

  L25_2 = {}

  L25_2.value = 22

  L26_2 = locale

  L27_2 = "Open Wheel"

  L26_2 = L26_2(L27_2)

  L25_2.label = L26_2

  L2_2[1] = L3_2

  L2_2[2] = L4_2

  L2_2[3] = L5_2

  L2_2[4] = L6_2

  L2_2[5] = L7_2

  L2_2[6] = L8_2

  L2_2[7] = L9_2

  L2_2[8] = L10_2

  L2_2[9] = L11_2

  L2_2[10] = L12_2

  L2_2[11] = L13_2

  L2_2[12] = L14_2

  L2_2[13] = L15_2

  L2_2[14] = L16_2

  L2_2[15] = L17_2

  L2_2[16] = L18_2

  L2_2[17] = L19_2

  L2_2[18] = L20_2

  L2_2[19] = L21_2

  L2_2[20] = L22_2

  L2_2[21] = L23_2

  L2_2[22] = L24_2

  L2_2[23] = L25_2

  L3_2 = lib

  L3_2 = L3_2.inputDialog

  L4_2 = locale

  L5_2 = "Attach data"

  L4_2 = L4_2(L5_2)

  L5_2 = {}

  L6_2 = {}

  L6_2.type = "input"

  L7_2 = locale

  L8_2 = "Attach key"

  L7_2 = L7_2(L8_2)

  L6_2.label = L7_2

  L7_2 = locale

  L8_2 = "speaker"

  L7_2 = L7_2(L8_2)

  L6_2.placeholder = L7_2

  L7_2 = locale

  L8_2 = "This must be unique for every speaker type. Set this to empty to remove attached data."

  L7_2 = L7_2(L8_2)

  L6_2.description = L7_2

  L7_2 = A0_2.key

  L6_2.default = L7_2

  L7_2 = {}

  L7_2.type = "number"

  L8_2 = locale

  L9_2 = "Attach bone"

  L8_2 = L8_2(L9_2)

  L7_2.label = L8_2

  L8_2 = A0_2.bone

  if not L8_2 then

    L8_2 = 28422

  end

  L7_2.default = L8_2

  L8_2 = {}

  L8_2.type = "number"

  L9_2 = locale

  L10_2 = "Attach x coord"

  L9_2 = L9_2(L10_2)

  L8_2.label = L9_2

  L8_2.min = -10

  L8_2.max = 10.0

  L8_2.precision = 3

  L9_2 = A0_2.xCoord

  if not L9_2 then

    L9_2 = 0.0

  end

  L8_2.default = L9_2

  L8_2.required = true

  L9_2 = {}

  L9_2.type = "number"

  L10_2 = locale

  L11_2 = "Attach y coord"

  L10_2 = L10_2(L11_2)

  L9_2.label = L10_2

  L9_2.min = -10

  L9_2.max = 10.0

  L9_2.precision = 3

  L10_2 = A0_2.yCoord

  if not L10_2 then

    L10_2 = 0.0

  end

  L9_2.default = L10_2

  L9_2.required = true

  L10_2 = {}

  L10_2.type = "number"

  L11_2 = locale

  L12_2 = "Attach z coord"

  L11_2 = L11_2(L12_2)

  L10_2.label = L11_2

  L10_2.min = -10

  L10_2.max = 10.0

  L10_2.precision = 3

  L11_2 = A0_2.zCoord

  if not L11_2 then

    L11_2 = 0.0

  end

  L10_2.default = L11_2

  L10_2.required = true

  L11_2 = {}

  L11_2.type = "number"

  L12_2 = locale

  L13_2 = "Attach x rot"

  L12_2 = L12_2(L13_2)

  L11_2.label = L12_2

  L11_2.min = -400

  L11_2.max = 400.0

  L11_2.precision = 1

  L12_2 = A0_2.xRotation

  if not L12_2 then

    L12_2 = 0.0

  end

  L11_2.default = L12_2

  L11_2.required = true

  L12_2 = {}

  L12_2.type = "number"

  L13_2 = locale

  L14_2 = "Attach y rot"

  L13_2 = L13_2(L14_2)

  L12_2.label = L13_2

  L12_2.min = -400

  L12_2.max = 400.0

  L12_2.precision = 1

  L13_2 = A0_2.yRotation

  if not L13_2 then

    L13_2 = 0.0

  end

  L12_2.default = L13_2

  L12_2.required = true

  L13_2 = {}

  L13_2.type = "number"

  L14_2 = locale

  L15_2 = "Attach z rot"

  L14_2 = L14_2(L15_2)

  L13_2.label = L14_2

  L13_2.min = -400

  L13_2.max = 400.0

  L13_2.precision = 1

  L14_2 = A0_2.zRotation

  if not L14_2 then

    L14_2 = 0.0

  end

  L13_2.default = L14_2

  L13_2.required = true

  L14_2 = {}

  L14_2.type = "select"

  L15_2 = locale

  L16_2 = "Vehicle attach type"

  L15_2 = L15_2(L16_2)

  L14_2.label = L15_2

  L15_2 = locale

  L16_2 = "Can this speaker type be attached to vehicles and how should the attachment work."

  L15_2 = L15_2(L16_2)

  L14_2.description = L15_2

  L14_2.options = L1_2

  L15_2 = A0_2.vehicleAttach

  if not L15_2 then

    L15_2 = "none"

  end

  L14_2.default = L15_2

  L14_2.required = true

  L15_2 = {}

  L15_2.type = "multi-select"

  L16_2 = locale

  L17_2 = "Vehicle classes"

  L16_2 = L16_2(L17_2)

  L15_2.label = L16_2

  L16_2 = locale

  L17_2 = "Which vehicle classes can this speaker type be attached to."

  L16_2 = L16_2(L17_2)

  L15_2.description = L16_2

  L15_2.options = L2_2

  L15_2.clearable = true

  L16_2 = A0_2.vehicleClasses

  if not L16_2 then

    L16_2 = {}

    L17_2 = 0

    L18_2 = 1

    L19_2 = 2

    L20_2 = 3

    L21_2 = 4

    L22_2 = 5

    L23_2 = 6

    L24_2 = 7

    L25_2 = 8

    L26_2 = 9

    L27_2 = 12

    L16_2[1] = L17_2

    L16_2[2] = L18_2

    L16_2[3] = L19_2

    L16_2[4] = L20_2

    L16_2[5] = L21_2

    L16_2[6] = L22_2

    L16_2[7] = L23_2

    L16_2[8] = L24_2

    L16_2[9] = L25_2

    L16_2[10] = L26_2

    L16_2[11] = L27_2

  end

  L15_2.default = L16_2

  L5_2[1] = L6_2

  L5_2[2] = L7_2

  L5_2[3] = L8_2

  L5_2[4] = L9_2

  L5_2[5] = L10_2

  L5_2[6] = L11_2

  L5_2[7] = L12_2

  L5_2[8] = L13_2

  L5_2[9] = L14_2

  L5_2[10] = L15_2

  return L3_2(L4_2, L5_2)

end

L1_1(L2_1, L3_1)

L1_1 = lib

L1_1 = L1_1.callback

L1_1 = L1_1.register

L2_1 = "rahe-speakers:client:getSpeakerTypeAnimationData"

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = lib

  L1_2 = L1_2.inputDialog

  L2_2 = locale

  L3_2 = "Animation data"

  L2_2 = L2_2(L3_2)

  L3_2 = {}

  L4_2 = {}

  L4_2.type = "input"

  L5_2 = locale

  L6_2 = "Animation dictionary"

  L5_2 = L5_2(L6_2)

  L4_2.label = L5_2

  L5_2 = locale

  L6_2 = "Set this to empty to remove animation."

  L5_2 = L5_2(L6_2)

  L4_2.description = L5_2

  L5_2 = A0_2.animationDict

  if not L5_2 then

    L5_2 = "anim@heists@box_carry@"

  end

  L4_2.default = L5_2

  L5_2 = {}

  L5_2.type = "input"

  L6_2 = locale

  L7_2 = "Animation clip"

  L6_2 = L6_2(L7_2)

  L5_2.label = L6_2

  L6_2 = A0_2.animationClip

  if not L6_2 then

    L6_2 = "idle"

  end

  L5_2.default = L6_2

  L3_2[1] = L4_2

  L3_2[2] = L5_2

  return L1_2(L2_2, L3_2)

end

L1_1(L2_1, L3_1)

L1_1 = RegisterNetEvent

L2_1 = "rahe-speakers:client:speakerTypeAdminMenu"

function L3_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2

  L3_2 = {}

  L4_2 = {}

  L5_2 = locale

  L6_2 = "New speaker type"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.icon = "add"

  L4_2.color = "green"

  L4_2.serverEvent = "rahe-speakers:server:createNewSpeakerType"

  L3_2[1] = L4_2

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

    L14_2.event = "rahe-speakers:client:speakerTypeMenu"

    L15_2 = {}

    L16_2 = L9_2.id

    L15_2.id = L16_2

    L16_2 = L9_2.inShop

    L15_2.inShop = L16_2

    L14_2.args = L15_2

    L14_2.arrow = true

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

  L5_2.id = "speaker-types-admin"

  L6_2 = locale

  L7_2 = "Speaker types"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L5_2.options = L3_2

  L4_2(L5_2)

  L4_2 = lib

  L4_2 = L4_2.showContext

  L5_2 = "speaker-types-admin"

  L4_2(L5_2)

end

L1_1(L2_1, L3_1)

L1_1 = AddEventHandler

L2_1 = "rahe-speakers:client:speakerTypeMenu"

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L1_2 = A0_2.id

  L2_2 = {}

  L3_2 = {}

  L4_2 = locale

  L5_2 = "Edit speaker type"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L4_2 = locale

  L5_2 = "Everything related to type settings."

  L4_2 = L4_2(L5_2)

  L3_2.description = L4_2

  L3_2.icon = "pencil"

  L3_2.serverEvent = "rahe-speakers:server:editSpeakerType"

  L3_2.args = L1_2

  L4_2 = {}

  L5_2 = locale

  L6_2 = "Edit forced filters"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L5_2 = locale

  L6_2 = "When a certain filter is applied."

  L5_2 = L5_2(L6_2)

  L4_2.description = L5_2

  L4_2.icon = "filter"

  L4_2.serverEvent = "rahe-speakers:server:editSpeakerForcedFilters"

  L4_2.args = L1_2

  L5_2 = {}

  L6_2 = locale

  L7_2 = "Edit attachable"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L6_2 = locale

  L7_2 = "Necessary for carriable speakers."

  L6_2 = L6_2(L7_2)

  L5_2.description = L6_2

  L5_2.icon = "hand"

  L5_2.serverEvent = "rahe-speakers:server:editSpeakerAttachData"

  L5_2.args = L1_2

  L6_2 = {}

  L7_2 = locale

  L8_2 = "Edit animations"

  L7_2 = L7_2(L8_2)

  L6_2.title = L7_2

  L7_2 = locale

  L8_2 = "Apply animation to attachable."

  L7_2 = L7_2(L8_2)

  L6_2.description = L7_2

  L6_2.icon = "person-running"

  L6_2.serverEvent = "rahe-speakers:server:editSpeakerAnimationData"

  L6_2.args = L1_2

  L7_2 = {}

  L8_2 = locale

  L9_2 = "Give speaker item"

  L8_2 = L8_2(L9_2)

  L7_2.title = L8_2

  L8_2 = locale

  L9_2 = "Spawn inventory item with metadata."

  L8_2 = L8_2(L9_2)

  L7_2.description = L8_2

  L7_2.icon = "add"

  L7_2.serverEvent = "rahe-speakers:server:getSpeakerItem"

  L7_2.args = L1_2

  L8_2 = {}

  L9_2 = A0_2.inShop

  if L9_2 then

    L9_2 = locale

    L10_2 = "Remove from shop"

    L9_2 = L9_2(L10_2)

    if L9_2 then

      goto lbl_82

    end

  end

  L9_2 = locale

  L10_2 = "Send to shop"

  L9_2 = L9_2(L10_2)

  ::lbl_82::

  L8_2.title = L9_2

  L9_2 = A0_2.inShop

  if L9_2 then

    L9_2 = locale

    L10_2 = "Remove speaker type from speaker shop."

    L9_2 = L9_2(L10_2)

    if L9_2 then

      goto lbl_94

    end

  end

  L9_2 = locale

  L10_2 = "Make speaker type available in speaker shop."

  L9_2 = L9_2(L10_2)

  ::lbl_94::

  L8_2.description = L9_2

  L8_2.icon = "shopping-cart"

  L8_2.serverEvent = "rahe-speakers:server:sendSpeakerTypeToShop"

  L8_2.args = L1_2

  L2_2[1] = L3_2

  L2_2[2] = L4_2

  L2_2[3] = L5_2

  L2_2[4] = L6_2

  L2_2[5] = L7_2

  L2_2[6] = L8_2

  L3_2 = lib

  L3_2 = L3_2.registerContext

  L4_2 = {}

  L4_2.id = "speaker-type-admin"

  L5_2 = locale

  L6_2 = "Speaker type"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.options = L2_2

  L4_2.menu = "speaker-types-admin"

  L3_2(L4_2)

  L3_2 = lib

  L3_2 = L3_2.showContext

  L4_2 = "speaker-type-admin"

  L3_2(L4_2)

end

L1_1(L2_1, L3_1)

L1_1 = RegisterNetEvent

L2_1 = "rahe-speakers:client:speakerForcedFiltersMenu"

function L3_1(A0_2, A1_2, A2_2, A3_2)

  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2

  L4_2 = {}

  L5_2 = {}

  L6_2 = locale

  L7_2 = "New forced filter"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L5_2.icon = "add"

  L5_2.color = "green"

  function L6_2()

    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3

    L0_3 = lib

    L0_3 = L0_3.inputDialog

    L1_3 = locale

    L2_3 = "Forced filters"

    L1_3 = L1_3(L2_3)

    L2_3 = {}

    L3_3 = {}

    L3_3.type = "select"

    L4_3 = locale

    L5_3 = "Filter type"

    L4_3 = L4_3(L5_3)

    L3_3.label = L4_3

    L3_3.required = true

    L4_3 = locale

    L5_3 = "What filter type is forced"

    L4_3 = L4_3(L5_3)

    L3_3.description = L4_3

    L4_3 = A1_2

    L3_3.options = L4_3

    L4_3 = {}

    L4_3.type = "select"

    L5_3 = locale

    L6_3 = "Apply method"

    L5_3 = L5_3(L6_3)

    L4_3.label = L5_3

    L4_3.required = true

    L5_3 = locale

    L6_3 = "When the filter is forced upon the speaker"

    L5_3 = L5_3(L6_3)

    L4_3.description = L5_3

    L5_3 = A2_2

    L4_3.options = L5_3

    L2_3[1] = L3_3

    L2_3[2] = L4_3

    L0_3 = L0_3(L1_3, L2_3)

    if not L0_3 then

      return

    end

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:addForcedFilter"

    L3_3 = A0_2

    L4_3 = L0_3

    L1_3(L2_3, L3_3, L4_3)

  end

  L5_2.onSelect = L6_2

  L4_2[1] = L5_2

  L5_2 = pairs

  L6_2 = A3_2

  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)

  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do

    L11_2 = table

    L11_2 = L11_2.insert

    L12_2 = L4_2

    L13_2 = {}

    L14_2 = locale

    L15_2 = "Forced filter %s"

    L16_2 = L9_2

    L14_2 = L14_2(L15_2, L16_2)

    L13_2.title = L14_2

    L14_2 = locale

    L15_2 = "Type: %s, apply method: %s"

    L16_2 = L10_2.type

    L17_2 = L10_2.applyMethod

    L14_2 = L14_2(L15_2, L16_2, L17_2)

    L13_2.description = L14_2

    L13_2.icon = "pencil"

    L13_2.event = "rahe-speakers:client:speakerForcedFilterMenu"

    L14_2 = {}

    L14_2.filter = L10_2

    L14_2.speakerTypeId = A0_2

    L14_2.filterKey = L9_2

    L13_2.args = L14_2

    L11_2(L12_2, L13_2)

  end

  L5_2 = lib

  L5_2 = L5_2.registerContext

  L6_2 = {}

  L6_2.id = "speaker-types-forced-filters"

  L7_2 = locale

  L8_2 = "Forced filters"

  L7_2 = L7_2(L8_2)

  L6_2.title = L7_2

  L6_2.options = L4_2

  L6_2.menu = "speaker-types-admin"

  L5_2(L6_2)

  L5_2 = lib

  L5_2 = L5_2.showContext

  L6_2 = "speaker-types-forced-filters"

  L5_2(L6_2)

end

L1_1(L2_1, L3_1)

L1_1 = AddEventHandler

L2_1 = "rahe-speakers:client:speakerForcedFilterMenu"

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = {}

  L2_2 = {}

  L3_2 = locale

  L4_2 = "Edit forced filter"

  L3_2 = L3_2(L4_2)

  L2_2.title = L3_2

  L3_2 = locale

  L4_2 = "Edit filter data"

  L3_2 = L3_2(L4_2)

  L2_2.description = L3_2

  L2_2.icon = "pencil"

  function L3_2()

    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3

    L0_3 = lib

    L0_3 = L0_3.table

    L0_3 = L0_3.clone

    L1_3 = getFilterTypeInputFields

    L2_3 = A0_2.filter

    L2_3 = L2_3.type

    L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L1_3(L2_3)

    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)

    L1_3 = A0_2.filter

    L1_3 = L1_3.applyMethod

    if "distance" == L1_3 then

      L1_3 = table

      L1_3 = L1_3.insert

      L2_3 = L0_3

      L3_3 = {}

      L3_3.type = "number"

      L4_3 = locale

      L5_3 = "Minimum distance"

      L4_3 = L4_3(L5_3)

      L3_3.label = L4_3

      L4_3 = locale

      L5_3 = "Minimum distance when filter is applied"

      L4_3 = L4_3(L5_3)

      L3_3.description = L4_3

      L3_3.icon = "people-arrows"

      L3_3.min = 0

      L3_3.max = 300.0

      L3_3.required = true

      L3_3.key = "minDist"

      L3_3.precision = 1

      L3_3.step = 1

      L3_3.default = 0.0

      L1_3(L2_3, L3_3)

      L1_3 = table

      L1_3 = L1_3.insert

      L2_3 = L0_3

      L3_3 = {}

      L3_3.type = "number"

      L4_3 = locale

      L5_3 = "Maximum distance"

      L4_3 = L4_3(L5_3)

      L3_3.label = L4_3

      L4_3 = locale

      L5_3 = "Maximum distance when filter is applied"

      L4_3 = L4_3(L5_3)

      L3_3.description = L4_3

      L3_3.icon = "people-arrows"

      L3_3.min = 0

      L3_3.max = 300.0

      L3_3.required = true

      L3_3.key = "maxDist"

      L3_3.precision = 1

      L3_3.step = 1

      L3_3.default = 100.0

      L1_3(L2_3, L3_3)

    end

    L1_3 = nil

    L2_3 = nil

    L3_3 = pairs

    L4_3 = L0_3

    L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3)

    for L7_3, L8_3 in L3_3, L4_3, L5_3, L6_3 do

      L9_3 = A0_2.filter

      L10_3 = L8_3.key

      L9_3 = L9_3[L10_3]

      if L9_3 then

        L9_3 = A0_2.filter

        L10_3 = L8_3.key

        L9_3 = L9_3[L10_3]

        L8_3.default = L9_3

      end

      L9_3 = L8_3.key

      if "minDist" == L9_3 then

        L1_3 = L7_3

      end

      L9_3 = L8_3.key

      if "maxDist" == L9_3 then

        L2_3 = L7_3

      end

    end

    L3_3 = lib

    L3_3 = L3_3.inputDialog

    L4_3 = "Forced filter"

    L5_3 = L0_3

    L3_3 = L3_3(L4_3, L5_3)

    if not L3_3 then

      return

    end

    L4_3 = TriggerServerEvent

    L5_3 = "rahe-speakers:server:updateForcedFilter"

    L6_3 = A0_2.speakerTypeId

    L7_3 = A0_2.filterKey

    L8_3 = L3_3

    L9_3 = L3_3[L1_3]

    L10_3 = L3_3[L2_3]

    L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)

  end

  L2_2.onSelect = L3_2

  L3_2 = {}

  L3_2.title = "Delete forced filter"

  L4_2 = "Type: %s, apply method: %s"

  L5_2 = L4_2

  L4_2 = L4_2.format

  L6_2 = A0_2.filter

  L6_2 = L6_2.type

  L7_2 = A0_2.filter

  L7_2 = L7_2.applyMethod

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  L3_2.description = L4_2

  L3_2.icon = "trash"

  L3_2.serverEvent = "rahe-speakers:server:removeForcedFilter"

  L4_2 = {}

  L5_2 = A0_2.speakerTypeId

  L6_2 = A0_2.filterKey

  L4_2[1] = L5_2

  L4_2[2] = L6_2

  L3_2.args = L4_2

  L1_2[1] = L2_2

  L1_2[2] = L3_2

  L2_2 = lib

  L2_2 = L2_2.registerContext

  L3_2 = {}

  L3_2.id = "speaker-types-forced-filter"

  L4_2 = locale

  L5_2 = "Forced filter %s"

  L6_2 = A0_2.filterKey

  L4_2 = L4_2(L5_2, L6_2)

  L3_2.title = L4_2

  L3_2.options = L1_2

  L3_2.menu = "speaker-types-forced-filters"

  L2_2(L3_2)

  L2_2 = lib

  L2_2 = L2_2.showContext

  L3_2 = "speaker-types-forced-filter"

  L2_2(L3_2)

end

L1_1(L2_1, L3_1)


           

           

           

           

           

           

           


           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:addFilter"

function L2_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2

  L3_2 = source

  L4_2 = speakers

  L4_2 = L4_2[A0_2]

  if not L4_2 or not A2_2 then

    return

  end

  L5_2 = isActionPermitted

  L6_2 = L3_2

  L7_2 = PERMISSION_FILTERS

  L8_2 = L4_2

  L5_2 = L5_2(L6_2, L7_2, L8_2)

  if not L5_2 then

    return

  end

  L5_2 = L4_2.soundId

  if not L5_2 then

    L5_2 = L4_2.groupId

    if not L5_2 then

      L5_2 = notifyPlayer

      L6_2 = L3_2

      L7_2 = locale

      L8_2 = "Play something first."

      L7_2 = L7_2(L8_2)

      L8_2 = "error"

      L5_2(L6_2, L7_2, L8_2)

      return

    end

  end

  L5_2 = getSoundIds

  L6_2 = L4_2

  L5_2, L6_2 = L5_2(L6_2)

  if not L5_2 or not L6_2 then

    L7_2 = notifyPlayer

    L8_2 = L3_2

    L9_2 = locale

    L10_2 = "Play something first."

    L9_2 = L9_2(L10_2)

    L10_2 = "error"

    L7_2(L8_2, L9_2, L10_2)

    return

  end

  L7_2 = svConfig

  L7_2 = L7_2.filters

  L7_2 = L7_2[A1_2]

  if not L7_2 then

    return

  end

  L8_2 = {}

  L8_2.type = A1_2

  L9_2 = pairs

  L10_2 = L7_2

  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)

  for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do

    L15_2 = A2_2[L13_2]

    if L15_2 then

      L15_2 = A2_2[L13_2]

      L8_2[L14_2] = L15_2

    end

  end

  L9_2 = exports

  L9_2 = L9_2["rahe-audio"]

  L10_2 = L9_2

  L9_2 = L9_2.addSoundSourceFilter

  L11_2 = L5_2

  L12_2 = L6_2

  L13_2 = L8_2

  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)

  L8_2.id = L9_2

  L10_2 = table

  L10_2 = L10_2.insert

  L11_2 = L4_2.filters

  L12_2 = L8_2

  L10_2(L11_2, L12_2)

  L10_2 = notifyPlayer

  L11_2 = L3_2

  L12_2 = locale

  L13_2 = "Filter successfully created."

  L12_2 = L12_2(L13_2)

  L13_2 = "success"

  L10_2(L11_2, L12_2, L13_2)

  L10_2 = L4_2.permanent

  if L10_2 then

    L10_2 = getFilterSaveableFilters

    L11_2 = L4_2

    L10_2 = L10_2(L11_2)

    L11_2 = MySQL

    L11_2 = L11_2.update

    L12_2 = "UPDATE ra_speakers SET filters = ? WHERE uuid = ?"

    L13_2 = {}

    L14_2 = json

    L14_2 = L14_2.encode

    L15_2 = L10_2

    L14_2 = L14_2(L15_2)

    L15_2 = A0_2

    L13_2[1] = L14_2

    L13_2[2] = L15_2

    L11_2(L12_2, L13_2)

  end

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:removeFilter"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2

  L1_2 = source

  L2_2 = A0_2[1]

  L3_2 = A0_2[2]

  L4_2 = speakers

  L4_2 = L4_2[L2_2]

  if not L4_2 or not L3_2 then

    return

  end

  L5_2 = isActionPermitted

  L6_2 = L1_2

  L7_2 = PERMISSION_FILTERS

  L8_2 = L4_2

  L5_2 = L5_2(L6_2, L7_2, L8_2)

  if not L5_2 then

    return

  end

  L5_2 = getSoundIds

  L6_2 = L4_2

  L5_2, L6_2 = L5_2(L6_2)

  if not L5_2 or not L6_2 then

    L7_2 = notifyPlayer

    L8_2 = L1_2

    L9_2 = locale

    L10_2 = "Play something first."

    L9_2 = L9_2(L10_2)

    L10_2 = "error"

    L7_2(L8_2, L9_2, L10_2)

    return

  end

  L7_2 = pairs

  L8_2 = L4_2.filters

  if not L8_2 then

    L8_2 = {}

  end

  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)

  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do

    L13_2 = L12_2.id

    if L13_2 == L3_2 then

      L13_2 = table

      L13_2 = L13_2.remove

      L14_2 = L4_2.filters

      L15_2 = L11_2

      L13_2(L14_2, L15_2)

    end

  end

  L7_2 = exports

  L7_2 = L7_2["rahe-audio"]

  L8_2 = L7_2

  L7_2 = L7_2.removeSoundSourceFilter

  L9_2 = L5_2

  L10_2 = L6_2

  L11_2 = L3_2

  L7_2(L8_2, L9_2, L10_2, L11_2)

  L7_2 = notifyPlayer

  L8_2 = L1_2

  L9_2 = locale

  L10_2 = "Filter successfully removed."

  L9_2 = L9_2(L10_2)

  L10_2 = "success"

  L7_2(L8_2, L9_2, L10_2)

  L7_2 = L4_2.permanent

  if L7_2 then

    L7_2 = getFilterSaveableFilters

    L8_2 = L4_2

    L7_2 = L7_2(L8_2)

    L8_2 = MySQL

    L8_2 = L8_2.update

    L9_2 = "UPDATE ra_speakers SET filters = ? WHERE uuid = ?"

    L10_2 = {}

    L11_2 = json

    L11_2 = L11_2.encode

    L12_2 = L7_2

    L11_2 = L11_2(L12_2)

    L12_2 = L2_2

    L10_2[1] = L11_2

    L10_2[2] = L12_2

    L8_2(L9_2, L10_2)

  end

end

L0_1(L1_1, L2_1)

function L0_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L1_2 = {}

  L2_2 = ipairs

  L3_2 = A0_2.filters

  if not L3_2 then

    L3_2 = {}

  end

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = L7_2.applyMethod

    if not L8_2 then

      L8_2 = table

      L8_2 = L8_2.insert

      L9_2 = L1_2

      L10_2 = L7_2

      L8_2(L9_2, L10_2)

    end

  end

  return L1_2

end

getFilterSaveableFilters = L0_1

function L0_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L0_2 = {}

  L1_2 = pairs

  L2_2 = svConfig

  L2_2 = L2_2.filters

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = table

    L7_2 = L7_2.insert

    L8_2 = L0_2

    L9_2 = {}

    L10_2 = ucfirst

    L11_2 = L5_2

    L10_2 = L10_2(L11_2)

    L9_2.label = L10_2

    L9_2.value = L5_2

    L7_2(L8_2, L9_2)

  end

  return L0_2

end

getAllFilters = L0_1


           

           

           

           

           

           

           


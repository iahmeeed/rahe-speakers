           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

L0_1 = {}

L1_1 = {}

L2_1 = {}

L3_1 = {}

L4_1 = AddEventHandler

L5_1 = "rahe-speakers:client:receiveFilters"

function L6_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2

  L0_1 = A0_2

  L1_1 = A1_2

  L2_2 = pairs

  L3_2 = L0_1

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = L2_1

    L9_2 = {}

    L8_2[L6_2] = L9_2

    L8_2 = ipairs

    L9_2 = L7_2

    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)

    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do

      L14_2 = table

      L14_2 = L14_2.insert

      L15_2 = L2_1

      L15_2 = L15_2[L6_2]

      L16_2 = {}

      L16_2.type = "number"

      L17_2 = ucfirst

      L18_2 = L13_2

      L17_2 = L17_2(L18_2)

      L16_2.label = L17_2

      L17_2 = locale

      L18_2 = "Between %s to %s %s"

      L19_2 = L1_1

      L19_2 = L19_2[L13_2]

      L19_2 = L19_2.min

      L20_2 = L1_1

      L20_2 = L20_2[L13_2]

      L20_2 = L20_2.max

      L21_2 = L1_1

      L21_2 = L21_2[L13_2]

      L21_2 = L21_2.units

      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)

      L16_2.description = L17_2

      L16_2.icon = "wave-square"

      L17_2 = L1_1

      L17_2 = L17_2[L13_2]

      L17_2 = L17_2.default

      L16_2.default = L17_2

      L17_2 = L1_1

      L17_2 = L17_2[L13_2]

      L17_2 = L17_2.step

      L16_2.step = L17_2

      L17_2 = L1_1

      L17_2 = L17_2[L13_2]

      L17_2 = L17_2.precision

      L16_2.precision = L17_2

      L17_2 = L1_1

      L17_2 = L17_2[L13_2]

      L17_2 = L17_2.min

      L16_2.min = L17_2

      L17_2 = L1_1

      L17_2 = L17_2[L13_2]

      L17_2 = L17_2.max

      L16_2.max = L17_2

      L16_2.required = true

      L16_2.key = L13_2

      L14_2(L15_2, L16_2)

    end

    L8_2 = table

    L8_2 = L8_2.insert

    L9_2 = L3_1

    L10_2 = {}

    L10_2.filterType = L6_2

    L11_2 = ucfirst

    L12_2 = L6_2

    L11_2 = L11_2(L12_2)

    L10_2.title = L11_2

    L10_2.icon = "ear-listen"

    L8_2(L9_2, L10_2)

  end

end

L4_1(L5_1, L6_1)

function L4_1(A0_2)

  local L1_2

  L1_2 = L2_1

  L1_2 = L1_2[A0_2]

  if not L1_2 then

    L1_2 = {}

  end

  return L1_2

end

getFilterTypeInputFields = L4_1

L4_1 = AddEventHandler

L5_1 = "rahe-speakers:client:speakerFilters"

function L6_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2

  L1_2 = {}

  L2_2 = 0

  L3_2 = 0

  L4_2 = pairs

  L5_2 = A0_2.filters

  if not L5_2 then

    L5_2 = {}

  end

  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)

  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do

    L10_2 = L9_2.applyMethod

    if not L10_2 then

      L2_2 = L2_2 + 1

    else

      L3_2 = L3_2 + 1

    end

  end

  L4_2 = table

  L4_2 = L4_2.insert

  L5_2 = L1_2

  L6_2 = {}

  L7_2 = locale

  L8_2 = "Total %s active filters."

  L9_2 = L2_2

  L7_2 = L7_2(L8_2, L9_2)

  L6_2.title = L7_2

  L6_2.icon = "filter"

  L4_2(L5_2, L6_2)

  L4_2 = table

  L4_2 = L4_2.insert

  L5_2 = L1_2

  L6_2 = {}

  L7_2 = locale

  L8_2 = "New filter"

  L7_2 = L7_2(L8_2)

  L6_2.title = L7_2

  L7_2 = locale

  L8_2 = "Modify sound output."

  L7_2 = L7_2(L8_2)

  L6_2.description = L7_2

  L6_2.icon = "sliders"

  L6_2.event = "rahe-speakers:client:newFilterMenu"

  L6_2.args = A0_2

  L4_2(L5_2, L6_2)

  L4_2 = pairs

  L5_2 = A0_2.filters

  if not L5_2 then

    L5_2 = {}

  end

  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)

  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do

    L10_2 = L9_2.applyMethod

    if not L10_2 then

      L10_2 = table

      L10_2 = L10_2.insert

      L11_2 = L1_2

      L12_2 = {}

      L13_2 = "%s - %s"

      L14_2 = L13_2

      L13_2 = L13_2.format

      L15_2 = L8_2 - L3_2

      L16_2 = locale

      L17_2 = L9_2.type

      L16_2, L17_2 = L16_2(L17_2)

      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)

      L12_2.title = L13_2

      L13_2 = locale

      L14_2 = "Select to remove filter."

      L13_2 = L13_2(L14_2)

      L12_2.description = L13_2

      L12_2.icon = "fa-filter-circle-xmark"

      L12_2.serverEvent = "rahe-speakers:server:removeFilter"

      L13_2 = {}

      L14_2 = A0_2.speakerId

      L15_2 = L9_2.id

      L13_2[1] = L14_2

      L13_2[2] = L15_2

      L12_2.args = L13_2

      L10_2(L11_2, L12_2)

    end

  end

  L4_2 = lib

  L4_2 = L4_2.registerContext

  L5_2 = {}

  L5_2.id = "speaker-filter-list"

  L6_2 = locale

  L7_2 = "Speaker filters"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L5_2.menu = "speaker-settings"

  L5_2.options = L1_2

  L4_2(L5_2)

  L4_2 = lib

  L4_2 = L4_2.showContext

  L5_2 = "speaker-filter-list"

  L4_2(L5_2)

end

L4_1(L5_1, L6_1)

L4_1 = AddEventHandler

L5_1 = "rahe-speakers:client:newFilterMenu"

function L6_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2

  L1_2 = {}

  L2_2 = {}

  L3_2 = pairs

  L4_2 = A0_2.allowedFilters

  if not L4_2 then

    L4_2 = {}

  end

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    L2_2[L8_2] = true

  end

  L3_2 = pairs

  L4_2 = L3_1

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    L9_2 = L8_2.filterType

    L9_2 = L2_2[L9_2]

    if L9_2 then

      L9_2 = table

      L9_2 = L9_2.insert

      L10_2 = L1_2

      L11_2 = {}

      L12_2 = L8_2.title

      L11_2.title = L12_2

      L12_2 = L8_2.icon

      L11_2.icon = L12_2

      function L12_2()

        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3

        L0_3 = lib

        L0_3 = L0_3.inputDialog

        L1_3 = locale

        L2_3 = "Filter values"

        L1_3 = L1_3(L2_3)

        L3_3 = L8_2.filterType

        L2_3 = L2_1

        L2_3 = L2_3[L3_3]

        L0_3 = L0_3(L1_3, L2_3)

        if not L0_3 then

          return

        end

        L1_3 = TriggerServerEvent

        L2_3 = "rahe-speakers:server:addFilter"

        L3_3 = A0_2.speakerId

        L4_3 = L8_2.filterType

        L5_3 = L0_3

        L1_3(L2_3, L3_3, L4_3, L5_3)

      end

      L11_2.onSelect = L12_2

      L9_2(L10_2, L11_2)

    end

  end

  L3_2 = lib

  L3_2 = L3_2.registerContext

  L4_2 = {}

  L4_2.id = "speaker-filter-type"

  L5_2 = locale

  L6_2 = "Filter type"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.menu = "speaker-filter-list"

  L4_2.options = L1_2

  L3_2(L4_2)

  L3_2 = lib

  L3_2 = L3_2.showContext

  L4_2 = "speaker-filter-type"

  L3_2(L4_2)

end

L4_1(L5_1, L6_1)


           

           

           

           

           

           

           


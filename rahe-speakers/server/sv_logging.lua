           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1

L0_1 = nil

L1_1 = {}

L2_1 = CreateThread

function L3_1()

  local L0_2, L1_2

  L0_2 = svConfig

  L0_2 = L0_2.logWebhook

  L0_1 = L0_2

  L0_2 = L0_1

  if L0_2 then

    L0_2 = L0_1

    if "" ~= L0_2 then

      goto lbl_15

    end

  end

  L0_2 = print

  L1_2 = "[^1ERROR^7] Discord webhook not detected. Please set up your ^4logWebhook^7 in ^4editable_server/config.lua^7!"

  L0_2(L1_2)

  L0_2 = nil

  L0_1 = L0_2

  ::lbl_15::

  L0_2 = svConfig

  L0_2 = L0_2.logActions

  L1_1 = L0_2

end

L2_1(L3_1)

L2_1 = AddEventHandler

L3_1 = "rahe-speakers:server:discordLog"

function L4_1(A0_2, A1_2, A2_2, A3_2)

  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2

  L4_2 = L0_1

  if not L4_2 then

    return

  end

  L4_2 = L1_1

  L4_2 = L4_2[A2_2]

  if not L4_2 then

    return

  end

  L4_2 = getPlayerLoggingText

  L5_2 = A0_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L4_2 = "(player: %s)"

    L5_2 = L4_2

    L4_2 = L4_2.format

    L6_2 = A0_2

    L4_2 = L4_2(L5_2, L6_2)

  end

  L5_2 = {}

  L6_2 = {}

  L6_2.name = "Player"

  L6_2.value = L4_2

  L5_2[1] = L6_2

  L6_2 = pairs

  L7_2 = A3_2 or L7_2

  if not A3_2 then

    L7_2 = {}

  end

  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)

  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do

    L12_2 = type

    L13_2 = L11_2

    L12_2 = L12_2(L13_2)

    if "vector3" == L12_2 then

      L12_2 = "vector3(%.2f, %.2f, %.2f)"

      L13_2 = L12_2

      L12_2 = L12_2.format

      L14_2 = L11_2.x

      L15_2 = L11_2.y

      L16_2 = L11_2.z

      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)

      L11_2 = L12_2

    else

      L12_2 = type

      L13_2 = L11_2

      L12_2 = L12_2(L13_2)

      if "table" == L12_2 then

        L12_2 = json

        L12_2 = L12_2.encode

        L13_2 = L11_2

        L12_2 = L12_2(L13_2)

        L11_2 = L12_2

      end

    end

    L12_2 = table

    L12_2 = L12_2.insert

    L13_2 = L5_2

    L14_2 = {}

    L15_2 = ucfirst

    L16_2 = L10_2

    L15_2 = L15_2(L16_2)

    L14_2.name = L15_2

    L15_2 = tostring

    L16_2 = L11_2

    L15_2 = L15_2(L16_2)

    if not L15_2 then

      L15_2 = "-"

    end

    L14_2.value = L15_2

    L12_2(L13_2, L14_2)

  end

  L6_2 = {}

  L7_2 = {}

  L7_2.title = A2_2

  L7_2.color = 2109349

  L8_2 = "speakerId/groupId: %s"

  L9_2 = L8_2

  L8_2 = L8_2.format

  L10_2 = A1_2

  L8_2 = L8_2(L9_2, L10_2)

  L7_2.description = L8_2

  L7_2.fields = L5_2

  L6_2[1] = L7_2

  L7_2 = PerformHttpRequest

  L8_2 = L0_1

  function L9_2(A0_3, A1_3, A2_3)

  end

  L10_2 = "POST"

  L11_2 = json

  L11_2 = L11_2.encode

  L12_2 = {}

  L12_2.embeds = L6_2

  L11_2 = L11_2(L12_2)

  L12_2 = {}

  L12_2["Content-Type"] = "application/json"

  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)

end

L2_1(L3_1, L4_1)


           

           

           

           

           

           

           


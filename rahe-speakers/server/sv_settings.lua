           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:renameSpeaker"

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L2_2 = source

  L3_2 = speakers

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    return

  end

  L4_2 = isActionPermitted

  L5_2 = L2_2

  L6_2 = PERMISSION_RENAME

  L7_2 = L3_2

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  if not L4_2 then

    return

  end

  L5_2 = A1_2

  L4_2 = A1_2.len

  L4_2 = L4_2(L5_2)

  if L4_2 > 60 then

    L4_2 = notifyPlayer

    L5_2 = L2_2

    L6_2 = locale

    L7_2 = "New name is too long."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L3_2.name = A1_2

  L4_2 = L3_2.permanent

  if L4_2 then

    L4_2 = MySQL

    L4_2 = L4_2.update

    L5_2 = "UPDATE ra_speakers SET name = ? WHERE uuid = ?"

    L6_2 = {}

    L7_2 = A1_2

    L8_2 = A0_2

    L6_2[1] = L7_2

    L6_2[2] = L8_2

    L4_2(L5_2, L6_2)

  end

  L4_2 = notifyPlayer

  L5_2 = L2_2

  L6_2 = locale

  L7_2 = "Speaker renamed."

  L6_2 = L6_2(L7_2)

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:changePublicStatus"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = source

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = isActionPermitted

  L4_2 = L1_2

  L5_2 = PERMISSION_PUBLIC

  L6_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L3_2 = L2_2.public

  L3_2 = not L3_2

  L2_2.public = L3_2

  L3_2 = L2_2.permanent

  if L3_2 then

    L3_2 = MySQL

    L3_2 = L3_2.update

    L4_2 = "UPDATE ra_speakers SET public = ? WHERE uuid = ?"

    L5_2 = {}

    L6_2 = L2_2.public

    if L6_2 then

      L6_2 = 1

      if L6_2 then

        goto lbl_33

      end

    end

    L6_2 = 0

    ::lbl_33::

    L7_2 = A0_2

    L5_2[1] = L6_2

    L5_2[2] = L7_2

    L3_2(L4_2, L5_2)

  end

  L3_2 = L2_2.public

  if L3_2 then

    L3_2 = locale

    L4_2 = "Speaker is now public."

    L3_2 = L3_2(L4_2)

    if L3_2 then

      goto lbl_47

    end

  end

  L3_2 = locale

  L4_2 = "Speaker is now private."

  L3_2 = L3_2(L4_2)

  ::lbl_47::

  L4_2 = notifyPlayer

  L5_2 = L1_2

  L6_2 = L3_2

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

end

L0_1(L1_1, L2_1)


           

           

           

           

           

           

           


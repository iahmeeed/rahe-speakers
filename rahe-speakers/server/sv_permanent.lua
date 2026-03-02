           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1

L0_1 = "INSERT INTO ra_speakers (uuid, name, type_id, group_id, volume, `range`, x, y, z, rot_x, rot_y, rot_z, filters, public, bucket_id, player_identifier) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"

L1_1 = "UPDATE ra_speakers SET x = ?, y = ?, z = ?, rot_x = ?, rot_y = ?, rot_z = ? WHERE uuid = ?"

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2

  L2_2 = MySQL

  L2_2 = L2_2.insert

  L2_2 = L2_2.await

  L3_2 = L0_1

  L4_2 = {}

  L5_2 = A1_2.id

  L6_2 = A1_2.name

  L7_2 = A1_2.typeId

  L8_2 = A1_2.groupId

  L9_2 = A1_2.volume

  L10_2 = A1_2.range

  L11_2 = formatFloat

  L12_2 = A1_2.coords

  L12_2 = L12_2.x

  L11_2 = L11_2(L12_2)

  L12_2 = formatFloat

  L13_2 = A1_2.coords

  L13_2 = L13_2.y

  L12_2 = L12_2(L13_2)

  L13_2 = formatFloat

  L14_2 = A1_2.coords

  L14_2 = L14_2.z

  L13_2 = L13_2(L14_2)

  L14_2 = formatFloat

  L15_2 = A1_2.rotation

  L15_2 = L15_2.x

  L14_2 = L14_2(L15_2)

  L15_2 = formatFloat

  L16_2 = A1_2.rotation

  L16_2 = L16_2.y

  L15_2 = L15_2(L16_2)

  L16_2 = formatFloat

  L17_2 = A1_2.rotation

  L17_2 = L17_2.z

  L16_2 = L16_2(L17_2)

  L17_2 = json

  L17_2 = L17_2.encode

  L18_2 = getFilterSaveableFilters

  L19_2 = A1_2

  L18_2, L19_2, L20_2, L21_2 = L18_2(L19_2)

  L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)

  L18_2 = A1_2.public

  if L18_2 then

    L18_2 = 1

    if L18_2 then

      goto lbl_50

    end

  end

  L18_2 = 0

  ::lbl_50::

  L19_2 = A1_2.bucketId

  L20_2 = getPlayerIdentifier

  L21_2 = A0_2

  L20_2, L21_2 = L20_2(L21_2)

  L4_2[1] = L5_2

  L4_2[2] = L6_2

  L4_2[3] = L7_2

  L4_2[4] = L8_2

  L4_2[5] = L9_2

  L4_2[6] = L10_2

  L4_2[7] = L11_2

  L4_2[8] = L12_2

  L4_2[9] = L13_2

  L4_2[10] = L14_2

  L4_2[11] = L15_2

  L4_2[12] = L16_2

  L4_2[13] = L17_2

  L4_2[14] = L18_2

  L4_2[15] = L19_2

  L4_2[16] = L20_2

  L4_2[17] = L21_2

  return L2_2(L3_2, L4_2)

end

insertPermanentSpeaker = L2_1

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:makePermanent"

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = source

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = hasPermanentPermissions

  L4_2 = L1_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "You don't have permissions to mark speakers as permanent."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = isActionPermitted

  L4_2 = L1_2

  L5_2 = PERMISSION_PERMANENT

  L6_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L3_2 = L2_2.permanent

  if L3_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "You can't do that on a permanent speaker."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = L2_2.netId

  if not L3_2 then

    L3_2 = L2_2.carriedBy

    if not L3_2 then

      goto lbl_53

    end

  end

  L3_2 = notifyPlayer

  L4_2 = L1_2

  L5_2 = locale

  L6_2 = "In order to do this the speaker must be placed on ground."

  L5_2 = L5_2(L6_2)

  L6_2 = "error"

  L3_2(L4_2, L5_2, L6_2)

  do return end

  ::lbl_53::

  L2_2.permanent = true

  L3_2 = insertPermanentSpeaker

  L4_2 = L1_2

  L5_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2)

  L4_2 = notifyPlayer

  L5_2 = L1_2

  L6_2 = locale

  L7_2 = "Speaker is now permanent."

  L6_2 = L6_2(L7_2)

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

end

L2_1(L3_1, L4_1)

L2_1 = RegisterNetEvent

L3_1 = "rahe-speakers:server:moveSpeaker"

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2

  L1_2 = source

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = isActionPermitted

  L4_2 = L1_2

  L5_2 = PERMISSION_GIZMO

  L6_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L3_2 = L2_2.permanent

  if not L3_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "You can only do that on a permanent speaker."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = getSoundIds

  L4_2 = L2_2

  L3_2, L4_2 = L3_2(L4_2)

  L5_2 = lib

  L5_2 = L5_2.callback

  L5_2 = L5_2.await

  L6_2 = "rahe-speakers:client:getNewCoords"

  L7_2 = L1_2

  L8_2 = L3_2

  L9_2 = L4_2

  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)

  if L5_2 then

    L6_2 = L5_2[1]

    if L6_2 then

      L6_2 = L5_2[2]

      if L6_2 then

        goto lbl_46

      end

    end

  end

  do return end

  ::lbl_46::

  L6_2 = L5_2[1]

  L7_2 = L5_2[2]

  L8_2 = GetPlayerPed

  L9_2 = L1_2

  L8_2 = L8_2(L9_2)

  L9_2 = GetEntityCoords

  L10_2 = L8_2

  L9_2 = L9_2(L10_2)

  L10_2 = L6_2 - L9_2

  L10_2 = #L10_2

  if L10_2 > 10.0 then

    L10_2 = notifyPlayer

    L11_2 = L1_2

    L12_2 = "Move closer to the speaker."

    L13_2 = "error"

    L10_2(L11_2, L12_2, L13_2)

    return

  end

  L2_2.coords = L6_2

  L10_2 = updatePointCoords

  L11_2 = L2_2.id

  L12_2 = L6_2

  L13_2 = L7_2

  L10_2(L11_2, L12_2, L13_2)

  L10_2 = notifyPlayer

  L11_2 = L1_2

  L12_2 = locale

  L13_2 = "Speaker successfully moved."

  L12_2 = L12_2(L13_2)

  L13_2 = "success"

  L10_2(L11_2, L12_2, L13_2)

  L10_2 = MySQL

  L10_2 = L10_2.update

  L11_2 = L1_1

  L12_2 = {}

  L13_2 = L6_2.x

  L14_2 = L6_2.y

  L15_2 = L6_2.z

  L16_2 = L7_2.x

  L17_2 = L7_2.y

  L18_2 = L7_2.z

  L19_2 = L2_2.id

  L12_2[1] = L13_2

  L12_2[2] = L14_2

  L12_2[3] = L15_2

  L12_2[4] = L16_2

  L12_2[5] = L17_2

  L12_2[6] = L18_2

  L12_2[7] = L19_2

  L10_2(L11_2, L12_2)

end

L2_1(L3_1, L4_1)


           

           

           

           

           

           

           


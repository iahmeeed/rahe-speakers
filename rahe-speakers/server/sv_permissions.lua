           

           

           

           

           

           

           

local L0_1, L1_1

PERMISSION_QUEUE = "useQueue"

PERMISSION_CARRY = "carry"

PERMISSION_STORE = "store"

PERMISSION_PUBLIC = "public"

PERMISSION_RENAME = "rename"

PERMISSION_FILTERS = "useFilters"

PERMISSION_SETTINGS = "settings"

PERMISSION_PERMANENT = "permanent"

PERMISSION_ADD_GROUP = "addGroup"

PERMISSION_PLAY_MUSIC = "playMusic"

PERMISSION_PAUSE_RESUME = "pauseResume"

PERMISSION_VOLUME_RANGE = "volumeRange"

PERMISSION_VEHICLE_ATTACH = "attachVehicle"

PERMISSION_GIZMO = "gizmo"

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2

  L3_2 = hasAdminPermissions

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  if L3_2 then

    L3_2 = true

    return L3_2

  end

  L3_2 = getPlayerIdentifier

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  L4_2 = A2_2.identifier

  if L4_2 == L3_2 then

    L4_2 = true

    return L4_2

  end

  L4_2 = A2_2.public

  if L4_2 then

    L4_2 = svConfig

    L4_2 = L4_2.publicSpeakerPermissions

    L4_2 = L4_2[A1_2]

    if L4_2 then

      L4_2 = true

      return L4_2

    end

  end

  L4_2 = notifyPlayer

  L5_2 = A0_2

  L6_2 = locale

  L7_2 = "This speaker is neither public nor does it belong to you."

  L6_2 = L6_2(L7_2)

  L7_2 = "error"

  L4_2(L5_2, L6_2, L7_2)

  L4_2 = false

  return L4_2

end

isActionPermitted = L0_1

function L0_1(A0_2)

  local L1_2

  L1_2 = svConfig

  L1_2 = L1_2.publicSpeakerPermissions

  L1_2 = L1_2[A0_2]

  L1_2 = nil ~= L1_2

  return L1_2

end

isPublicPermission = L0_1

function L0_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L0_2 = {}

  L1_2 = {}

  L1_2.label = "PERMISSION_QUEUE"

  L1_2.value = "useQueue"

  L2_2 = {}

  L2_2.label = "PERMISSION_CARRY"

  L2_2.value = "carry"

  L3_2 = {}

  L3_2.label = "PERMISSION_STORE"

  L3_2.value = "store"

  L4_2 = {}

  L4_2.label = "PERMISSION_PUBLIC"

  L4_2.value = "public"

  L5_2 = {}

  L5_2.label = "PERMISSION_RENAME"

  L5_2.value = "rename"

  L6_2 = {}

  L6_2.label = "PERMISSION_FILTERS"

  L6_2.value = "useFilters"

  L7_2 = {}

  L7_2.label = "PERMISSION_SETTINGS"

  L7_2.value = "settings"

  L8_2 = {}

  L8_2.label = "PERMISSION_PERMANENT"

  L8_2.value = "permanent"

  L9_2 = {}

  L9_2.label = "PERMISSION_ADD_GROUP"

  L9_2.value = "addGroup"

  L10_2 = {}

  L10_2.label = "PERMISSION_PLAY_MUSIC"

  L10_2.value = "playMusic"

  L11_2 = {}

  L11_2.label = "PERMISSION_PAUSE_RESUME"

  L11_2.value = "pauseResume"

  L12_2 = {}

  L12_2.label = "PERMISSION_VOLUME_RANGE"

  L12_2.value = "volumeRange"

  L13_2 = {}

  L13_2.label = "PERMISSION_VEHICLE_ATTACH"

  L13_2.value = "attachVehicle"

  L14_2 = {}

  L14_2.label = "PERMISSION_GIZMO"

  L14_2.value = "gizmo"

  L0_2[1] = L1_2

  L0_2[2] = L2_2

  L0_2[3] = L3_2

  L0_2[4] = L4_2

  L0_2[5] = L5_2

  L0_2[6] = L6_2

  L0_2[7] = L7_2

  L0_2[8] = L8_2

  L0_2[9] = L9_2

  L0_2[10] = L10_2

  L0_2[11] = L11_2

  L0_2[12] = L12_2

  L0_2[13] = L13_2

  L0_2[14] = L14_2

  return L0_2

end

getAllPermissions = L0_1


           

           

           

           

           

           

           


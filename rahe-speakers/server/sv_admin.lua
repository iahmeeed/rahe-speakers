           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

L0_1 = "UPDATE ra_speaker_types SET label = ?, description = ?, image = ?, model = ?, max_volume = ?, max_range = ?, permissions = ?, allowed_filters = ?, forced_filters = ?, attach_data = ?, animation_data = ?, item_id = ?, price = ? WHERE id = ?"

L1_1 = "INSERT INTO ra_speaker_types (label, description, image, model, max_volume, max_range, permissions, allowed_filters, forced_filters, attach_data, animation_data, item_id, price) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"

L2_1 = "UPDATE ra_speaker_types SET forced_filters = ? WHERE id = ?"

L3_1 = "UPDATE ra_speaker_types SET attach_data = ? WHERE id = ?"

L4_1 = "UPDATE ra_speaker_types SET animation_data = ? WHERE id = ?"

L5_1 = {}

L6_1 = {}

L6_1.value = "distance"

L6_1.label = "Distance based"

L7_1 = {}

L7_1.value = "insideInterior"

L7_1.label = "Interior difference"

L8_1 = {}

L8_1.value = "insideVehicle"

L8_1.label = "Inside vehicle"

L5_1[1] = L6_1

L5_1[2] = L7_1

L5_1[3] = L8_1

speakersKilled = false

L6_1 = CreateThread

function L7_1()

  local L0_2, L1_2, L2_2

  L0_2 = lib

  L0_2 = L0_2.addAce

  L1_2 = svConfig

  L1_2 = L1_2.adminPrincipal

  L2_2 = "speakers.admin"

  L0_2(L1_2, L2_2)

end

L6_1(L7_1)

function L6_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = svConfig

  L2_2 = L2_2.speakerTypes

  if not L2_2 then

    L2_2 = {}

  end

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.id

    if L7_2 == A0_2 then

      return L6_2

    end

  end

end

getSpeakerTypeById = L6_1

function L6_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = svConfig

  L2_2 = L2_2.speakerTypes

  if not L2_2 then

    L2_2 = {}

  end

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.itemId

    if L7_2 == A0_2 then

      return L6_2

    end

  end

end

getSpeakerTypeByItemId = L6_1

function L6_1(A0_2)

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

    L11_2 = L7_2.id

    L10_2.id = L11_2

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

    L11_2 = L7_2.inShop

    L10_2.inShop = L11_2

    L8_2(L9_2, L10_2)

  end

  L2_2 = getMaxRangeVolume

  L2_2, L3_2 = L2_2()

  L4_2 = TriggerClientEvent

  L5_2 = "rahe-speakers:client:speakerTypeAdminMenu"

  L6_2 = A0_2

  L7_2 = L1_2

  L8_2 = L2_2

  L9_2 = L3_2

  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)

end

openSpeakerTypesMenu = L6_1

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:createNewSpeakerType"

function L8_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2

  L0_2 = source

  L1_2 = hasAdminPermissions

  L2_2 = L0_2

  L1_2 = L1_2(L2_2)

  if not L1_2 then

    return

  end

  L1_2 = getAllPermissions

  L1_2 = L1_2()

  L2_2 = getAllFilters

  L2_2 = L2_2()

  L3_2 = lib

  L3_2 = L3_2.callback

  L3_2 = L3_2.await

  L4_2 = "rahe-speakers:client:getSpeakerOptions"

  L5_2 = L0_2

  L6_2 = L1_2

  L7_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)

  if not L3_2 then

    return

  end

  L4_2 = L3_2[1]

  L5_2 = L3_2[2]

  L6_2 = L3_2[3]

  L7_2 = L3_2[4]

  L8_2 = L3_2[5]

  L9_2 = L3_2[6]

  L10_2 = L3_2[7]

  L11_2 = L3_2[8]

  L12_2 = L3_2[9]

  L13_2 = L3_2[10]

  if not L12_2 or "" == L12_2 then

    L12_2 = nil

  end

  if not L13_2 or "" == L13_2 then

    L13_2 = nil

  end

  L14_2 = {}

  L14_2.title = L4_2

  L14_2.description = L5_2

  L14_2.image = L6_2

  L14_2.textModel = L7_2

  L15_2 = joaat

  L16_2 = L7_2

  L15_2 = L15_2(L16_2)

  L14_2.model = L15_2

  L14_2.maxVolume = L8_2

  L14_2.maxRange = L9_2

  L14_2.allowedFilters = L11_2

  L14_2.inShop = false

  L14_2.itemId = L12_2

  L14_2.price = L13_2

  L15_2 = {}

  L16_2 = pairs

  L17_2 = L10_2

  L16_2, L17_2, L18_2, L19_2 = L16_2(L17_2)

  for L20_2, L21_2 in L16_2, L17_2, L18_2, L19_2 do

    L15_2[L21_2] = true

  end

  L14_2.permissions = L15_2

  L16_2 = MySQL

  L16_2 = L16_2.insert

  L16_2 = L16_2.await

  L17_2 = L1_1

  L18_2 = {}

  L19_2 = L14_2.title

  L20_2 = L14_2.description

  L21_2 = L14_2.image

  L22_2 = L14_2.textModel

  L23_2 = L14_2.maxVolume

  L24_2 = L14_2.maxRange

  L25_2 = json

  L25_2 = L25_2.encode

  L26_2 = L14_2.permissions

  if not L26_2 then

    L26_2 = {}

  end

  L25_2 = L25_2(L26_2)

  L26_2 = json

  L26_2 = L26_2.encode

  L27_2 = L14_2.allowedFilters

  if not L27_2 then

    L27_2 = {}

  end

  L26_2 = L26_2(L27_2)

  L27_2 = json

  L27_2 = L27_2.encode

  L28_2 = L14_2.forcedFilters

  if not L28_2 then

    L28_2 = {}

  end

  L27_2 = L27_2(L28_2)

  L28_2 = json

  L28_2 = L28_2.encode

  L29_2 = L14_2.attachData

  if not L29_2 then

    L29_2 = {}

  end

  L28_2 = L28_2(L29_2)

  L29_2 = json

  L29_2 = L29_2.encode

  L30_2 = L14_2.animationData

  if not L30_2 then

    L30_2 = {}

  end

  L29_2 = L29_2(L30_2)

  L30_2 = L14_2.itemId

  L31_2 = L14_2.price

  L18_2[1] = L19_2

  L18_2[2] = L20_2

  L18_2[3] = L21_2

  L18_2[4] = L22_2

  L18_2[5] = L23_2

  L18_2[6] = L24_2

  L18_2[7] = L25_2

  L18_2[8] = L26_2

  L18_2[9] = L27_2

  L18_2[10] = L28_2

  L18_2[11] = L29_2

  L18_2[12] = L30_2

  L18_2[13] = L31_2

  L16_2 = L16_2(L17_2, L18_2)

  L14_2.id = L16_2

  L17_2 = table

  L17_2 = L17_2.insert

  L18_2 = svConfig

  L18_2 = L18_2.speakerTypes

  L19_2 = L14_2

  L17_2(L18_2, L19_2)

  L17_2 = notifyPlayer

  L18_2 = L0_2

  L19_2 = locale

  L20_2 = "New speaker type successfully added."

  L19_2 = L19_2(L20_2)

  L20_2 = "success"

  L17_2(L18_2, L19_2, L20_2)

  L17_2 = TriggerEvent

  L18_2 = "rahe-speakers:server:speakerTypeCreated"

  L19_2 = lib

  L19_2 = L19_2.table

  L19_2 = L19_2.deepclone

  L20_2 = L14_2

  L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2 = L19_2(L20_2)

  L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)

end

L6_1(L7_1, L8_1)

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:editSpeakerType"

function L8_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2

  L1_2 = source

  L2_2 = hasAdminPermissions

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = getSpeakerTypeById

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L3_2 = getAllPermissions

  L3_2 = L3_2()

  L4_2 = getAllFilters

  L4_2 = L4_2()

  L5_2 = lib

  L5_2 = L5_2.callback

  L5_2 = L5_2.await

  L6_2 = "rahe-speakers:client:getExistingSpeakerTypeOptions"

  L7_2 = L1_2

  L8_2 = L3_2

  L9_2 = L4_2

  L10_2 = L2_2

  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)

  if not L5_2 then

    return

  end

  L6_2 = L5_2[1]

  L7_2 = L5_2[2]

  L8_2 = L5_2[3]

  L9_2 = L5_2[4]

  L10_2 = tonumber

  L11_2 = L5_2[5]

  L10_2 = L10_2(L11_2)

  L11_2 = tonumber

  L12_2 = L5_2[6]

  L11_2 = L11_2(L12_2)

  L12_2 = L5_2[7]

  L13_2 = L5_2[8]

  L14_2 = L5_2[9]

  L15_2 = L5_2[10]

  if not L14_2 or "" == L14_2 then

    L14_2 = nil

  end

  if not L15_2 or "" == L15_2 then

    L15_2 = nil

  end

  L16_2 = L2_2.textModel

  L16_2 = L16_2 ~= L9_2

  L2_2.title = L6_2

  L2_2.description = L7_2

  L2_2.image = L8_2

  L17_2 = joaat

  L18_2 = L9_2

  L17_2 = L17_2(L18_2)

  L2_2.model = L17_2

  L2_2.textModel = L9_2

  L2_2.maxVolume = L10_2

  L2_2.maxRange = L11_2

  L2_2.allowedFilters = L13_2

  L2_2.itemId = L14_2

  L2_2.price = L15_2

  L17_2 = {}

  L18_2 = pairs

  L19_2 = L12_2

  L18_2, L19_2, L20_2, L21_2 = L18_2(L19_2)

  for L22_2, L23_2 in L18_2, L19_2, L20_2, L21_2 do

    L17_2[L23_2] = true

  end

  L2_2.permissions = L17_2

  L18_2 = MySQL

  L18_2 = L18_2.update

  L19_2 = L0_1

  L20_2 = {}

  L21_2 = L2_2.title

  L22_2 = L2_2.description

  L23_2 = L2_2.image

  L24_2 = L2_2.textModel

  L25_2 = L2_2.maxVolume

  L26_2 = L2_2.maxRange

  L27_2 = json

  L27_2 = L27_2.encode

  L28_2 = L2_2.permissions

  if not L28_2 then

    L28_2 = {}

  end

  L27_2 = L27_2(L28_2)

  L28_2 = json

  L28_2 = L28_2.encode

  L29_2 = L2_2.allowedFilters

  if not L29_2 then

    L29_2 = {}

  end

  L28_2 = L28_2(L29_2)

  L29_2 = json

  L29_2 = L29_2.encode

  L30_2 = L2_2.forcedFilters

  if not L30_2 then

    L30_2 = {}

  end

  L29_2 = L29_2(L30_2)

  L30_2 = json

  L30_2 = L30_2.encode

  L31_2 = L2_2.attachData

  if not L31_2 then

    L31_2 = {}

  end

  L30_2 = L30_2(L31_2)

  L31_2 = json

  L31_2 = L31_2.encode

  L32_2 = L2_2.animationData

  if not L32_2 then

    L32_2 = {}

  end

  L31_2 = L31_2(L32_2)

  L32_2 = L2_2.itemId

  L33_2 = L2_2.price

  L34_2 = L2_2.id

  L20_2[1] = L21_2

  L20_2[2] = L22_2

  L20_2[3] = L23_2

  L20_2[4] = L24_2

  L20_2[5] = L25_2

  L20_2[6] = L26_2

  L20_2[7] = L27_2

  L20_2[8] = L28_2

  L20_2[9] = L29_2

  L20_2[10] = L30_2

  L20_2[11] = L31_2

  L20_2[12] = L32_2

  L20_2[13] = L33_2

  L20_2[14] = L34_2

  L18_2(L19_2, L20_2)

  L18_2 = notifyPlayer

  L19_2 = L1_2

  L20_2 = locale

  L21_2 = "Speaker type successfully updated."

  L20_2 = L20_2(L21_2)

  L21_2 = "success"

  L18_2(L19_2, L20_2, L21_2)

  L18_2 = TriggerEvent

  L19_2 = "rahe-speakers:server:speakerTypeUpdated"

  L20_2 = lib

  L20_2 = L20_2.table

  L20_2 = L20_2.deepclone

  L21_2 = L2_2

  L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2 = L20_2(L21_2)

  L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)

  if L16_2 then

    L18_2 = vector3

    L19_2 = L2_2.attachData

    L19_2 = L19_2.xCoord

    L20_2 = L2_2.attachData

    L20_2 = L20_2.yCoord

    L21_2 = L2_2.attachData

    L21_2 = L21_2.zCoord

    L18_2 = L18_2(L19_2, L20_2, L21_2)

    L19_2 = vector3

    L20_2 = L2_2.attachData

    L20_2 = L20_2.xRotation

    L21_2 = L2_2.attachData

    L21_2 = L21_2.yRotation

    L22_2 = L2_2.attachData

    L22_2 = L22_2.zRotation

    L19_2 = L19_2(L20_2, L21_2, L22_2)

    L20_2 = updateRegistry

    L21_2 = L2_2.attachData

    L21_2 = L21_2.key

    L22_2 = L2_2.model

    L23_2 = L18_2

    L24_2 = L19_2

    L25_2 = L2_2.attachData

    L25_2 = L25_2.bone

    L20_2(L21_2, L22_2, L23_2, L24_2, L25_2)

  end

end

L6_1(L7_1, L8_1)

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:getSpeakerItem"

function L8_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = source

  L2_2 = hasAdminPermissions

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = getSpeakerTypeById

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L3_2 = getItemDataForSpeakerType

  L4_2 = L2_2

  L3_2, L4_2 = L3_2(L4_2)

  L5_2 = framework

  L5_2 = L5_2.giveItem

  L6_2 = L1_2

  L7_2 = L3_2

  L8_2 = 1

  L9_2 = L4_2

  L5_2(L6_2, L7_2, L8_2, L9_2)

end

L6_1(L7_1, L8_1)

function L6_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L0_2 = shConfig

  L0_2 = L0_2.framework

  if "PRP" ~= L0_2 then

    return

  end

  L0_2 = 29

  L1_2 = exports

  L1_2 = L1_2["prp-inventory"]

  L2_2 = L1_2

  L1_2 = L1_2.removeShopItemById

  L3_2 = L0_2

  L4_2 = svConfig

  L4_2 = L4_2.inventoryItemId

  L1_2(L2_2, L3_2, L4_2)

  L1_2 = MySQL

  L1_2 = L1_2.query

  L1_2 = L1_2.await

  L2_2 = "SELECT * FROM ra_speaker_types"

  L1_2 = L1_2(L2_2)

  L2_2 = pairs

  L3_2 = L1_2

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = L7_2.in_store

    if not L8_2 then

    else

      L8_2 = exports

      L8_2 = L8_2["prp-inventory"]

      L9_2 = L8_2

      L8_2 = L8_2.addShopItem

      L10_2 = L0_2

      L11_2 = svConfig

      L11_2 = L11_2.inventoryItemId

      L12_2 = 1000

      L13_2 = {}

      L14_2 = L7_2.id

      L13_2.typeId = L14_2

      L14_2 = L7_2.label

      L13_2.CustomItemLabel = L14_2

      L14_2 = L7_2.image

      L13_2.CustomItemImage = L14_2

      L14_2 = L7_2.description

      L13_2.CustomItemText = L14_2

      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)

    end

  end

end

syncStoreItems = L6_1

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:sendSpeakerTypeToShop"

function L8_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = source

  L2_2 = hasAdminPermissions

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = getSpeakerTypeById

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L3_2 = L2_2.price

  if not L3_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "The speaker doesn't have a price. Set it using /speakertypes."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = L2_2.inShop

  L3_2 = not L3_2

  L2_2.inShop = L3_2

  L3_2 = MySQL

  L3_2 = L3_2.update

  L4_2 = "UPDATE ra_speaker_types SET in_shop = ? WHERE id = ?"

  L5_2 = {}

  L6_2 = L2_2.inShop

  L7_2 = L2_2.id

  L5_2[1] = L6_2

  L5_2[2] = L7_2

  function L6_2()

    local L0_3, L1_3

    L0_3 = syncStoreItems

    L0_3()

  end

  L3_2(L4_2, L5_2, L6_2)

  L3_2 = L2_2.inShop

  if L3_2 then

    L3_2 = locale

    L4_2 = "Speaker type successfully sent to the shop."

    L3_2 = L3_2(L4_2)

    if L3_2 then

      goto lbl_49

    end

  end

  L3_2 = locale

  L4_2 = "Speaker type successfully removed from the shop."

  L3_2 = L3_2(L4_2)

  ::lbl_49::

  L4_2 = notifyPlayer

  L5_2 = L1_2

  L6_2 = L3_2

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

end

L6_1(L7_1, L8_1)

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:editSpeakerForcedFilters"

function L8_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L1_2 = source

  L2_2 = hasAdminPermissions

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = getSpeakerTypeById

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L3_2 = getAllFilters

  L3_2 = L3_2()

  L4_2 = TriggerClientEvent

  L5_2 = "rahe-speakers:client:speakerForcedFiltersMenu"

  L6_2 = L1_2

  L7_2 = A0_2

  L8_2 = L3_2

  L9_2 = L5_1

  L10_2 = L2_2.forcedFilters

  if not L10_2 then

    L10_2 = {}

  end

  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)

end

L6_1(L7_1, L8_1)

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:editSpeakerAttachData"

function L8_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2

  L1_2 = source

  L2_2 = hasAdminPermissions

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = getSpeakerTypeById

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L3_2 = lib

  L3_2 = L3_2.callback

  L3_2 = L3_2.await

  L4_2 = "rahe-speakers:client:getSpeakerTypeAttachData"

  L5_2 = L1_2

  L6_2 = L2_2.attachData

  if not L6_2 then

    L6_2 = {}

  end

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L4_2 = L3_2[1]

  if L4_2 and "" ~= L4_2 then

    L5_2 = L3_2[2]

    if not L5_2 then

      L5_2 = 28422

    end

    L6_2 = L3_2[3]

    if not L6_2 then

      L6_2 = 0.0

    end

    L6_2 = L6_2 + 0.0

    L7_2 = L3_2[4]

    if not L7_2 then

      L7_2 = 0.0

    end

    L7_2 = L7_2 + 0.0

    L8_2 = L3_2[5]

    if not L8_2 then

      L8_2 = 0.0

    end

    L8_2 = L8_2 + 0.0

    L9_2 = L3_2[6]

    if not L9_2 then

      L9_2 = 0.0

    end

    L9_2 = L9_2 + 0.0

    L10_2 = L3_2[7]

    if not L10_2 then

      L10_2 = 0.0

    end

    L10_2 = L10_2 + 0.0

    L11_2 = L3_2[8]

    if not L11_2 then

      L11_2 = 0.0

    end

    L11_2 = L11_2 + 0.0

    L12_2 = L3_2[9]

    if not L12_2 then

      L12_2 = "none"

    end

    L13_2 = L3_2[10]

    if not L13_2 then

      L13_2 = {}

    end

    L14_2 = {}

    L2_2.attachData = L14_2

    L14_2 = L2_2.attachData

    L14_2.key = L4_2

    L14_2 = L2_2.attachData

    L14_2.bone = L5_2

    L14_2 = L2_2.attachData

    L14_2.xCoord = L6_2

    L14_2 = L2_2.attachData

    L14_2.yCoord = L7_2

    L14_2 = L2_2.attachData

    L14_2.zCoord = L8_2

    L14_2 = L2_2.attachData

    L14_2.xRotation = L9_2

    L14_2 = L2_2.attachData

    L14_2.yRotation = L10_2

    L14_2 = L2_2.attachData

    L14_2.zRotation = L11_2

    L14_2 = L2_2.attachData

    L14_2.vehicleAttach = L12_2

    L14_2 = L2_2.attachData

    L14_2.vehicleClasses = L13_2

    L14_2 = vector3

    L15_2 = L2_2.attachData

    L15_2 = L15_2.xCoord

    L16_2 = L2_2.attachData

    L16_2 = L16_2.yCoord

    L17_2 = L2_2.attachData

    L17_2 = L17_2.zCoord

    L14_2 = L14_2(L15_2, L16_2, L17_2)

    L15_2 = vector3

    L16_2 = L2_2.attachData

    L16_2 = L16_2.xRotation

    L17_2 = L2_2.attachData

    L17_2 = L17_2.yRotation

    L18_2 = L2_2.attachData

    L18_2 = L18_2.zRotation

    L15_2 = L15_2(L16_2, L17_2, L18_2)

    L16_2 = updateRegistry

    L17_2 = L4_2

    L18_2 = L2_2.model

    L19_2 = L14_2

    L20_2 = L15_2

    L21_2 = L2_2.attachData

    L21_2 = L21_2.bone

    L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)

  else

    L2_2.attachData = nil

  end

  L5_2 = notifyPlayer

  L6_2 = L1_2

  L7_2 = locale

  L8_2 = "Attach data successfully updated."

  L7_2 = L7_2(L8_2)

  L8_2 = "success"

  L5_2(L6_2, L7_2, L8_2)

  L5_2 = MySQL

  L5_2 = L5_2.update

  L6_2 = L3_1

  L7_2 = {}

  L8_2 = json

  L8_2 = L8_2.encode

  L9_2 = L2_2.attachData

  if not L9_2 then

    L9_2 = {}

  end

  L8_2 = L8_2(L9_2)

  L9_2 = L2_2.id

  L7_2[1] = L8_2

  L7_2[2] = L9_2

  L5_2(L6_2, L7_2)

end

L6_1(L7_1, L8_1)

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:editSpeakerAnimationData"

function L8_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L1_2 = source

  L2_2 = hasAdminPermissions

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L2_2 = getSpeakerTypeById

  L3_2 = A0_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  L3_2 = lib

  L3_2 = L3_2.callback

  L3_2 = L3_2.await

  L4_2 = "rahe-speakers:client:getSpeakerTypeAnimationData"

  L5_2 = L1_2

  L6_2 = L2_2.animationData

  if not L6_2 then

    L6_2 = {}

  end

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L4_2 = L3_2[1]

  L5_2 = L3_2[2]

  if L4_2 and "" ~= L4_2 then

    L6_2 = {}

    L2_2.animationData = L6_2

    L6_2 = L2_2.animationData

    L6_2.animationDict = L4_2

    L6_2 = L2_2.animationData

    L7_2 = L5_2 or L7_2

    if not L5_2 then

      L7_2 = "idle"

    end

    L6_2.animationName = L7_2

    L6_2 = L2_2.animationData

    L6_2.blendInSpeed = 8.0

    L6_2 = L2_2.animationData

    L6_2.blendOutSpeed = -8

    L6_2 = L2_2.animationData

    L6_2.duration = -1

    L6_2 = L2_2.animationData

    L6_2.flag = 49

    L6_2 = L2_2.animationData

    L6_2.playbackRate = 0

    L6_2 = L2_2.animationData

    L6_2.lockX = 0

    L6_2 = L2_2.animationData

    L6_2.lockY = 0

    L6_2 = L2_2.animationData

    L6_2.lockZ = 0

  else

    L2_2.animationData = nil

  end

  L6_2 = notifyPlayer

  L7_2 = L1_2

  L8_2 = locale

  L9_2 = "Animation data successfully updated."

  L8_2 = L8_2(L9_2)

  L9_2 = "success"

  L6_2(L7_2, L8_2, L9_2)

  L6_2 = MySQL

  L6_2 = L6_2.update

  L7_2 = L4_1

  L8_2 = {}

  L9_2 = json

  L9_2 = L9_2.encode

  L10_2 = L2_2.animationData

  if not L10_2 then

    L10_2 = {}

  end

  L9_2 = L9_2(L10_2)

  L10_2 = L2_2.id

  L8_2[1] = L9_2

  L8_2[2] = L10_2

  L6_2(L7_2, L8_2)

end

L6_1(L7_1, L8_1)

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:addForcedFilter"

function L8_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L2_2 = source

  L3_2 = hasAdminPermissions

  L4_2 = L2_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    return

  end

  L3_2 = getSpeakerTypeById

  L4_2 = A0_2

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    return

  end

  L4_2 = L3_2.forcedFilters

  if not L4_2 then

    L4_2 = {}

    L3_2.forcedFilters = L4_2

  end

  L4_2 = table

  L4_2 = L4_2.insert

  L5_2 = L3_2.forcedFilters

  L6_2 = {}

  L7_2 = A1_2[1]

  L6_2.type = L7_2

  L7_2 = A1_2[2]

  L6_2.applyMethod = L7_2

  L4_2(L5_2, L6_2)

  L4_2 = getAllFilters

  L4_2 = L4_2()

  L5_2 = TriggerClientEvent

  L6_2 = "rahe-speakers:client:speakerForcedFiltersMenu"

  L7_2 = L2_2

  L8_2 = A0_2

  L9_2 = L4_2

  L10_2 = L5_1

  L11_2 = L3_2.forcedFilters

  if not L11_2 then

    L11_2 = {}

  end

  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)

  L5_2 = notifyPlayer

  L6_2 = L2_2

  L7_2 = locale

  L8_2 = "Forced filter successfully added."

  L7_2 = L7_2(L8_2)

  L8_2 = "success"

  L5_2(L6_2, L7_2, L8_2)

  L5_2 = MySQL

  L5_2 = L5_2.update

  L6_2 = L2_1

  L7_2 = {}

  L8_2 = json

  L8_2 = L8_2.encode

  L9_2 = L3_2.forcedFilters

  L8_2 = L8_2(L9_2)

  L9_2 = L3_2.id

  L7_2[1] = L8_2

  L7_2[2] = L9_2

  L5_2(L6_2, L7_2)

end

L6_1(L7_1, L8_1)

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:updateForcedFilter"

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)

  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2

  L5_2 = source

  L6_2 = hasAdminPermissions

  L7_2 = L5_2

  L6_2 = L6_2(L7_2)

  if not L6_2 then

    return

  end

  L6_2 = getSpeakerTypeById

  L7_2 = A0_2

  L6_2 = L6_2(L7_2)

  if not L6_2 then

    return

  end

  L7_2 = L6_2.forcedFilters

  L7_2 = L7_2[A1_2]

  if not L7_2 then

    return

  end

  L8_2 = svConfig

  L8_2 = L8_2.filters

  L9_2 = L7_2.type

  L8_2 = L8_2[L9_2]

  if not L8_2 then

    return

  end

  L9_2 = pairs

  L10_2 = L8_2

  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)

  for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do

    L15_2 = A2_2[L13_2]

    if L15_2 then

      L15_2 = A2_2[L13_2]

      L7_2[L14_2] = L15_2

    end

  end

  if A3_2 then

    L7_2.minDist = A3_2

  end

  if A4_2 then

    L7_2.maxDist = A4_2

  end

  L9_2 = getAllFilters

  L9_2 = L9_2()

  L10_2 = TriggerClientEvent

  L11_2 = "rahe-speakers:client:speakerForcedFiltersMenu"

  L12_2 = L5_2

  L13_2 = A0_2

  L14_2 = L9_2

  L15_2 = L5_1

  L16_2 = L6_2.forcedFilters

  if not L16_2 then

    L16_2 = {}

  end

  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)

  L10_2 = notifyPlayer

  L11_2 = L5_2

  L12_2 = locale

  L13_2 = "Forced filter successfully updated."

  L12_2 = L12_2(L13_2)

  L13_2 = "success"

  L10_2(L11_2, L12_2, L13_2)

  L10_2 = MySQL

  L10_2 = L10_2.update

  L11_2 = L2_1

  L12_2 = {}

  L13_2 = json

  L13_2 = L13_2.encode

  L14_2 = L6_2.forcedFilters

  L13_2 = L13_2(L14_2)

  L14_2 = L6_2.id

  L12_2[1] = L13_2

  L12_2[2] = L14_2

  L10_2(L11_2, L12_2)

end

L6_1(L7_1, L8_1)

L6_1 = RegisterNetEvent

L7_1 = "rahe-speakers:server:removeForcedFilter"

function L8_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2

  L1_2 = source

  L2_2 = A0_2[1]

  L3_2 = A0_2[2]

  L4_2 = hasAdminPermissions

  L5_2 = L1_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    return

  end

  L4_2 = getSpeakerTypeById

  L5_2 = L2_2

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    return

  end

  L5_2 = pairs

  L6_2 = L4_2.forcedFilters

  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)

  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do

    if L9_2 == L3_2 then

      L11_2 = table

      L11_2 = L11_2.remove

      L12_2 = L4_2.forcedFilters

      L13_2 = L9_2

      L11_2(L12_2, L13_2)

    end

  end

  L5_2 = getAllFilters

  L5_2 = L5_2()

  L6_2 = TriggerClientEvent

  L7_2 = "rahe-speakers:client:speakerForcedFiltersMenu"

  L8_2 = L1_2

  L9_2 = L2_2

  L10_2 = L5_2

  L11_2 = L5_1

  L12_2 = L4_2.forcedFilters

  if not L12_2 then

    L12_2 = {}

  end

  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)

  L6_2 = notifyPlayer

  L7_2 = L1_2

  L8_2 = locale

  L9_2 = "Forced filter successfully removed."

  L8_2 = L8_2(L9_2)

  L9_2 = "success"

  L6_2(L7_2, L8_2, L9_2)

  L6_2 = L4_2.forcedFilters

  L6_2 = #L6_2

  if 0 == L6_2 then

  end

  L6_2 = json

  L6_2 = L6_2.encode

  L7_2 = L4_2.forcedFilters

  L6_2 = L6_2(L7_2)

  L7_2 = MySQL

  L7_2 = L7_2.update

  L8_2 = L2_1

  L9_2 = {}

  L10_2 = L6_2

  L11_2 = L4_2.id

  L9_2[1] = L10_2

  L9_2[2] = L11_2

  L7_2(L8_2, L9_2)

end

L6_1(L7_1, L8_1)

L6_1 = RegisterCommand

L7_1 = "killrahespeakers"

function L8_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  if 0 ~= A0_2 then

    return

  end

  speakersKilled = true

  L2_2 = TriggerClientEvent

  L3_2 = "rahe-speakers:client:stop"

  L4_2 = -1

  L2_2(L3_2, L4_2)

  L2_2 = print

  L3_2 = "[RAHE SPEAKERS] STOPPING EVERY SOUND AND DISABLING FURTHER SOUNDS!"

  L2_2(L3_2)

end

L6_1(L7_1, L8_1)


           

           

           

           

           

           

           


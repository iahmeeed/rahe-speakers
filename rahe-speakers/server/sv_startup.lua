           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1

function L0_1(A0_2)

  local L1_2, L2_2, L3_2

  L1_2 = json

  L1_2 = L1_2.decode

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  if L1_2 then

    L2_2 = type

    L3_2 = L1_2

    L2_2 = L2_2(L3_2)

    if "table" == L2_2 then

      goto lbl_13

    end

  end

  do return end

  ::lbl_13::

  L2_2 = next

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  if not L2_2 then

    return

  end

  return L1_2

end

L1_1 = CreateThread

function L2_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2

  L0_2 = createDatabaseTables

  L0_2()

  L0_2 = MySQL

  L0_2 = L0_2.query

  L0_2 = L0_2.await

  L1_2 = "SELECT * FROM ra_speaker_types"

  L0_2 = L0_2(L1_2)

  L1_2 = svConfig

  L1_2 = L1_2.speakerTypes

  if not L1_2 then

    L1_2 = svConfig

    L2_2 = {}

    L1_2.speakerTypes = L2_2

  end

  L1_2 = pairs

  L2_2 = L0_2

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = {}

    L8_2 = L6_2.id

    L7_2.id = L8_2

    L8_2 = L6_2.label

    L7_2.title = L8_2

    L8_2 = L6_2.description

    L7_2.description = L8_2

    L8_2 = L6_2.image

    L7_2.image = L8_2

    L8_2 = joaat

    L9_2 = L6_2.model

    L8_2 = L8_2(L9_2)

    L7_2.model = L8_2

    L8_2 = L6_2.model

    L7_2.textModel = L8_2

    L8_2 = L6_2.max_volume

    L8_2 = L8_2 + 0.0

    L7_2.maxVolume = L8_2

    L8_2 = L6_2.max_range

    L8_2 = L8_2 + 0.0

    L7_2.maxRange = L8_2

    L8_2 = json

    L8_2 = L8_2.decode

    L9_2 = L6_2.permissions

    L8_2 = L8_2(L9_2)

    L7_2.permissions = L8_2

    L8_2 = L0_1

    L9_2 = L6_2.allowed_filters

    L8_2 = L8_2(L9_2)

    L7_2.allowedFilters = L8_2

    L8_2 = L0_1

    L9_2 = L6_2.forced_filters

    L8_2 = L8_2(L9_2)

    L7_2.forcedFilters = L8_2

    L8_2 = L0_1

    L9_2 = L6_2.attach_data

    L8_2 = L8_2(L9_2)

    L7_2.attachData = L8_2

    L8_2 = L0_1

    L9_2 = L6_2.animation_data

    L8_2 = L8_2(L9_2)

    L7_2.animationData = L8_2

    L8_2 = L6_2.item_id

    L7_2.itemId = L8_2

    L8_2 = L6_2.in_shop

    L7_2.inShop = L8_2

    L8_2 = L6_2.price

    L7_2.price = L8_2

    L8_2 = table

    L8_2 = L8_2.insert

    L9_2 = svConfig

    L9_2 = L9_2.speakerTypes

    L10_2 = L7_2

    L8_2(L9_2, L10_2)

  end

  L1_2 = MySQL

  L1_2 = L1_2.query

  L1_2 = L1_2.await

  L2_2 = [[

        DELETE FROM ra_speaker_groups WHERE id NOT IN (

            SELECT group_id FROM ra_speakers WHERE group_id IS NOT NULL

        );

    ]]

  L1_2 = L1_2(L2_2)

  if L1_2 then

    L2_2 = L1_2.affectedRows

    if L2_2 > 0 then

      L2_2 = print

      L3_2 = "[^4INFO^7] Deleted ^4%s^7 empty speaker groups."

      L4_2 = L3_2

      L3_2 = L3_2.format

      L5_2 = L1_2.affectedRows

      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L3_2(L4_2, L5_2)

      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)

    end

  end

  L2_2 = MySQL

  L2_2 = L2_2.query

  L2_2 = L2_2.await

  L3_2 = "SELECT * FROM ra_speaker_groups"

  L2_2 = L2_2(L3_2)

  L3_2 = pairs

  L4_2 = L2_2

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    L9_2 = groups

    L10_2 = L8_2.id

    L11_2 = {}

    L12_2 = L8_2.id

    L11_2.id = L12_2

    L12_2 = L8_2.name

    L11_2.name = L12_2

    L12_2 = L8_2.access_code

    L11_2.accessCode = L12_2

    L12_2 = L8_2.connect_code

    L11_2.connectCode = L12_2

    L12_2 = L8_2.player_identifier

    L11_2.identifier = L12_2

    L12_2 = exports

    L12_2 = L12_2["rahe-audio"]

    L13_2 = L12_2

    L12_2 = L12_2.createSound

    L12_2 = L12_2(L13_2)

    L11_2.soundId = L12_2

    L12_2 = {}

    L11_2.speakerSources = L12_2

    L9_2[L10_2] = L11_2

  end

  L3_2 = MySQL

  L3_2 = L3_2.query

  L3_2 = L3_2.await

  L4_2 = "SELECT * FROM ra_speakers"

  L3_2 = L3_2(L4_2)

  L4_2 = pairs

  L5_2 = L3_2

  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)

  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do

    L10_2 = getSpeakerTypeById

    L11_2 = L9_2.type_id

    L10_2 = L10_2(L11_2)

    if not L10_2 then

      L11_2 = print

      L12_2 = "[^4INFO^7] Permanent speaker (id: ^4%s^7) creation failed because of speaker type (type id: ^4%s^7)."

      L13_2 = L12_2

      L12_2 = L12_2.format

      L14_2 = L9_2.id

      L15_2 = L9_2.type_id

      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L12_2(L13_2, L14_2, L15_2)

      L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)

    else

      L11_2 = L9_2.uuid

      L12_2 = exports

      L12_2 = L12_2["rahe-audio"]

      L13_2 = L12_2

      L12_2 = L12_2.createSound

      L12_2 = L12_2(L13_2)

      L13_2 = vector3

      L14_2 = L9_2.x

      L14_2 = L14_2 + 0.0

      L15_2 = L9_2.y

      L15_2 = L15_2 + 0.0

      L16_2 = L9_2.z

      L16_2 = L16_2 + 0.0

      L13_2 = L13_2(L14_2, L15_2, L16_2)

      L14_2 = vector3

      L15_2 = L9_2.rot_x

      L15_2 = L15_2 + 0.0

      L16_2 = L9_2.rot_y

      L16_2 = L16_2 + 0.0

      L17_2 = L9_2.rot_z

      L17_2 = L17_2 + 0.0

      L14_2 = L14_2(L15_2, L16_2, L17_2)

      L15_2 = L9_2.volume

      L15_2 = L15_2 + 0.0

      L16_2 = L9_2.range

      L16_2 = L16_2 + 0.0

      L17_2 = lib

      L17_2 = L17_2.table

      L17_2 = L17_2.clone

      L18_2 = L10_2.forcedFilters

      if not L18_2 then

        L18_2 = {}

      end

      L17_2 = L17_2(L18_2)

      L18_2 = json

      L18_2 = L18_2.decode

      L19_2 = L9_2.filters

      if not L19_2 then

        L19_2 = {}

      end

      L18_2 = L18_2(L19_2)

      L19_2 = pairs

      L20_2 = L18_2

      L19_2, L20_2, L21_2, L22_2 = L19_2(L20_2)

      for L23_2, L24_2 in L19_2, L20_2, L21_2, L22_2 do

        L25_2 = table

        L25_2 = L25_2.insert

        L26_2 = L17_2

        L27_2 = L24_2

        L25_2(L26_2, L27_2)

      end

      L19_2 = speakers

      L20_2 = {}

      L20_2.id = L11_2

      L21_2 = L10_2.id

      L20_2.typeId = L21_2

      L21_2 = L10_2.model

      L20_2.model = L21_2

      L21_2 = L10_2.permissions

      L20_2.permissions = L21_2

      L21_2 = L10_2.allowedFilters

      L20_2.allowedFilters = L21_2

      L21_2 = L10_2.maxVolume

      L20_2.maxVolume = L21_2

      L21_2 = L10_2.maxRange

      L20_2.maxRange = L21_2

      L21_2 = math

      L21_2 = L21_2.min

      L22_2 = L15_2

      L23_2 = L10_2.maxVolume

      L21_2 = L21_2(L22_2, L23_2)

      L20_2.volume = L21_2

      L21_2 = math

      L21_2 = L21_2.min

      L22_2 = L16_2

      L23_2 = L10_2.maxRange

      L21_2 = L21_2(L22_2, L23_2)

      L20_2.range = L21_2

      L21_2 = L9_2.name

      L20_2.name = L21_2

      L20_2.filters = L17_2

      L20_2.playedFor = 0

      L20_2.coords = L13_2

      L20_2.rotation = L14_2

      L20_2.soundId = L12_2

      L20_2.permanent = true

      L21_2 = L9_2.player_identifier

      L20_2.identifier = L21_2

      L21_2 = L9_2.group_id

      L20_2.groupId = L21_2

      L21_2 = L9_2.bucket_id

      L20_2.bucketId = L21_2

      L21_2 = L9_2.public

      L21_2 = 1 == L21_2

      L20_2.public = L21_2

      L19_2[L11_2] = L20_2

      L19_2 = exports

      L19_2 = L19_2["rahe-audio"]

      L20_2 = L19_2

      L19_2 = L19_2.addSoundSource

      L21_2 = L12_2

      L22_2 = speakers

      L22_2 = L22_2[L11_2]

      L22_2 = L22_2.volume

      L23_2 = speakers

      L23_2 = L23_2[L11_2]

      L23_2 = L23_2.range

      L24_2 = getSourceDataForSpeaker

      L25_2 = speakers

      L25_2 = L25_2[L11_2]

      L24_2, L25_2, L26_2, L27_2 = L24_2(L25_2)

      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)

      L20_2 = speakers

      L20_2 = L20_2[L11_2]

      L20_2.sourceId = L19_2

      L20_2 = points

      L21_2 = {}

      L21_2.coords = L13_2

      L22_2 = L10_2.model

      L21_2.model = L22_2

      L21_2.rotation = L14_2

      L21_2.soundId = L12_2

      L21_2.sourceId = L19_2

      L22_2 = L9_2.group_id

      L21_2.groupId = L22_2

      L22_2 = L9_2.bucket_id

      L21_2.bucketId = L22_2

      L20_2[L11_2] = L21_2

      L20_2 = groups

      L21_2 = speakers

      L21_2 = L21_2[L11_2]

      L21_2 = L21_2.groupId

      L20_2 = L20_2[L21_2]

      if L20_2 then

        L21_2 = exports

        L21_2 = L21_2["rahe-audio"]

        L22_2 = L21_2

        L21_2 = L21_2.addSoundSource

        L23_2 = L20_2.soundId

        L24_2 = speakers

        L24_2 = L24_2[L11_2]

        L24_2 = L24_2.volume

        L25_2 = speakers

        L25_2 = L25_2[L11_2]

        L25_2 = L25_2.range

        L26_2 = getSourceDataForSpeaker

        L27_2 = speakers

        L27_2 = L27_2[L11_2]

        L26_2, L27_2 = L26_2(L27_2)

        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)

        L22_2 = L20_2.speakerSources

        L22_2[L11_2] = L21_2

      end

    end

  end

  L4_2 = TriggerEvent

  L5_2 = "rahe-speakers:server:startupDone"

  L4_2(L5_2)

end

L1_1(L2_1)

L1_1 = RegisterNetEvent

L2_1 = "rahe-speakers:server:requestStartup"

function L3_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L0_2 = source

  L1_2 = {}

  L2_2 = svConfig

  L2_2 = L2_2.shopEnabled

  if L2_2 then

    L2_2 = svConfig

    L2_2 = L2_2.creationMethod

    if "command" == L2_2 then

      L2_2 = svConfig

      L2_2.shopEnabled = false

      L2_2 = print

      L3_2 = "[^1ERROR^7] Conflicting settings: shopEnabled is 'true' and creationMethod is 'command'. Players can't use purchased speakers. Check editable_server/config.lua. Setting shopEnabled to 'false'."

      L2_2(L3_2)

    end

  end

  L2_2 = svConfig

  L2_2 = L2_2.shopEnabled

  if L2_2 then

    L2_2 = svConfig

    L2_2 = L2_2.shopLocation

    L1_2.location = L2_2

    L2_2 = svConfig

    L2_2 = L2_2.shopPedModel

    L1_2.model = L2_2

  end

  L2_2 = L1_2.location

  if L2_2 then

    L2_2 = svConfig

    L2_2 = L2_2.shopBlip

    if L2_2 then

      L2_2 = L2_2.enabled

    end

    if L2_2 then

      L2_2 = {}

      L3_2 = svConfig

      L3_2 = L3_2.shopBlip

      L3_2 = L3_2.sprite

      L2_2.sprite = L3_2

      L3_2 = svConfig

      L3_2 = L3_2.shopBlip

      L3_2 = L3_2.scale

      L2_2.scale = L3_2

      L3_2 = svConfig

      L3_2 = L3_2.shopBlip

      L3_2 = L3_2.color

      L2_2.color = L3_2

      L3_2 = svConfig

      L3_2 = L3_2.shopBlip

      L3_2 = L3_2.text

      L2_2.text = L3_2

      L1_2.blip = L2_2

    end

  end

  L2_2 = TriggerClientEvent

  L3_2 = "rahe-speakers:client:receiveStartup"

  L4_2 = L0_2

  L5_2 = points

  L6_2 = svConfig

  L6_2 = L6_2.filters

  L7_2 = svConfig

  L7_2 = L7_2.filterLimits

  L8_2 = L1_2

  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)

end

L1_1(L2_1, L3_1)


           

           

           

           

           

           

           


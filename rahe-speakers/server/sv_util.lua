           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1

L0_1 = nil

L1_1 = nil

function L2_1()

  local L0_2, L1_2

  L0_2 = L0_1

  if L0_2 then

    L0_2 = L1_1

    if L0_2 then

      goto lbl_23

    end

  end

  L0_2 = MySQL

  L0_2 = L0_2.single

  L0_2 = L0_2.await

  L1_2 = "SELECT MAX(max_range) as maxRange, MAX(max_volume) as maxVolume FROM ra_speaker_types"

  L0_2 = L0_2(L1_2)

  if L0_2 then

    L1_2 = L0_2.maxRange

    L0_1 = L1_2

    L1_2 = L0_2.maxVolume

    L1_1 = L1_2

  else

    L1_2 = 0.0

    L0_1 = L1_2

    L1_2 = 0.0

    L1_1 = L1_2

  end

  ::lbl_23::

  L0_2 = L0_1

  L1_2 = L1_1

  return L0_2, L1_2

end

getMaxRangeVolume = L2_1

L2_1 = AddEventHandler

L3_1 = "rahe-speakers:server:speakerTypeUpdated"

function L4_1(A0_2)

  local L1_2

  L1_2 = nil

  L0_1 = L1_2

  L1_2 = nil

  L1_1 = L1_2

end

L2_1(L3_1, L4_1)

L2_1 = AddEventHandler

L3_1 = "rahe-speakers:server:speakerTypeCreated"

function L4_1(A0_2)

  local L1_2

  L1_2 = nil

  L0_1 = L1_2

  L1_2 = nil

  L1_1 = L1_2

end

L2_1(L3_1, L4_1)

function L2_1(A0_2)

  local L1_2, L2_2, L3_2

  L1_2 = 10

  while true do

    L2_2 = DoesEntityExist

    L3_2 = A0_2

    L2_2 = L2_2(L3_2)

    if not (not L2_2 and L1_2 > 0) then

      break

    end

    L1_2 = L1_2 - 1

    L2_2 = Wait

    L3_2 = 100

    L2_2(L3_2)

  end

  L2_2 = DoesEntityExist

  L3_2 = A0_2

  return L2_2(L3_2)

end

waitForEntity = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = svConfig

  L2_2 = L2_2.speakerTypes

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.model

    if L7_2 == A0_2 then

      L7_2 = true

      return L7_2

    end

  end

end

validateModel = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = svConfig

  L2_2 = L2_2.speakerTypes

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.id

    if L7_2 == A0_2 then

      return L6_2

    end

  end

end

getSpeakerTypeById = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = speakers

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.netId

    if L7_2 == A0_2 then

      return L6_2

    end

  end

end

getSpeakerByNetworkId = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = pairs

  L2_2 = speakers

  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)

  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do

    L7_2 = L6_2.carriedBy

    if L7_2 == A0_2 then

      return L6_2

    end

  end

end

getSpeakerByCarriedBy = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L1_2 = {}

  L2_2 = {}

  L1_2.filters = L2_2

  L2_2 = pairs

  L3_2 = A0_2.filters

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = table

    L8_2 = L8_2.insert

    L9_2 = L1_2.filters

    L10_2 = L7_2

    L8_2(L9_2, L10_2)

  end

  L2_2 = A0_2.groupId

  if L2_2 then

    L2_2 = A0_2.soundId

    L1_2.ogSoundId = L2_2

    L2_2 = A0_2.sourceId

    L1_2.ogSourceId = L2_2

  end

  L2_2 = A0_2.netId

  L1_2.netId = L2_2

  return L1_2

end

getSourceDataForSpeaker = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = A0_2.groupId

  if L1_2 then

    L1_2 = groups

    L2_2 = A0_2.groupId

    L1_2 = L1_2[L2_2]

    if not L1_2 then

      return

    end

    L2_2 = L1_2.soundId

    L3_2 = L1_2.speakerSources

    L4_2 = A0_2.id

    L3_2 = L3_2[L4_2]

    L4_2 = true

    return L2_2, L3_2, L4_2

  end

  L1_2 = A0_2.soundId

  L2_2 = A0_2.sourceId

  return L1_2, L2_2

end

getSoundIds = L2_1

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  L2_2 = A1_2 / 100

  L2_2 = A0_2 * L2_2

  L3_2 = math

  L3_2 = L3_2.floor

  L4_2 = L2_2 * 100

  L4_2 = L4_2 + 0.5

  L3_2 = L3_2(L4_2)

  L3_2 = L3_2 / 100

  return L3_2

end

percent = L2_1

function L2_1()

  local L0_2, L1_2, L2_2, L3_2

  L0_2 = string

  L0_2 = L0_2.gsub

  L1_2 = "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx"

  L2_2 = "[xy]"

  function L3_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3, L5_3

    if "x" == A0_3 then

      L1_3 = "%x"

      L2_3 = L1_3

      L1_3 = L1_3.format

      L3_3 = math

      L3_3 = L3_3.random

      L4_3 = 0

      L5_3 = 15

      L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)

      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)

      if L1_3 then

        goto lbl_23

      end

    end

    L1_3 = "%x"

    L2_3 = L1_3

    L1_3 = L1_3.format

    L3_3 = math

    L3_3 = L3_3.random

    L4_3 = 0

    L5_3 = 3

    L3_3 = L3_3(L4_3, L5_3)

    L3_3 = 8 + L3_3

    L1_3 = L1_3(L2_3, L3_3)

    ::lbl_23::

    return L1_3

  end

  return L0_2(L1_2, L2_2, L3_2)

end

uniqueId = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2

  L2_2 = A0_2

  L1_2 = A0_2.match

  L3_2 = "youtu%.be/([%w-_]+)"

  L1_2 = L1_2(L2_2, L3_2)

  L3_2 = A0_2

  L2_2 = A0_2.match

  L4_2 = "list=([%w-_]+)"

  L2_2 = L2_2(L3_2, L4_2)

  L4_2 = A0_2

  L3_2 = A0_2.match

  L5_2 = "t=([%d]+)"

  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)

  return L1_2, L2_2, L3_2, L4_2, L5_2

end

getYouTubeIdsFromShortUrl = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L2_2 = A0_2

  L1_2 = A0_2.match

  L3_2 = "https://youtu.be/..........."

  L1_2 = L1_2(L2_2, L3_2)

  L1_2 = nil ~= L1_2

  if not L1_2 then

    return A0_2

  end

  L2_2 = getYouTubeIdsFromShortUrl

  L3_2 = A0_2

  L2_2, L3_2, L4_2 = L2_2(L3_2)

  L5_2 = "https://www.youtube.com/watch?v=%s"

  L6_2 = L5_2

  L5_2 = L5_2.format

  L7_2 = L2_2

  L5_2 = L5_2(L6_2, L7_2)

  if L3_2 then

    L6_2 = L5_2

    L7_2 = "&list=%s"

    L8_2 = L7_2

    L7_2 = L7_2.format

    L9_2 = L3_2

    L7_2 = L7_2(L8_2, L9_2)

    L6_2 = L6_2 .. L7_2

    L5_2 = L6_2

  end

  if L4_2 then

    L6_2 = L5_2

    L7_2 = "&t=%ss"

    L8_2 = L7_2

    L7_2 = L7_2.format

    L9_2 = L4_2

    L7_2 = L7_2(L8_2, L9_2)

    L6_2 = L6_2 .. L7_2

    L5_2 = L6_2

  end

  return L5_2

end

formatShortURL = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = formatShortURL

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  A0_2 = L1_2

  L2_2 = A0_2

  L1_2 = A0_2.match

  L3_2 = "https://www.youtube.com/watch%?v=..........."

  L1_2 = L1_2(L2_2, L3_2)

  L1_2 = nil ~= L1_2

  L3_2 = A0_2

  L2_2 = A0_2.match

  L4_2 = "https://music.youtube.com/watch%?v=..........."

  L2_2 = L2_2(L3_2, L4_2)

  L2_2 = nil ~= L2_2

  L3_2 = L1_2 or L3_2

  if not L1_2 then

    L3_2 = L2_2

  end

  return L3_2

end

isValidYouTubeUrl = L2_1

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2

  L1_2 = formatShortURL

  L2_2 = A0_2

  L1_2 = L1_2(L2_2)

  A0_2 = L1_2

  L2_2 = A0_2

  L1_2 = A0_2.match

  L3_2 = "v=([%w-_]+)"

  L1_2 = L1_2(L2_2, L3_2)

  L3_2 = A0_2

  L2_2 = A0_2.match

  L4_2 = "list=([%w-_]+)"

  L2_2 = L2_2(L3_2, L4_2)

  L4_2 = A0_2

  L3_2 = A0_2.match

  L5_2 = "t=([%d]+)"

  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)

  return L1_2, L2_2, L3_2, L4_2, L5_2

end

getYouTubeIds = L2_1

L2_1 = {}

L3_1 = "Lion"

L4_1 = "Tiger"

L5_1 = "Elephant"

L6_1 = "Giraffe"

L7_1 = "Zebra"

L8_1 = "Hippo"

L9_1 = "Rhino"

L10_1 = "Kangaroo"

L11_1 = "Koala"

L12_1 = "Panda"

L13_1 = "Leopard"

L14_1 = "Cheetah"

L15_1 = "Bear"

L16_1 = "Wolf"

L17_1 = "Fox"

L18_1 = "Deer"

L19_1 = "Moose"

L20_1 = "Rabbit"

L21_1 = "Squirrel"

L22_1 = "Raccoon"

L23_1 = "Otter"

L24_1 = "Skunk"

L25_1 = "Horse"

L26_1 = "Camel"

L27_1 = "Gazelle"

L28_1 = "Buffalo"

L29_1 = "Sheep"

L30_1 = "Goat"

L31_1 = "Cow"

L32_1 = "Chicken"

L33_1 = "Duck"

L34_1 = "Goose"

L35_1 = "Turkey"

L36_1 = "Peacock"

L37_1 = "Ostrich"

L38_1 = "Penguin"

L39_1 = "Flamingo"

L40_1 = "Eagle"

L41_1 = "Hawk"

L42_1 = "Owl"

L43_1 = "Parrot"

L44_1 = "Sparrow"

L45_1 = "Swan"

L46_1 = "Seagull"

L47_1 = "Pelican"

L2_1[1] = L3_1

L2_1[2] = L4_1

L2_1[3] = L5_1

L2_1[4] = L6_1

L2_1[5] = L7_1

L2_1[6] = L8_1

L2_1[7] = L9_1

L2_1[8] = L10_1

L2_1[9] = L11_1

L2_1[10] = L12_1

L2_1[11] = L13_1

L2_1[12] = L14_1

L2_1[13] = L15_1

L2_1[14] = L16_1

L2_1[15] = L17_1

L2_1[16] = L18_1

L2_1[17] = L19_1

L2_1[18] = L20_1

L2_1[19] = L21_1

L2_1[20] = L22_1

L2_1[21] = L23_1

L2_1[22] = L24_1

L2_1[23] = L25_1

L2_1[24] = L26_1

L2_1[25] = L27_1

L2_1[26] = L28_1

L2_1[27] = L29_1

L2_1[28] = L30_1

L2_1[29] = L31_1

L2_1[30] = L32_1

L2_1[31] = L33_1

L2_1[32] = L34_1

L2_1[33] = L35_1

L2_1[34] = L36_1

L2_1[35] = L37_1

L2_1[36] = L38_1

L2_1[37] = L39_1

L2_1[38] = L40_1

L2_1[39] = L41_1

L2_1[40] = L42_1

L2_1[41] = L43_1

L2_1[42] = L44_1

L2_1[43] = L45_1

L2_1[44] = L46_1

L2_1[45] = L47_1

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L2_2 = A0_2

  L1_2 = A0_2.gsub

  L3_2 = "^%l"

  L4_2 = string

  L4_2 = L4_2.upper

  L1_2 = L1_2(L2_2, L3_2, L4_2)

  return L1_2

end

ucfirst = L3_1

function L3_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

  L0_2 = {}

  L1_2 = 1

  L2_2 = 3

  L3_2 = 1

  for L4_2 = L1_2, L2_2, L3_2 do

    L5_2 = table

    L5_2 = L5_2.insert

    L6_2 = L0_2

    L7_2 = math

    L7_2 = L7_2.random

    L8_2 = L2_1

    L8_2 = #L8_2

    L7_2 = L7_2(L8_2)

    L8_2 = L2_1

    L7_2 = L8_2[L7_2]

    L5_2(L6_2, L7_2)

  end

  L1_2 = ""

  L2_2 = ipairs

  L3_2 = L0_2

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = L1_2

    L9_2 = ucfirst

    L10_2 = L7_2

    L9_2 = L9_2(L10_2)

    L8_2 = L8_2 .. L9_2

    L1_2 = L8_2

  end

  return L1_2

end

generateSpeakerName = L3_1

L3_1 = {}

L3_1.S = 1

L3_1.M = 60

L3_1.H = 3600

L3_1.D = 86400

L3_1.W = 604800

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = {}

  L1_2.Y = 0

  L1_2.M = 0

  L1_2.W = 0

  L1_2.D = 0

  L1_2.H = 0

  L1_2.M = 0

  L1_2.S = 0

  L3_2 = A0_2

  L2_2 = A0_2.gmatch

  L4_2 = "([%d.,]+)(%u)"

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = tonumber

    L9_2 = L6_2

    L8_2 = L8_2(L9_2)

    L1_2[L7_2] = L8_2

  end

  L2_2 = 0

  L3_2 = pairs

  L4_2 = L1_2

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    if L8_2 > 0 then

      L9_2 = L3_1

      L9_2 = L9_2[L7_2]

      L9_2 = L8_2 * L9_2

      L2_2 = L2_2 + L9_2

    end

  end

  return L2_2

end

isoToSeconds = L4_1

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = tonumber

  L2_2 = "%.2f"

  L3_2 = L2_2

  L2_2 = L2_2.format

  L4_2 = A0_2

  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)

  return L1_2(L2_2, L3_2, L4_2)

end

formatFloat = L4_1

function L4_1(A0_2)

  local L1_2, L2_2

  L1_2 = framework

  L1_2 = L1_2.getIdentifier

  L2_2 = A0_2

  return L1_2(L2_2)

end

getPlayerIdentifier = L4_1

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2

  L1_2 = svConfig

  L1_2 = L1_2.youtubeApiKey

  if L1_2 then

    L1_2 = svConfig

    L1_2 = L1_2.youtubeApiKey

    if "" ~= L1_2 then

      goto lbl_18

    end

  end

  L1_2 = notifyPlayer

  L2_2 = A0_2

  L3_2 = locale

  L4_2 = "Youtube API key is not set in the config. Contact your developer."

  L3_2 = L3_2(L4_2)

  L4_2 = "error"

  L1_2(L2_2, L3_2, L4_2)

  L1_2 = true

  do return L1_2 end

  ::lbl_18::

  L1_2 = false

  return L1_2

end

apiKeyCheck = L4_1


           

           

           

           

           

           

           


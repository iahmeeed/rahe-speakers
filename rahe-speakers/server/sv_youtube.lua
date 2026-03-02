           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1

L0_1 = {}

youtubeCache = L0_1

L0_1 = nil

L1_1 = "https://www.googleapis.com/youtube/v3/videos?part=contentDetails,snippet&id=%s&key=%s&fields=items(id,contentDetails(duration,licensedContent),snippet(title))"

L2_1 = "https://www.googleapis.com/youtube/v3/playlistItems?playlistId=%s&key=%s&part=contentDetails,snippet&maxResults=5&fields=items(id,contentDetails(videoId),snippet(title)),nextPageToken"

L3_1 = "https://www.googleapis.com/youtube/v3/playlistItems?playlistId=%s&key=%s&part=contentDetails,snippet&pageToken=%s&maxResults=5&fields=items(id,contentDetails(videoId),snippet(title)),nextPageToken"

L4_1 = CreateThread

function L5_1()

  local L0_2, L1_2

  L0_2 = svConfig

  L0_2 = L0_2.youtubeApiKey

  L0_1 = L0_2

  L0_2 = L0_1

  if L0_2 then

    L0_2 = L0_1

    if "" ~= L0_2 then

      goto lbl_15

    end

  end

  L0_2 = print

  L1_2 = "[^1ERROR^7] Youtube API key not detected. Please set up your ^4youtubeApiKey^7 in ^4editable_server/config.lua^7!"

  L0_2(L1_2)

  L0_2 = nil

  L0_1 = L0_2

  ::lbl_15::

end

L4_1(L5_1)

function L4_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2

  L2_2 = A0_2

  L1_2 = A0_2.gsub

  L3_2 = "[\194-\244][\128-\191]+"

  L4_2 = ""

  L1_2 = L1_2(L2_2, L3_2, L4_2)

  L3_2 = L1_2

  L2_2 = L1_2.gsub

  L4_2 = "%z"

  L5_2 = ""

  L2_2 = L2_2(L3_2, L4_2, L5_2)

  L1_2 = L2_2

  L3_2 = L1_2

  L2_2 = L1_2.match

  L4_2 = "^%s*(.-)%s*$"

  return L2_2(L3_2, L4_2)

end

function L5_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L3_2 = youtubeCache

  L3_2 = L3_2[A1_2]

  if L3_2 then

    L3_2 = youtubeCache

    L3_2 = L3_2[A1_2]

    L3_2 = L3_2.title

    A0_2.title = L3_2

    L3_2 = youtubeCache

    L3_2 = L3_2[A1_2]

    L3_2 = L3_2.duration

    A0_2.duration = L3_2

    L3_2 = youtubeCache

    L3_2 = L3_2[A1_2]

    L3_2 = L3_2.licensedContent

    A0_2.licensedContent = L3_2

    if A2_2 then

      L3_2 = TriggerEvent

      L4_2 = "rahe-speakers:server:setSoundIdLicensedStatus"

      L5_2 = A2_2

      L6_2 = A0_2.licensedContent

      L3_2(L4_2, L5_2, L6_2)

    end

    return

  end

  L3_2 = L0_1

  if not L3_2 then

    L3_2 = print

    L4_2 = "[^1ERROR^7] Tried to fetch video data from Youtube without API key. Please set up your ^4youtubeApiKey^7 in ^4editable_server/config.lua^7!"

    L3_2(L4_2)

    return

  end

  L3_2 = L1_1

  L4_2 = L3_2

  L3_2 = L3_2.format

  L5_2 = A1_2

  L6_2 = L0_1

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  L4_2 = PerformHttpRequest

  L5_2 = L3_2

  function L6_2(A0_3, A1_3, A2_3)

    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3

    if 200 ~= A0_3 then

      L3_3 = print

      L4_3 = "[^1ERROR^7] Youtube API request failed when fetching video title and duration with statusCode %s"

      L5_3 = L4_3

      L4_3 = L4_3.format

      L6_3 = A0_3

      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L4_3(L5_3, L6_3)

      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)

      return

    end

    L3_3 = json

    L3_3 = L3_3.decode

    L4_3 = A1_3

    L3_3 = L3_3(L4_3)

    if not L3_3 then

      L4_3 = print

      L5_3 = "[^1ERROR^7] Youtube API request failed when fetching video title and duration (no response)"

      L4_3(L5_3)

      return

    end

    L4_3 = L3_3.items

    if not L4_3 then

      L4_3 = print

      L5_3 = "[^1ERROR^7] Youtube API request failed when fetching video title and duration (response items not set)"

      L4_3(L5_3)

      return

    end

    L4_3 = L3_3.items

    L4_3 = L4_3[1]

    if not L4_3 then

      L4_3 = print

      L5_3 = "[^1ERROR^7] Youtube API request failed when fetching video title and duration (response items empty)"

      L4_3(L5_3)

      return

    end

    L4_3 = L3_3.items

    L4_3 = L4_3[1]

    L4_3 = L4_3.contentDetails

    L5_3 = L3_3.items

    L5_3 = L5_3[1]

    L5_3 = L5_3.snippet

    L6_3 = youtubeCache

    L7_3 = A1_2

    L8_3 = {}

    L9_3 = L4_1

    L10_3 = L5_3.title

    L9_3 = L9_3(L10_3)

    L8_3.title = L9_3

    L9_3 = isoToSeconds

    L10_3 = L4_3.duration

    L9_3 = L9_3(L10_3)

    L8_3.duration = L9_3

    L9_3 = L4_3.licensedContent

    L8_3.licensedContent = L9_3

    L6_3[L7_3] = L8_3

    L6_3 = youtubeCache

    L7_3 = A1_2

    L6_3 = L6_3[L7_3]

    L6_3 = L6_3.title

    A0_2.title = L6_3

    L6_3 = youtubeCache

    L7_3 = A1_2

    L6_3 = L6_3[L7_3]

    L6_3 = L6_3.duration

    A0_2.duration = L6_3

    L6_3 = youtubeCache

    L7_3 = A1_2

    L6_3 = L6_3[L7_3]

    L6_3 = L6_3.licensedContent

    A0_2.licensedContent = L6_3

    L6_3 = TriggerEvent

    L7_3 = "rahe-speakers:server:videoIdTitleFetched"

    L8_3 = A1_2

    L9_3 = youtubeCache

    L10_3 = A1_2

    L9_3 = L9_3[L10_3]

    L9_3 = L9_3.title

    L6_3(L7_3, L8_3, L9_3)

    L6_3 = A2_2

    if L6_3 then

      L6_3 = TriggerEvent

      L7_3 = "rahe-speakers:server:setSoundIdLicensedStatus"

      L8_3 = A2_2

      L9_3 = A0_2.licensedContent

      L6_3(L7_3, L8_3, L9_3)

    end

  end

  L7_2 = "GET"

  L8_2 = ""

  L9_2 = {}

  L9_2["Content-Type"] = "application/json"

  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)

end

attachVideoTitleAndDurationToObject = L5_1

function L5_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L3_2 = L0_1

  if not L3_2 then

    L3_2 = print

    L4_2 = "[^1ERROR^7] Tried to fetch playlist data from Youtube without API key. Please set up your ^4youtubeApiKey^7 in ^4editable_server/config.lua^7!"

    L3_2(L4_2)

    return

  end

  L3_2 = nil

  if A2_2 then

    L4_2 = L3_1

    L5_2 = L4_2

    L4_2 = L4_2.format

    L6_2 = A1_2

    L7_2 = L0_1

    L8_2 = A2_2

    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)

    L3_2 = L4_2

  else

    L4_2 = L2_1

    L5_2 = L4_2

    L4_2 = L4_2.format

    L6_2 = A1_2

    L7_2 = L0_1

    L4_2 = L4_2(L5_2, L6_2, L7_2)

    L3_2 = L4_2

  end

  L4_2 = PerformHttpRequest

  L5_2 = L3_2

  function L6_2(A0_3, A1_3, A2_3)

    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3

    if 200 ~= A0_3 then

      L3_3 = print

      L4_3 = "[^1ERROR^7] Youtube API request failed when fetching playlist info with statusCode %s"

      L5_3 = L4_3

      L4_3 = L4_3.format

      L6_3 = A0_3

      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L4_3(L5_3, L6_3)

      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)

      return

    end

    L3_3 = json

    L3_3 = L3_3.decode

    L4_3 = A1_3

    L3_3 = L3_3(L4_3)

    L4_3 = speakers

    L5_3 = A0_2

    L4_3 = L4_3[L5_3]

    L5_3 = L3_3.nextPageToken

    L4_3.nextPageToken = L5_3

    L4_3 = L3_3.items

    if not L4_3 then

      L4_3 = print

      L5_3 = "[^1ERROR^7] Youtube API request failed when fetching video title and duration (response items not set)"

      L4_3(L5_3)

      return

    end

    L4_3 = pairs

    L5_3 = L3_3.items

    if not L5_3 then

      L5_3 = {}

    end

    L4_3, L5_3, L6_3, L7_3 = L4_3(L5_3)

    for L8_3, L9_3 in L4_3, L5_3, L6_3, L7_3 do

      L10_3 = A2_2

      if L10_3 then

        L10_3 = addToQueueInternal

        L11_3 = A0_2

        L12_3 = L9_3.contentDetails

        L12_3 = L12_3.videoId

        L13_3 = L9_3.snippet

        L13_3 = L13_3.title

        L10_3(L11_3, L12_3, L13_3)

      elseif 1 ~= L8_3 then

        L10_3 = addToQueueInternal

        L11_3 = A0_2

        L12_3 = L9_3.contentDetails

        L12_3 = L12_3.videoId

        L13_3 = L9_3.snippet

        L13_3 = L13_3.title

        L10_3(L11_3, L12_3, L13_3)

      end

    end

  end

  L7_2 = "GET"

  L8_2 = ""

  L9_2 = {}

  L9_2["Content-Type"] = "application/json"

  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)

end

queueVideosToSpeaker = L5_1

function L5_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L3_2 = L0_1

  if not L3_2 then

    L3_2 = print

    L4_2 = "[^1ERROR^7] Tried to fetch playlist data from Youtube without API key. Please set up your ^4youtubeApiKey^7 in ^4editable_server/config.lua^7!"

    L3_2(L4_2)

    return

  end

  L3_2 = nil

  if A2_2 then

    L4_2 = L3_1

    L5_2 = L4_2

    L4_2 = L4_2.format

    L6_2 = A1_2

    L7_2 = L0_1

    L8_2 = A2_2

    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)

    L3_2 = L4_2

  else

    L4_2 = L2_1

    L5_2 = L4_2

    L4_2 = L4_2.format

    L6_2 = A1_2

    L7_2 = L0_1

    L4_2 = L4_2(L5_2, L6_2, L7_2)

    L3_2 = L4_2

  end

  L4_2 = PerformHttpRequest

  L5_2 = L3_2

  function L6_2(A0_3, A1_3, A2_3)

    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3

    if 200 ~= A0_3 then

      L3_3 = print

      L4_3 = "[^1ERROR^7] Youtube API request failed when fetching playlist info with statusCode %s"

      L5_3 = L4_3

      L4_3 = L4_3.format

      L6_3 = A0_3

      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L4_3(L5_3, L6_3)

      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)

      return

    end

    L3_3 = json

    L3_3 = L3_3.decode

    L4_3 = A1_3

    L3_3 = L3_3(L4_3)

    L4_3 = groups

    L5_3 = A0_2

    L4_3 = L4_3[L5_3]

    L5_3 = L3_3.nextPageToken

    L4_3.nextPageToken = L5_3

    L4_3 = L3_3.items

    if not L4_3 then

      L4_3 = print

      L5_3 = "[^1ERROR^7] Youtube API request failed when fetching video title and duration (response items not set)"

      L4_3(L5_3)

      return

    end

    L4_3 = pairs

    L5_3 = L3_3.items

    if not L5_3 then

      L5_3 = {}

    end

    L4_3, L5_3, L6_3, L7_3 = L4_3(L5_3)

    for L8_3, L9_3 in L4_3, L5_3, L6_3, L7_3 do

      L10_3 = A2_2

      if L10_3 then

        L10_3 = addToGroupQueueInternal

        L11_3 = A0_2

        L12_3 = L9_3.contentDetails

        L12_3 = L12_3.videoId

        L13_3 = L9_3.snippet

        L13_3 = L13_3.title

        L10_3(L11_3, L12_3, L13_3)

      elseif 1 ~= L8_3 then

        L10_3 = addToGroupQueueInternal

        L11_3 = A0_2

        L12_3 = L9_3.contentDetails

        L12_3 = L12_3.videoId

        L13_3 = L9_3.snippet

        L13_3 = L13_3.title

        L10_3(L11_3, L12_3, L13_3)

      end

    end

  end

  L7_2 = "GET"

  L8_2 = ""

  L9_2 = {}

  L9_2["Content-Type"] = "application/json"

  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)

end

queueVideosToGroup = L5_1


           

           

           

           

           

           

           


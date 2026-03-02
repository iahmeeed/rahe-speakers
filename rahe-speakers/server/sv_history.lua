           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

L0_1 = "SELECT id, url, title, is_favorite FROM ra_speaker_history WHERE player_identifier = ? ORDER BY is_favorite DESC, created_at DESC LIMIT 20"

L1_1 = "SELECT video_id, playlist_id from ra_speaker_history WHERE id = ? AND player_identifier = ?"

L2_1 = "UPDATE ra_speaker_history SET is_favorite = ? WHERE id = ? AND player_identifier = ?"

L3_1 = "INSERT INTO ra_speaker_history (player_identifier, video_id, playlist_id, url, title) VALUES (?, ?, ?, ?, ?)"

L4_1 = "INSERT INTO ra_speaker_history (player_identifier, video_id, url, title) VALUES (?, ?, ?, ?)"

L5_1 = "UPDATE ra_speaker_history SET title = ? WHERE id = ?"

L6_1 = "DELETE FROM ra_speaker_history WHERE id = ? AND player_identifier = ?"

L7_1 = {}

L8_1 = RegisterNetEvent

L9_1 = "rahe-speakers:server:requestHistory"

function L10_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L1_2 = source

  L2_2 = getPlayerIdentifier

  L3_2 = L1_2

  L2_2 = L2_2(L3_2)

  L3_2 = MySQL

  L3_2 = L3_2.query

  L3_2 = L3_2.await

  L4_2 = L0_1

  L5_2 = {}

  L6_2 = L2_2

  L5_2[1] = L6_2

  L3_2 = L3_2(L4_2, L5_2)

  L4_2 = TriggerClientEvent

  L5_2 = "rahe-speakers:client:receiveHistory"

  L6_2 = L1_2

  L7_2 = A0_2

  L8_2 = L3_2

  L4_2(L5_2, L6_2, L7_2, L8_2)

end

L8_1(L9_1, L10_1)

L8_1 = RegisterNetEvent

L9_1 = "rahe-speakers:server:playHistorySong"

function L10_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L1_2 = source

  L2_2 = A0_2[1]

  L3_2 = A0_2[2]

  L4_2 = speakers

  L4_2 = L4_2[L2_2]

  if not L4_2 then

    return

  end

  L5_2 = isActionPermitted

  L6_2 = L1_2

  L7_2 = PERMISSION_PLAY_MUSIC

  L8_2 = L4_2

  L5_2 = L5_2(L6_2, L7_2, L8_2)

  if not L5_2 then

    return

  end

  L5_2 = L4_2.groupId

  if L5_2 then

    L5_2 = notifyPlayer

    L6_2 = L1_2

    L7_2 = locale

    L8_2 = "This action isn't possible on a speaker linked to a group."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = getPlayerIdentifier

  L6_2 = L1_2

  L5_2 = L5_2(L6_2)

  L6_2 = getHistorySong

  L7_2 = L3_2

  L8_2 = L5_2

  L6_2 = L6_2(L7_2, L8_2)

  if not L6_2 then

    return

  end

  L7_2 = notifyPlayer

  L8_2 = L1_2

  L9_2 = locale

  L10_2 = "Song successfully played."

  L9_2 = L9_2(L10_2)

  L10_2 = "success"

  L7_2(L8_2, L9_2, L10_2)

  L7_2 = playSong

  L8_2 = L4_2.id

  L9_2 = L6_2.video_id

  L10_2 = L4_2.volume

  L11_2 = L4_2.range

  L7_2(L8_2, L9_2, L10_2, L11_2)

end

L8_1(L9_1, L10_1)

L8_1 = RegisterNetEvent

L9_1 = "rahe-speakers:server:queueHistorySong"

function L10_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2

  L1_2 = source

  L2_2 = A0_2[1]

  L3_2 = A0_2[2]

  L4_2 = speakers

  L4_2 = L4_2[L2_2]

  if not L4_2 then

    return

  end

  L5_2 = L4_2.groupId

  if L5_2 then

    L5_2 = notifyPlayer

    L6_2 = L1_2

    L7_2 = locale

    L8_2 = "This action isn't possible on a speaker linked to a group."

    L7_2 = L7_2(L8_2)

    L8_2 = "error"

    L5_2(L6_2, L7_2, L8_2)

    return

  end

  L5_2 = isActionPermitted

  L6_2 = L1_2

  L7_2 = PERMISSION_QUEUE

  L8_2 = L4_2

  L5_2 = L5_2(L6_2, L7_2, L8_2)

  if not L5_2 then

    return

  end

  L5_2 = getPlayerIdentifier

  L6_2 = L1_2

  L5_2 = L5_2(L6_2)

  L6_2 = getHistorySong

  L7_2 = L3_2

  L8_2 = L5_2

  L6_2 = L6_2(L7_2, L8_2)

  if not L6_2 then

    return

  end

  L7_2 = apiKeyCheck

  L8_2 = L1_2

  L7_2 = L7_2(L8_2)

  if L7_2 then

    return

  end

  L7_2 = L6_2.video_id

  L8_2 = addToQueue

  L9_2 = L2_2

  L10_2 = L7_2

  L8_2(L9_2, L10_2)

  L8_2 = notifyPlayer

  L9_2 = L1_2

  L10_2 = locale

  L11_2 = "Song queued. Queue position: %s."

  L12_2 = queue

  L12_2 = L12_2[L2_2]

  L12_2 = #L12_2

  L10_2 = L10_2(L11_2, L12_2)

  L11_2 = "success"

  L8_2(L9_2, L10_2, L11_2)

  L8_2 = attachVideoTitleAndDurationToObject

  L9_2 = queue

  L9_2 = L9_2[L2_2]

  L10_2 = queue

  L10_2 = L10_2[L2_2]

  L10_2 = #L10_2

  L9_2 = L9_2[L10_2]

  L10_2 = L7_2

  L8_2(L9_2, L10_2)

end

L8_1(L9_1, L10_1)

L8_1 = RegisterNetEvent

L9_1 = "rahe-speakers:server:favoriteSong"

function L10_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = source

  L2_2 = A0_2[1]

  L3_2 = getPlayerIdentifier

  L4_2 = L1_2

  L3_2 = L3_2(L4_2)

  L4_2 = notifyPlayer

  L5_2 = L1_2

  L6_2 = locale

  L7_2 = "Song successfully favorited."

  L6_2 = L6_2(L7_2)

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

  L4_2 = MySQL

  L4_2 = L4_2.update

  L5_2 = L2_1

  L6_2 = {}

  L7_2 = 1

  L8_2 = L2_2

  L9_2 = L3_2

  L6_2[1] = L7_2

  L6_2[2] = L8_2

  L6_2[3] = L9_2

  L4_2(L5_2, L6_2)

end

L8_1(L9_1, L10_1)

L8_1 = RegisterNetEvent

L9_1 = "rahe-speakers:server:unfavoriteSong"

function L10_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L1_2 = source

  L2_2 = A0_2[1]

  L3_2 = getPlayerIdentifier

  L4_2 = L1_2

  L3_2 = L3_2(L4_2)

  L4_2 = notifyPlayer

  L5_2 = L1_2

  L6_2 = locale

  L7_2 = "Song successfully unfavorited."

  L6_2 = L6_2(L7_2)

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

  L4_2 = MySQL

  L4_2 = L4_2.update

  L5_2 = L2_1

  L6_2 = {}

  L7_2 = 0

  L8_2 = L2_2

  L9_2 = L3_2

  L6_2[1] = L7_2

  L6_2[2] = L8_2

  L6_2[3] = L9_2

  L4_2(L5_2, L6_2)

end

L8_1(L9_1, L10_1)

L8_1 = RegisterNetEvent

L9_1 = "rahe-speakers:server:deleteHistorySong"

function L10_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L1_2 = source

  L2_2 = A0_2[1]

  L3_2 = getPlayerIdentifier

  L4_2 = L1_2

  L3_2 = L3_2(L4_2)

  L4_2 = notifyPlayer

  L5_2 = L1_2

  L6_2 = locale

  L7_2 = "Song successfully deleted."

  L6_2 = L6_2(L7_2)

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

  L4_2 = MySQL

  L4_2 = L4_2.query

  L5_2 = L6_1

  L6_2 = {}

  L7_2 = L2_2

  L8_2 = L3_2

  L6_2[1] = L7_2

  L6_2[2] = L8_2

  L4_2(L5_2, L6_2)

end

L8_1(L9_1, L10_1)

L8_1 = AddEventHandler

L9_1 = "rahe-speakers:server:videoIdTitleFetched"

function L10_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L2_2 = L7_1

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = MySQL

  L3_2 = L3_2.update

  L4_2 = L5_1

  L5_2 = {}

  L6_2 = A1_2

  L7_2 = L2_2

  L5_2[1] = L6_2

  L5_2[2] = L7_2

  function L6_2(A0_3)

    local L1_3, L2_3

    L2_3 = A0_2

    L1_3 = L7_1

    L1_3[L2_3] = nil

  end

  L3_2(L4_2, L5_2, L6_2)

end

L8_1(L9_1, L10_1)

function L8_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2

  L2_2 = MySQL

  L2_2 = L2_2.single

  L2_2 = L2_2.await

  L3_2 = L1_1

  L4_2 = {}

  L5_2 = A0_2

  L6_2 = A1_2

  L4_2[1] = L5_2

  L4_2[2] = L6_2

  return L2_2(L3_2, L4_2)

end

getHistorySong = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)

  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L4_2 = getPlayerIdentifier

  L5_2 = A0_2

  L4_2 = L4_2(L5_2)

  L5_2 = youtubeCache

  L5_2 = L5_2[A1_2]

  L6_2 = nil

  if L5_2 then

    L6_2 = L5_2.title

  end

  if A2_2 then

    L7_2 = MySQL

    L7_2 = L7_2.insert

    L8_2 = L3_1

    L9_2 = {}

    L10_2 = L4_2

    L11_2 = A1_2

    L12_2 = A2_2

    L13_2 = A3_2

    L14_2 = L6_2

    L9_2[1] = L10_2

    L9_2[2] = L11_2

    L9_2[3] = L12_2

    L9_2[4] = L13_2

    L9_2[5] = L14_2

    function L10_2(A0_3)

      local L1_3, L2_3

      L2_3 = A1_2

      L1_3 = L7_1

      L1_3[L2_3] = A0_3

    end

    L7_2(L8_2, L9_2, L10_2)

  else

    L7_2 = MySQL

    L7_2 = L7_2.insert

    L8_2 = L4_1

    L9_2 = {}

    L10_2 = L4_2

    L11_2 = A1_2

    L12_2 = A3_2

    L13_2 = L6_2

    L9_2[1] = L10_2

    L9_2[2] = L11_2

    L9_2[3] = L12_2

    L9_2[4] = L13_2

    function L10_2(A0_3)

      local L1_3, L2_3

      L2_3 = A1_2

      L1_3 = L7_1

      L1_3[L2_3] = A0_3

    end

    L7_2(L8_2, L9_2, L10_2)

  end

end

createMusicHistory = L8_1


           

           

           

           

           

           

           


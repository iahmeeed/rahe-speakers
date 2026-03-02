           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

L0_1 = {}

queue = L0_1

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:addToQueue"

function L2_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L2_2 = source

  L3_2 = speakers

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    return

  end

  L4_2 = isValidYouTubeUrl

  L5_2 = A1_2[1]

  L4_2 = L4_2(L5_2)

  if not L4_2 then

    L4_2 = notifyPlayer

    L5_2 = L2_2

    L6_2 = locale

    L7_2 = "Invalid Youtube URL."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = isActionPermitted

  L5_2 = L2_2

  L6_2 = PERMISSION_QUEUE

  L7_2 = L3_2

  L4_2 = L4_2(L5_2, L6_2, L7_2)

  if not L4_2 then

    return

  end

  L4_2 = L3_2.groupId

  if L4_2 then

    L4_2 = notifyPlayer

    L5_2 = L2_2

    L6_2 = locale

    L7_2 = "This action isn't possible on a speaker linked to a group."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = apiKeyCheck

  L5_2 = L2_2

  L4_2 = L4_2(L5_2)

  if L4_2 then

    return

  end

  L4_2 = getYouTubeIds

  L5_2 = A1_2[1]

  L4_2 = L4_2(L5_2)

  L5_2 = addToQueue

  L6_2 = A0_2

  L7_2 = L4_2

  L5_2(L6_2, L7_2)

  L5_2 = notifyPlayer

  L6_2 = L2_2

  L7_2 = locale

  L8_2 = "Song queued. Queue position: %s."

  L9_2 = queue

  L9_2 = L9_2[A0_2]

  L9_2 = #L9_2

  L7_2 = L7_2(L8_2, L9_2)

  L8_2 = "success"

  L5_2(L6_2, L7_2, L8_2)

  L5_2 = attachVideoTitleAndDurationToObject

  L6_2 = queue

  L6_2 = L6_2[A0_2]

  L7_2 = queue

  L7_2 = L7_2[A0_2]

  L7_2 = #L7_2

  L6_2 = L6_2[L7_2]

  L7_2 = L4_2

  L5_2(L6_2, L7_2)

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:requestQueue"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  L1_2 = source

  L2_2 = TriggerClientEvent

  L3_2 = "rahe-speakers:client:receiveQueue"

  L4_2 = L1_2

  L5_2 = A0_2

  L6_2 = queue

  L6_2 = L6_2[A0_2]

  L2_2(L3_2, L4_2, L5_2, L6_2)

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:nextQueuedSong"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2

  L1_2 = source

  L2_2 = speakers

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    return

  end

  L3_2 = isActionPermitted

  L4_2 = L1_2

  L5_2 = PERMISSION_QUEUE

  L6_2 = L2_2

  L3_2 = L3_2(L4_2, L5_2, L6_2)

  if not L3_2 then

    return

  end

  L3_2 = L2_2.groupId

  if L3_2 then

    L3_2 = notifyPlayer

    L4_2 = L1_2

    L5_2 = locale

    L6_2 = "This action isn't possible on a speaker linked to a group."

    L5_2 = L5_2(L6_2)

    L6_2 = "error"

    L3_2(L4_2, L5_2, L6_2)

    return

  end

  L3_2 = getAndRemoveQueuedSong

  L4_2 = L2_2.id

  L3_2 = L3_2(L4_2)

  if not L3_2 then

    L4_2 = notifyPlayer

    L5_2 = L1_2

    L6_2 = locale

    L7_2 = "The queue is empty."

    L6_2 = L6_2(L7_2)

    L7_2 = "error"

    L4_2(L5_2, L6_2, L7_2)

    return

  end

  L4_2 = notifyPlayer

  L5_2 = L1_2

  L6_2 = locale

  L7_2 = "Next queued song successfully played."

  L6_2 = L6_2(L7_2)

  L7_2 = "success"

  L4_2(L5_2, L6_2, L7_2)

  L4_2 = playSong

  L5_2 = L2_2.id

  L6_2 = L3_2.videoId

  L7_2 = L2_2.volume

  L8_2 = L2_2.range

  L4_2(L5_2, L6_2, L7_2, L8_2)

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:playQueuedSong"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2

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

  L7_2 = PERMISSION_QUEUE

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

  L5_2 = getAndRemoveQueuedSong

  L6_2 = L4_2.id

  L7_2 = L3_2

  L5_2 = L5_2(L6_2, L7_2)

  if not L5_2 then

    L6_2 = print

    L7_2 = "no queued song"

    L6_2(L7_2)

    return

  end

  L6_2 = notifyPlayer

  L7_2 = L1_2

  L8_2 = locale

  L9_2 = "Queued song successfully played."

  L8_2 = L8_2(L9_2)

  L9_2 = "success"

  L6_2(L7_2, L8_2, L9_2)

  L6_2 = playSong

  L7_2 = L4_2.id

  L8_2 = L5_2.videoId

  L9_2 = L4_2.volume

  L10_2 = L4_2.range

  L6_2(L7_2, L8_2, L9_2, L10_2)

end

L0_1(L1_1, L2_1)

L0_1 = RegisterNetEvent

L1_1 = "rahe-speakers:server:deleteQueuedSong"

function L2_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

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

  L7_2 = PERMISSION_QUEUE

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

  L5_2 = getAndRemoveQueuedSong

  L6_2 = L4_2.id

  L7_2 = L3_2

  L5_2 = L5_2(L6_2, L7_2)

  if not L5_2 then

    L6_2 = print

    L7_2 = "no queued song"

    L6_2(L7_2)

    return

  end

  L6_2 = notifyPlayer

  L7_2 = L1_2

  L8_2 = locale

  L9_2 = "Queued song successfully deleted."

  L8_2 = L8_2(L9_2)

  L9_2 = "success"

  L6_2(L7_2, L8_2, L9_2)

end

L0_1(L1_1, L2_1)

L0_1 = CreateThread

function L1_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  while true do

    L0_2 = Wait

    L1_2 = 1000

    L0_2(L1_2)

    L0_2 = pairs

    L1_2 = speakers

    L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)

    for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do

      L6_2 = L5_2.paused

      if L6_2 then

      else

        L6_2 = L5_2.duration

        if L6_2 then

          L6_2 = L5_2.duration

          if 0 == L6_2 then

          else

            L6_2 = L5_2.playedFor

            L6_2 = L6_2 + 1

            L5_2.playedFor = L6_2

            L6_2 = L5_2.duration

            L7_2 = L5_2.playedFor

            if L6_2 > L7_2 then

            else

              L6_2 = getAndRemoveQueuedSong

              L7_2 = L5_2.id

              L6_2 = L6_2(L7_2)

              if not L6_2 then

                L5_2.duration = 0

                L5_2.playedFor = 0

                L5_2.paused = true

              else

                L7_2 = playSong

                L8_2 = L5_2.id

                L9_2 = L6_2.videoId

                L10_2 = L5_2.volume

                L11_2 = L5_2.range

                L7_2(L8_2, L9_2, L10_2, L11_2)

              end

            end

          end

        end

      end

    end

  end

end

L0_1(L1_1)

function L0_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  if not A1_2 then

    A1_2 = 1

  end

  L2_2 = queue

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    L3_2 = false

    return L3_2

  end

  L3_2 = #L2_2

  L4_2 = 1

  L5_2 = -1

  for L6_2 = L3_2, L4_2, L5_2 do

    if L6_2 == A1_2 then

      L7_2 = table

      L7_2 = L7_2.remove

      L8_2 = L2_2

      L9_2 = L6_2

      return L7_2(L8_2, L9_2)

    end

  end

end

getAndRemoveQueuedSong = L0_1

function L0_1(A0_2, A1_2, A2_2)

  local L3_2, L4_2, L5_2

  L3_2 = queue

  L3_2 = L3_2[A0_2]

  if not L3_2 then

    L3_2 = queue

    L4_2 = {}

    L3_2[A0_2] = L4_2

  end

  L3_2 = table

  L3_2 = L3_2.insert

  L4_2 = queue

  L4_2 = L4_2[A0_2]

  L5_2 = {}

  L5_2.videoId = A1_2

  L5_2.title = A2_2

  L3_2(L4_2, L5_2)

end

addToQueueInternal = L0_1

function L0_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2

  L2_2 = queue

  L2_2 = L2_2[A0_2]

  if not L2_2 then

    L2_2 = queue

    L3_2 = {}

    L2_2[A0_2] = L3_2

  end

  L2_2 = table

  L2_2 = L2_2.insert

  L3_2 = queue

  L3_2 = L3_2[A0_2]

  L4_2 = {}

  L4_2.videoId = A1_2

  L2_2(L3_2, L4_2)

end

addToQueue = L0_1


           

           

           

           

           

           

           


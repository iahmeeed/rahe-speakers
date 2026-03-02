           

           

           

           

           

           

           

local L0_1, L1_1, L2_1, L3_1

L0_1 = {}

L1_1 = CreateThread

function L2_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L0_2 = {}

  L1_2 = {}

  L2_2 = locale

  L3_2 = "Manage queue"

  L2_2 = L2_2(L3_2)

  L1_2.title = L2_2

  L2_2 = locale

  L3_2 = "Play now, remove, etc."

  L2_2 = L2_2(L3_2)

  L1_2.description = L2_2

  L1_2.icon = "list-ol"

  L1_2.key = "useQueue"

  L1_2.arrow = true

  L1_2.serverEvent = "rahe-speakers:server:requestQueue"

  L2_2 = {}

  L3_2 = locale

  L4_2 = "Music history"

  L3_2 = L3_2(L4_2)

  L2_2.title = L3_2

  L3_2 = locale

  L4_2 = "Music history, favourites."

  L3_2 = L3_2(L4_2)

  L2_2.description = L3_2

  L2_2.icon = "timeline"

  L2_2.key = "playMusic"

  L2_2.arrow = true

  L2_2.serverEvent = "rahe-speakers:server:requestHistory"

  L3_2 = {}

  L4_2 = locale

  L5_2 = "Filters"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L4_2 = locale

  L5_2 = "Apply filters to output."

  L4_2 = L4_2(L5_2)

  L3_2.description = L4_2

  L3_2.icon = "filter"

  L3_2.key = "useFilters"

  L3_2.event = "rahe-speakers:client:speakerFilters"

  L3_2.arrow = true

  L4_2 = {}

  L5_2 = locale

  L6_2 = "Connect"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L5_2 = locale

  L6_2 = "Connect speaker to a group."

  L5_2 = L5_2(L6_2)

  L4_2.description = L5_2

  L4_2.icon = "fa-brands fa-bluetooth"

  L4_2.key = "addGroup"

  L4_2.skipOnGroup = true

  function L5_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3

    L1_3 = lib

    L1_3 = L1_3.inputDialog

    L2_3 = locale

    L3_3 = "Connect"

    L2_3 = L2_3(L3_3)

    L3_3 = {}

    L4_3 = {}

    L4_3.type = "input"

    L5_3 = locale

    L6_3 = "Group code"

    L5_3 = L5_3(L6_3)

    L4_3.label = L5_3

    L5_3 = locale

    L6_3 = "Connect code of the group you want to connect to."

    L5_3 = L5_3(L6_3)

    L4_3.description = L5_3

    L4_3.icon = "hashtag"

    L3_3[1] = L4_3

    L1_3 = L1_3(L2_3, L3_3)

    if not L1_3 then

      return

    end

    L2_3 = TriggerServerEvent

    L3_3 = "rahe-speakers:server:addToGroup"

    L4_3 = A0_3

    L5_3 = L1_3

    L2_3(L3_3, L4_3, L5_3)

  end

  L4_2.onSelect = L5_2

  L5_2 = {}

  L6_2 = locale

  L7_2 = "Disconnect"

  L6_2 = L6_2(L7_2)

  L5_2.title = L6_2

  L6_2 = locale

  L7_2 = "Disconnect speaker from a group."

  L6_2 = L6_2(L7_2)

  L5_2.description = L6_2

  L5_2.icon = "fa-brands fa-bluetooth"

  L5_2.key = "addGroup"

  L5_2.requireGroup = true

  function L6_2(A0_3)

    local L1_3, L2_3, L3_3

    L1_3 = TriggerServerEvent

    L2_3 = "rahe-speakers:server:removeFromGroup"

    L3_3 = A0_3

    L1_3(L2_3, L3_3)

  end

  L5_2.onSelect = L6_2

  L6_2 = {}

  L7_2 = locale

  L8_2 = "Public status"

  L7_2 = L7_2(L8_2)

  L6_2.title = L7_2

  L7_2 = locale

  L8_2 = "Change public status."

  L7_2 = L7_2(L8_2)

  L6_2.description = L7_2

  L6_2.icon = "people-arrows"

  L6_2.key = "public"

  L6_2.serverEvent = "rahe-speakers:server:changePublicStatus"

  L7_2 = {}

  L8_2 = locale

  L9_2 = "Permanent status"

  L8_2 = L8_2(L9_2)

  L7_2.title = L8_2

  L8_2 = locale

  L9_2 = "Mark speaker as permanent."

  L8_2 = L8_2(L9_2)

  L7_2.description = L8_2

  L7_2.icon = "lock"

  L7_2.key = "permanent"

  L7_2.serverEvent = "rahe-speakers:server:makePermanent"

  L8_2 = {}

  L9_2 = locale

  L10_2 = "Move speaker"

  L9_2 = L9_2(L10_2)

  L8_2.title = L9_2

  L9_2 = locale

  L10_2 = "Move permanent location."

  L9_2 = L9_2(L10_2)

  L8_2.description = L9_2

  L8_2.icon = "arrows-to-dot"

  L8_2.key = "gizmo"

  L8_2.serverEvent = "rahe-speakers:server:moveSpeaker"

  L9_2 = {}

  L10_2 = locale

  L11_2 = "Rename speaker"

  L10_2 = L10_2(L11_2)

  L9_2.title = L10_2

  L10_2 = locale

  L11_2 = "Current name: %s."

  L10_2 = L10_2(L11_2)

  L9_2.description = L10_2

  L9_2.icon = "tag"

  L9_2.key = "rename"

  function L10_2(A0_3)

    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3

    L1_3 = lib

    L1_3 = L1_3.inputDialog

    L2_3 = locale

    L3_3 = "Rename speaker"

    L2_3 = L2_3(L3_3)

    L3_3 = {}

    L4_3 = {}

    L4_3.type = "input"

    L5_3 = locale

    L6_3 = "New name"

    L5_3 = L5_3(L6_3)

    L4_3.label = L5_3

    L4_3.icon = "music"

    L5_3 = A0_3[2]

    L4_3.default = L5_3

    L3_3[1] = L4_3

    L1_3 = L1_3(L2_3, L3_3)

    if not L1_3 then

      return

    end

    L2_3 = TriggerServerEvent

    L3_3 = "rahe-speakers:server:renameSpeaker"

    L4_3 = A0_3[1]

    L5_3 = L1_3[1]

    L2_3(L3_3, L4_3, L5_3)

  end

  L9_2.onSelect = L10_2

  L0_2[1] = L1_2

  L0_2[2] = L2_2

  L0_2[3] = L3_2

  L0_2[4] = L4_2

  L0_2[5] = L5_2

  L0_2[6] = L6_2

  L0_2[7] = L7_2

  L0_2[8] = L8_2

  L0_2[9] = L9_2

  L0_1 = L0_2

end

L1_1(L2_1)

L1_1 = AddEventHandler

L2_1 = "rahe-speakers:client:speakerSettings"

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2

  L1_2 = {}

  L2_2 = pairs

  L3_2 = L0_1

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = lib

    L8_2 = L8_2.table

    L8_2 = L8_2.clone

    L9_2 = L7_2

    L8_2 = L8_2(L9_2)

    L9_2 = A0_2.permissions

    L10_2 = L8_2.key

    L9_2 = L9_2[L10_2]

    if not L9_2 then

      L8_2.disabled = true

    else

      L9_2 = L8_2.skipOnGroup

      if L9_2 then

        L9_2 = A0_2.groupId

        if L9_2 then

      end

      else

        L9_2 = L8_2.requireGroup

        if L9_2 then

          L9_2 = A0_2.groupId

          if not L9_2 then

        end

        else

          L9_2 = A0_2.permanent

          if L9_2 then

            L9_2 = L8_2.key

            if "permanent" == L9_2 then

          end

          else

            L9_2 = A0_2.permanent

            if not L9_2 then

              L9_2 = L8_2.key

              if "gizmo" == L9_2 then

            end

            else

              L9_2 = L8_2.key

              if "rename" == L9_2 then

                L9_2 = {}

                L10_2 = A0_2.speakerId

                L11_2 = A0_2.name

                L9_2[1] = L10_2

                L9_2[2] = L11_2

                L8_2.args = L9_2

                L9_2 = locale

                L10_2 = "Current name: %s."

                L11_2 = A0_2.name

                L9_2 = L9_2(L10_2, L11_2)

                L8_2.description = L9_2

              else

                L9_2 = L8_2.key

                if "useFilters" == L9_2 then

                  L8_2.args = A0_2

                else

                  L9_2 = A0_2.speakerId

                  L8_2.args = L9_2

                end

              end

              L9_2 = table

              L9_2 = L9_2.insert

              L10_2 = L1_2

              L11_2 = L8_2

              L9_2(L10_2, L11_2)

            end

          end

        end

      end

    end

  end

  L2_2 = lib

  L2_2 = L2_2.registerContext

  L3_2 = {}

  L3_2.id = "speaker-settings"

  L4_2 = locale

  L5_2 = "Speaker settings"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L3_2.options = L1_2

  L3_2.menu = "speaker-interact"

  L2_2(L3_2)

  L2_2 = lib

  L2_2 = L2_2.showContext

  L3_2 = "speaker-settings"

  L2_2(L3_2)

end

L1_1(L2_1, L3_1)

L1_1 = RegisterNetEvent

L2_1 = "rahe-speakers:client:receiveQueue"

function L3_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2

  L2_2 = {}

  L3_2 = pairs

  L4_2 = A1_2 or L4_2

  if not A1_2 then

    L4_2 = {}

  end

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    L9_2 = table

    L9_2 = L9_2.insert

    L10_2 = L2_2

    L11_2 = {}

    L12_2 = "%s"

    L13_2 = L12_2

    L12_2 = L12_2.format

    L14_2 = L8_2.title

    if not L14_2 then

      L14_2 = L8_2.videoId

    end

    L12_2 = L12_2(L13_2, L14_2)

    L11_2.title = L12_2

    L12_2 = "fa-%s"

    L13_2 = L12_2

    L12_2 = L12_2.format

    L14_2 = L7_2

    L12_2 = L12_2(L13_2, L14_2)

    L11_2.icon = L12_2

    L11_2.iconColor = "#0066b2"

    L11_2.arrow = true

    L11_2.event = "rahe-speakers:client:queueOption"

    L12_2 = {}

    L13_2 = A0_2

    L14_2 = L7_2

    L12_2[1] = L13_2

    L12_2[2] = L14_2

    L11_2.args = L12_2

    L9_2(L10_2, L11_2)

  end

  L3_2 = lib

  L3_2 = L3_2.registerContext

  L4_2 = {}

  L4_2.id = "speaker-queue"

  L5_2 = locale

  L6_2 = "Speaker queue"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.options = L2_2

  L4_2.menu = "speaker-settings"

  L3_2(L4_2)

  L3_2 = lib

  L3_2 = L3_2.showContext

  L4_2 = "speaker-queue"

  L3_2(L4_2)

end

L1_1(L2_1, L3_1)

L1_1 = AddEventHandler

L2_1 = "rahe-speakers:client:queueOption"

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2

  L1_2 = {}

  L2_2 = {}

  L3_2 = locale

  L4_2 = "Play now"

  L3_2 = L3_2(L4_2)

  L2_2.title = L3_2

  L2_2.icon = "play"

  L2_2.iconColor = "green"

  L2_2.serverEvent = "rahe-speakers:server:playQueuedSong"

  L3_2 = {}

  L4_2 = A0_2[1]

  L5_2 = A0_2[2]

  L3_2[1] = L4_2

  L3_2[2] = L5_2

  L2_2.args = L3_2

  L3_2 = {}

  L4_2 = locale

  L5_2 = "Remove from queue"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L3_2.icon = "trash"

  L3_2.iconColor = "#8A0707"

  L3_2.serverEvent = "rahe-speakers:server:deleteQueuedSong"

  L4_2 = {}

  L5_2 = A0_2[1]

  L6_2 = A0_2[2]

  L4_2[1] = L5_2

  L4_2[2] = L6_2

  L3_2.args = L4_2

  L1_2[1] = L2_2

  L1_2[2] = L3_2

  L2_2 = lib

  L2_2 = L2_2.registerContext

  L3_2 = {}

  L3_2.id = "speaker-queue-select"

  L4_2 = locale

  L5_2 = "Select action"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L3_2.options = L1_2

  L3_2.menu = "speaker-queue"

  L2_2(L3_2)

  L2_2 = lib

  L2_2 = L2_2.showContext

  L3_2 = "speaker-queue-select"

  L2_2(L3_2)

end

L1_1(L2_1, L3_1)

L1_1 = RegisterNetEvent

L2_1 = "rahe-speakers:client:receiveHistory"

function L3_1(A0_2, A1_2)

  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2

  L2_2 = {}

  L3_2 = pairs

  L4_2 = A1_2 or L4_2

  if not A1_2 then

    L4_2 = {}

  end

  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)

  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do

    L9_2 = {}

    L10_2 = "%s"

    L11_2 = L10_2

    L10_2 = L10_2.format

    L12_2 = L8_2.title

    if not L12_2 then

      L12_2 = L8_2.url

    end

    L10_2 = L10_2(L11_2, L12_2)

    L9_2.title = L10_2

    L9_2.arrow = true

    L9_2.event = "rahe-speakers:client:historyOption"

    L10_2 = {}

    L11_2 = A0_2

    L12_2 = L8_2.id

    L13_2 = L8_2.is_favorite

    L10_2[1] = L11_2

    L10_2[2] = L12_2

    L10_2[3] = L13_2

    L9_2.args = L10_2

    L10_2 = L8_2.is_favorite

    if L10_2 then

      L9_2.icon = "star"

      L9_2.iconColor = "#E4D00A"

    end

    L10_2 = table

    L10_2 = L10_2.insert

    L11_2 = L2_2

    L12_2 = L9_2

    L10_2(L11_2, L12_2)

  end

  L3_2 = lib

  L3_2 = L3_2.registerContext

  L4_2 = {}

  L4_2.id = "speaker-history"

  L5_2 = locale

  L6_2 = "Speaker history"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.options = L2_2

  L4_2.menu = "speaker-settings"

  L3_2(L4_2)

  L3_2 = lib

  L3_2 = L3_2.showContext

  L4_2 = "speaker-history"

  L3_2(L4_2)

end

L1_1(L2_1, L3_1)

L1_1 = AddEventHandler

L2_1 = "rahe-speakers:client:historyOption"

function L3_1(A0_2)

  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2

  L1_2 = {}

  L2_2 = table

  L2_2 = L2_2.insert

  L3_2 = L1_2

  L4_2 = {}

  L5_2 = locale

  L6_2 = "Play now"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.icon = "play"

  L4_2.iconColor = "green"

  L4_2.serverEvent = "rahe-speakers:server:playHistorySong"

  L5_2 = {}

  L6_2 = A0_2[1]

  L7_2 = A0_2[2]

  L5_2[1] = L6_2

  L5_2[2] = L7_2

  L4_2.args = L5_2

  L2_2(L3_2, L4_2)

  L2_2 = table

  L2_2 = L2_2.insert

  L3_2 = L1_2

  L4_2 = {}

  L5_2 = locale

  L6_2 = "Add to queue"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.icon = "list-ol"

  L4_2.serverEvent = "rahe-speakers:server:queueHistorySong"

  L5_2 = {}

  L6_2 = A0_2[1]

  L7_2 = A0_2[2]

  L5_2[1] = L6_2

  L5_2[2] = L7_2

  L4_2.args = L5_2

  L2_2(L3_2, L4_2)

  L2_2 = A0_2[3]

  if L2_2 then

    L2_2 = table

    L2_2 = L2_2.insert

    L3_2 = L1_2

    L4_2 = {}

    L5_2 = locale

    L6_2 = "Unfavorite"

    L5_2 = L5_2(L6_2)

    L4_2.title = L5_2

    L4_2.icon = "thumbs-down"

    L4_2.serverEvent = "rahe-speakers:server:unfavoriteSong"

    L5_2 = {}

    L6_2 = A0_2[2]

    L5_2[1] = L6_2

    L4_2.args = L5_2

    L2_2(L3_2, L4_2)

  else

    L2_2 = table

    L2_2 = L2_2.insert

    L3_2 = L1_2

    L4_2 = {}

    L5_2 = locale

    L6_2 = "Favourite"

    L5_2 = L5_2(L6_2)

    L4_2.title = L5_2

    L4_2.icon = "thumbs-up"

    L4_2.serverEvent = "rahe-speakers:server:favoriteSong"

    L5_2 = {}

    L6_2 = A0_2[2]

    L5_2[1] = L6_2

    L4_2.args = L5_2

    L2_2(L3_2, L4_2)

  end

  L2_2 = table

  L2_2 = L2_2.insert

  L3_2 = L1_2

  L4_2 = {}

  L5_2 = locale

  L6_2 = "Delete from history"

  L5_2 = L5_2(L6_2)

  L4_2.title = L5_2

  L4_2.icon = "trash"

  L4_2.iconColor = "#8A0707"

  L4_2.serverEvent = "rahe-speakers:server:deleteHistorySong"

  L5_2 = {}

  L6_2 = A0_2[2]

  L5_2[1] = L6_2

  L4_2.args = L5_2

  L2_2(L3_2, L4_2)

  L2_2 = lib

  L2_2 = L2_2.registerContext

  L3_2 = {}

  L3_2.id = "speaker-history-select"

  L4_2 = locale

  L5_2 = "Select action"

  L4_2 = L4_2(L5_2)

  L3_2.title = L4_2

  L3_2.options = L1_2

  L3_2.menu = "speaker-history"

  L2_2(L3_2)

  L2_2 = lib

  L2_2 = L2_2.showContext

  L3_2 = "speaker-history-select"

  L2_2(L3_2)

end

L1_1(L2_1, L3_1)


           

           

           

           

           

           

           


           

           

           

           

           

           

           

exports('getAvailableCastPoints', getAvailableCastPoints)

exports('castToSpeaker', castToSpeaker)

exports('castToSpeakerGroup', castToSpeakerGroup)

exports('stopCastingToSpeaker', stopCastingToSpeaker)

exports('stopCastingToSpeakerGroup', stopCastingToSpeakerGroup)

exports('setSpeakerPaused', setSpeakerPaused)

exports('setSpeakerGroupPaused', setSpeakerGroupPaused)

exports('setSpeakerVolume', setSpeakerVolume)

exports('setSpeakerGroupVolume', setSpeakerGroupVolume)

exports('setSafetyPreference', setSafetyPreference)

exports('getSafetyPreference', getSafetyPreference)

exports('speaker', function(event, item, inventory, slot, data)

    if event ~= 'usingItem' then

        return

    end

    local itemSlot = exports.ox_inventory:GetSlot(inventory.id, slot)

    if itemSlot.name ~= svConfig.inventoryItemId then

        return

    end

    local metadata = itemSlot.metadata

    if not metadata or not metadata.typeId then

        notifyPlayer(inventory.id, locale('This speaker has invalid metadata 1. Contact your developer.'), 'error')

        return

    end

    local speakerType = getSpeakerTypeById(metadata.typeId)

    if not speakerType then

        notifyPlayer(inventory.id, locale('This speaker has invalid metadata 2. Contact your developer.'), 'error')

        return

    end

    if not createSpeaker(inventory.id, speakerType) then

        return

    end

    framework.removeItem(inventory.id, svConfig.inventoryItemId, 1, slot)

end)

AddEventHandler('rahe-speakers:server:startupDone', function()

    if GetResourceState('ox_inventory') ~= 'started' then

        return

    end

    if svConfig.creationMethod ~= 'inventory' then

        return

    end

    local firstSpeakerType = MySQL.single.await('SELECT id, label, description, image FROM ra_speaker_types')

    if not firstSpeakerType then

        return

    end

    local hookId = exports.ox_inventory:registerHook('createItem', function(payload)

        if not payload.metadata or not payload.metadata.typeId then

            payload.metadata.typeId = firstSpeakerType.id

            payload.metadata.label = firstSpeakerType.label

            payload.metadata.description = firstSpeakerType.description

            payload.metadata.imageurl = firstSpeakerType.image

        end

        return payload.metadata

    end, {

        itemFilter = {

            [svConfig.inventoryItemId] = true,

        }

    })

end)

           

           

           

           

           

           

           


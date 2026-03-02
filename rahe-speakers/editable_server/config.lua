svConfig = {

    adminPrincipal = 'group.admin',

    creationMethod = 'inventory',

    inventoryItemId = 'speaker',

    vehicleSaving = true,

    onlyOwnerCanDetachFromVehicle = false,

    speakersPublicByDefault = false,

    speakersPermanentByDefault = false,

    shopEnabled = false,

    shopLocation = vector4(55.24, -1739.46, 28.59, 52.28),

    shopPedModel = `s_m_y_shop_mask`,

    shopBlip = {

        enabled = true,

        sprite = 52,

        color = 2,

        scale = 0.75,

        text = 'Speaker shop',

    },

    speakersAllowedPerPlayer = 4,

    defaultVolume = 0.3,

    defaultRange = 25.0,

    enableSpeakersMenu = true,

    enableSpeakerTypesMenu = true,

    enableSpeakerGroupMenu = true,

    enableSafetyPreference = true,

    youtubeApiKey = 'AIzaSyCpTdQwkbTEVLZICz0QyHn_28q8bgk5cjQ',

    logWebhook = 'https://discord.com/api/webhooks/1410094091143745708/UoeL824SKiZB-FoWlAkgSsoKFMoizzgNCJ_PYg9fAJL_DBCABhanU7loqqFxwxufOFc5',

    logActions = {

        ['Speaker created'] = true,

        ['Speaker stored'] = true,

        ['Speaker picked up'] = true,

        ['Speaker placed down'] = true,

        ['Song played'] = true,

        ['Volume/range changed'] = true,

        ['Pause/resume clicked'] = true,

        ['Speaker attached to a vehicle'] = true,

        ['Speaker detached from a vehicle'] = true,

        ['Speaker group created'] = true,

        ['Speaker group accessed'] = true,

        ['Speaker connected to a group'] = true,

        ['Speaker disconnected from a group'] = true,

        ['Song played (group)'] = true,

        ['Pause/resume clicked (group)'] = true,

        ['Speaker created and attached to a vehicle'] = true,

    },

}

svConfig.filters = {

    lowpass = {'frequency', 'quality', 'detune'},

    highpass = {'frequency', 'quality', 'detune'},

    bandpass = {'frequency', 'quality', 'detune'},

    lowshelf = {'frequency', 'gain', 'detune'},

    highshelf = {'frequency', 'gain', 'detune'},

    peaking = {'frequency', 'quality', 'gain', 'detune'},

    notch = {'frequency', 'quality', 'detune'},

    allpass = {'frequency', 'quality', 'detune'},

}

svConfig.filterLimits = {

    frequency = {

        min = 10,

        max = 10000, 

        default = 350,

        units = 'Hz',

        step = 1,

    },

    quality = {

        min = 0.0001,

        max = 1000,

        default = 1,

        units = 'units',

        step = 0.1,

        precision = 2,

    },

    gain = {

        min = -40,

        max = 40,

        default = 0,

        units = 'dB',

        step = 0.1,

        precision = 1,

    },

    detune = {

        min = -4800,

        max = 4800,

        default = 0,

        units = 'cents',

        step = 1,

    },

}

svConfig.publicSpeakerPermissions = {

    [PERMISSION_PLAY_MUSIC] = true,

    [PERMISSION_QUEUE] = true,

    [PERMISSION_PAUSE_RESUME] = true,

    [PERMISSION_VOLUME_RANGE] = true,

    [PERMISSION_ADD_GROUP] = true,

}


           

           

           

           

           

           

           


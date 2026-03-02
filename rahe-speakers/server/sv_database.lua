           

           

           

           

           

           

           

local L0_1, L1_1, L2_1

function L0_1()

  local L0_2, L1_2

  L0_2 = MySQL

  L0_2 = L0_2.query

  L0_2 = L0_2.await

  L1_2 = [[

        CREATE TABLE IF NOT EXISTS `ra_speaker_types` (

            `id` int(10) unsigned NOT NULL AUTO_INCREMENT,

            `label` varchar(50) NOT NULL DEFAULT 'Speaker',

            `description` varchar(100) NOT NULL DEFAULT 'Speaker',

            `image` varchar(100) NOT NULL DEFAULT 'https://media.rahe.dev/img/speaker1.png',

            `model` varchar(100) NOT NULL DEFAULT 'prop_speaker_03',

            `max_volume` float(3,1) NOT NULL DEFAULT 1.0,

            `max_range` float(4,1) NOT NULL DEFAULT 25.0,

            `permissions` varchar(2048) NOT NULL DEFAULT '[]',

            `allowed_filters` varchar(2048) NOT NULL DEFAULT '[]',

            `forced_filters` varchar(2048) NOT NULL DEFAULT '[]',

            `attach_data` varchar(2048) NOT NULL DEFAULT '[]',

            `animation_data` varchar(2048) NOT NULL DEFAULT '[]',

            `item_id` varchar(50) NULL DEFAULT NULL,

            `in_shop` tinyint(1) NOT NULL DEFAULT 0,

            `price` int(10) unsigned NULL DEFAULT NULL,

            PRIMARY KEY (`id`)

        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    ]]

  L0_2(L1_2)

end

function L1_1()

  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2

  L0_2 = MySQL

  L0_2 = L0_2.query

  L0_2 = L0_2.await

  L1_2 = "SELECT 1 FROM `ra_speaker_types`"

  L0_2 = L0_2(L1_2)

  L1_2 = #L0_2

  if L1_2 > 0 then

    return

  end

  L1_2 = print

  L2_2 = "[^2INFO^7] Seeding speaker types."

  L1_2(L2_2)

  L1_2 = {}

  L2_2 = "INSERT INTO `ra_speaker_types` (`label`, `description`, `image`, `model`, `max_volume`, `max_range`, `permissions`, `allowed_filters`, `forced_filters`, `attach_data`, `animation_data`, `item_id`, `in_shop`, `price`) VALUES ('Speaker Retro', 'Low volume, range and quality.', 'https://media.rahe.dev/img/boombox.png', 'prop_boombox_01', 1.0, 35.0, '{\"attachVehicle\":true,\"volumeRange\":true,\"settings\":true,\"playMusic\":true,\"store\":true,\"useQueue\":true,\"rename\":true,\"pauseResume\":true,\"permanent\":true,\"carry\":true,\"gizmo\":true,\"public\":true}', '[\"peaking\",\"allpass\",\"lowshelf\",\"highshelf\",\"bandpass\",\"notch\",\"lowpass\",\"highpass\"]', '[{\"quality\":1,\"frequency\":350,\"minDist\":0,\"applyMethod\":\"distance\",\"detune\":0,\"type\":\"highpass\",\"maxDist\":300}]', '{\"zRotation\":79.0,\"vehicleClasses\":[0,1,2,3,4,5,6,7,8,9,12],\"xCoord\":0.27,\"yCoord\":0.0,\"zCoord\":-0.06,\"key\":\"speaker_retro\",\"vehicleAttach\":\"none\",\"bone\":57005,\"yRotation\":-6.7,\"xRotation\":-73.7}', '[]', 'speaker_retro', 1, 500)"

  L3_2 = "INSERT INTO `ra_speaker_types` (`label`, `description`, `image`, `model`, `max_volume`, `max_range`, `permissions`, `allowed_filters`, `forced_filters`, `attach_data`, `animation_data`, `item_id`, `in_shop`, `price`) VALUES ('Speaker Vibe', 'Good volume, range and quality.', 'https://media.rahe.dev/img/speaker1.png', 'prop_speaker_03', 1.5, 75.0, '{\"volumeRange\":true,\"useQueue\":true,\"attachVehicle\":true,\"pauseResume\":true,\"permanent\":true,\"settings\":true,\"rename\":true,\"gizmo\":true,\"store\":true,\"addGroup\":true,\"playMusic\":true,\"useFilters\":true,\"carry\":true,\"public\":true}', '[\"allpass\",\"highpass\",\"bandpass\",\"peaking\",\"notch\",\"lowshelf\",\"highshelf\",\"lowpass\"]', '[{\"applyMethod\":\"insideInterior\",\"type\":\"lowpass\"},{\"applyMethod\":\"insideVehicle\",\"type\":\"lowpass\"}]', '{\"zCoord\":-0.25,\"yCoord\":0.0,\"xCoord\":0.0,\"key\":\"speaker_vibe\",\"bone\":28422,\"vehicleClasses\":[0,1,2,3,4,5,6,7,8,9,12,22,21,19,18,16,15,13,14,11,17,20,10],\"yRotation\":0.0,\"xRotation\":0.0,\"vehicleAttach\":\"both\",\"zRotation\":0.0}', '{\"flag\":49,\"duration\":-1,\"animationName\":\"idle\",\"animationDict\":\"anim@heists@box_carry@\",\"playbackRate\":0,\"lockZ\":0,\"blendInSpeed\":8.0,\"blendOutSpeed\":-8,\"lockY\":0,\"lockX\":0}', 'speaker_vibe', 1, 1000)"

  L4_2 = "INSERT INTO `ra_speaker_types` (`label`, `description`, `image`, `model`, `max_volume`, `max_range`, `permissions`, `allowed_filters`, `forced_filters`, `attach_data`, `animation_data`, `item_id`, `in_shop`, `price`) VALUES ('Speaker Beat', 'Great volume, range, quality and bass.', 'https://media.rahe.dev/img/speaker2.png', 'h4_prop_battle_club_speaker_med', 1.8, 125.0, '{\"public\":true,\"attachVehicle\":true,\"settings\":true,\"carry\":true,\"rename\":true,\"playMusic\":true,\"addGroup\":true,\"gizmo\":true,\"permanent\":true,\"pauseResume\":true,\"volumeRange\":true,\"store\":true,\"useQueue\":true}', '[\"highpass\",\"allpass\",\"highshelf\",\"lowpass\",\"peaking\",\"bandpass\",\"notch\",\"lowshelf\"]', '[{\"applyMethod\":\"insideInterior\",\"type\":\"lowpass\"},{\"applyMethod\":\"insideVehicle\",\"type\":\"lowpass\"},{\"gain\":3,\"applyMethod\":\"distance\",\"maxDist\":300,\"minDist\":0,\"type\":\"lowshelf\",\"frequency\":350,\"detune\":0}]', '{\"yRotation\":-31.0,\"xRotation\":-198.0,\"vehicleAttach\":\"both\",\"zRotation\":-40.0,\"xCoord\":-0.31,\"zCoord\":0.21,\"yCoord\":0.22,\"key\":\"speaker_beat\",\"vehicleClasses\":[0,1,2,3,4,5,6,7,8,9,12,20,18,17,13,11,14,15,10,19,16,21],\"bone\":57005}', '{\"playbackRate\":0,\"duration\":-1,\"lockZ\":0,\"blendInSpeed\":8.0,\"lockX\":0,\"animationName\":\"idle\",\"animationDict\":\"anim@heists@box_carry@\",\"blendOutSpeed\":-8,\"flag\":49,\"lockY\":0}', 'speaker_beat', 1, 1500)"

  L5_2 = "INSERT INTO `ra_speaker_types` (`label`, `description`, `image`, `model`, `max_volume`, `max_range`, `permissions`, `allowed_filters`, `forced_filters`, `attach_data`, `animation_data`, `item_id`, `in_shop`, `price`) VALUES ('Speaker Blast', 'Epic volume, range, quality, bass and filters.', 'https://media.rahe.dev/img/speaker3.png', 'sf_prop_sf_speaker_stand_01a', 2.0, 200.0, '{\"attachVehicle\":true,\"gizmo\":true,\"playMusic\":true,\"permanent\":true,\"carry\":true,\"rename\":true,\"addGroup\":true,\"useQueue\":true,\"store\":true,\"pauseResume\":true,\"public\":true,\"useFilters\":true,\"settings\":true,\"volumeRange\":true}', '[\"highpass\",\"allpass\",\"highshelf\",\"lowpass\",\"peaking\",\"bandpass\",\"notch\",\"lowshelf\"]', '[{\"applyMethod\":\"insideInterior\",\"type\":\"lowpass\"},{\"applyMethod\":\"insideVehicle\",\"type\":\"lowpass\"},{\"type\":\"lowshelf\",\"applyMethod\":\"distance\",\"frequency\":350,\"gain\":7,\"maxDist\":300,\"detune\":0,\"minDist\":0}]', '{\"zCoord\":-1.0,\"vehicleAttach\":\"both\",\"xCoord\":0.0,\"yCoord\":0.0,\"bone\":28422,\"xRotation\":0.0,\"yRotation\":0.0,\"key\":\"speaker_blast\",\"vehicleClasses\":[0,1,2,3,4,5,6,7,8,9,12,22,21,19,18,16,15,13,14,11,17,20,10],\"zRotation\":0.0}', '{\"lockY\":0,\"blendInSpeed\":8.0,\"animationName\":\"idle\",\"animationDict\":\"anim@heists@box_carry@\",\"blendOutSpeed\":-8,\"lockX\":0,\"duration\":-1,\"lockZ\":0,\"playbackRate\":0,\"flag\":49}', 'speaker_blast', 1, 5000)"

  L1_2[1] = L2_2

  L1_2[2] = L3_2

  L1_2[3] = L4_2

  L1_2[4] = L5_2

  L2_2 = pairs

  L3_2 = L1_2

  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)

  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do

    L8_2 = MySQL

    L8_2 = L8_2.query

    L8_2 = L8_2.await

    L9_2 = L7_2

    L8_2(L9_2)

  end

end

function L2_1()

  local L0_2, L1_2

  L0_2 = L0_1

  L0_2()

  L0_2 = L1_1

  L0_2()

end

initiateSpeakerTypes = L2_1

function L2_1()

  local L0_2, L1_2

  L0_2 = L0_1

  L0_2()

  L0_2 = MySQL

  L0_2 = L0_2.query

  L0_2 = L0_2.await

  L1_2 = [[

        CREATE TABLE IF NOT EXISTS `ra_speaker_groups` (

            `id` int(10) unsigned NOT NULL AUTO_INCREMENT,

            `name` varchar(60) NOT NULL DEFAULT '0',

            `connect_code` varchar(60) NOT NULL DEFAULT '0',

            `access_code` varchar(60) NOT NULL DEFAULT '0',

            `player_identifier` varchar(60) NOT NULL DEFAULT '0',

            `created_at` timestamp NOT NULL DEFAULT current_timestamp(),

            PRIMARY KEY (`id`),

            UNIQUE KEY `connect_code` (`connect_code`),

            UNIQUE KEY `access_code` (`access_code`)

        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    ]]

  L0_2(L1_2)

  L0_2 = MySQL

  L0_2 = L0_2.query

  L0_2 = L0_2.await

  L1_2 = [[

        CREATE TABLE IF NOT EXISTS `ra_speakers` (

            `id` int(10) unsigned NOT NULL AUTO_INCREMENT,

            `uuid` varchar(36) NOT NULL DEFAULT '0',

            `player_identifier` varchar(60) NOT NULL DEFAULT '0',

            `name` varchar(256) NOT NULL DEFAULT '0',

            `type_id` int(10) unsigned NOT NULL,

            `group_id` int(10) unsigned DEFAULT NULL,

            `volume` decimal(3,1) NOT NULL DEFAULT 0.0,

            `range` decimal(4,1) NOT NULL DEFAULT 0.0,

            `x` decimal(7,2) NOT NULL DEFAULT 0.00,

            `y` decimal(7,2) NOT NULL DEFAULT 0.00,

            `z` decimal(7,2) NOT NULL DEFAULT 0.00,

            `rot_x` decimal(7,2) NOT NULL DEFAULT 0.00,

            `rot_y` decimal(7,2) NOT NULL DEFAULT 0.00,

            `rot_z` decimal(7,2) NOT NULL DEFAULT 0.00,

            `filters` varchar(4095) NOT NULL DEFAULT '[]',

            `public` tinyint(4) NOT NULL DEFAULT 0,

            `bucket_id` mediumint(8) unsigned NOT NULL DEFAULT 0,

            `created_at` timestamp NOT NULL DEFAULT current_timestamp(),

            PRIMARY KEY (`id`),

            KEY `fk_group` (`group_id`),

            KEY `fk_type` (`type_id`),

            CONSTRAINT `fk_group` FOREIGN KEY (`group_id`) REFERENCES `ra_speaker_groups` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,

            CONSTRAINT `fk_type` FOREIGN KEY (`type_id`) REFERENCES `ra_speaker_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE

        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    ]]

  L0_2(L1_2)

  L0_2 = svConfig

  L0_2 = L0_2.mysqlEngine

  if not L0_2 then

    L0_2 = MySQL

    L0_2 = L0_2.query

    L0_2 = L0_2.await

    L1_2 = "ALTER TABLE `ra_speakers` ADD COLUMN IF NOT EXISTS `bucket_id` MEDIUMINT UNSIGNED NOT NULL DEFAULT 0 AFTER `public`;"

    L0_2(L1_2)

  end

  L0_2 = MySQL

  L0_2 = L0_2.query

  L0_2 = L0_2.await

  L1_2 = [[

        CREATE TABLE IF NOT EXISTS `ra_speaker_history` (

            `id` int(10) unsigned NOT NULL AUTO_INCREMENT,

            `player_identifier` varchar(60) NOT NULL DEFAULT '0',

            `video_id` varchar(256) NOT NULL DEFAULT '0',

            `playlist_id` varchar(256) DEFAULT NULL,

            `url` varchar(256) NOT NULL DEFAULT '0',

            `title` varchar(256) DEFAULT NULL,

            `is_favorite` tinyint(1) NOT NULL DEFAULT 0,

            `created_at` timestamp NOT NULL DEFAULT current_timestamp(),

            PRIMARY KEY (`id`),

            KEY `idx_playerIdentifier_isFavorite_createdAt` (`player_identifier`,`is_favorite`,`created_at`) USING BTREE

        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    ]]

  L0_2(L1_2)

  L0_2 = svConfig

  L0_2 = L0_2.vehicleSaving

  if L0_2 then

    L0_2 = svConfig

    L0_2 = L0_2.mysqlEngine

    if L0_2 then

      L0_2 = MySQL

      L0_2 = L0_2.query

      L0_2 = L0_2.await

      L1_2 = [[

                CREATE TABLE IF NOT EXISTS `ra_speaker_vehicles` (

                    `identifier` varchar(60) NOT NULL,

                    `data` VARCHAR(4096) NOT NULL DEFAULT '{}',

                    PRIMARY KEY (`identifier`)

                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

            ]]

      L0_2(L1_2)

    else

      L0_2 = MySQL

      L0_2 = L0_2.query

      L0_2 = L0_2.await

      L1_2 = [[

                CREATE TABLE IF NOT EXISTS `ra_speaker_vehicles` (

                    `identifier` varchar(60) NOT NULL,

                    `data` TEXT NOT NULL DEFAULT '{}',

                    PRIMARY KEY (`identifier`)

                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

            ]]

      L0_2(L1_2)

    end

  end

  L0_2 = L1_1

  L0_2()

end

createDatabaseTables = L2_1


           

           

           

           

           

           

           


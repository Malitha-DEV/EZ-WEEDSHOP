-- SQL Database Setup (Optional)
-- This is only needed if you want to track statistics or persistent data

-- MySQL/MariaDB
CREATE TABLE IF NOT EXISTS `ez_weedshop_stats` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(50) NOT NULL,
    `weed_picked` INT(11) DEFAULT 0,
    `weed_processed` INT(11) DEFAULT 0,
    `weed_sold` INT(11) DEFAULT 0,
    `money_earned` INT(11) DEFAULT 0,
    `last_updated` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Optional: Player cooldowns table (if you want persistent cooldowns across restarts)
CREATE TABLE IF NOT EXISTS `ez_weedshop_cooldowns` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(50) NOT NULL,
    `plant_id` VARCHAR(100) NOT NULL,
    `cooldown_end` BIGINT(20) NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `identifier_plant` (`identifier`, `plant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Optional: Company stock table (for NPC employee system)
-- Note: If using ox_inventory, you can use their built-in stash system instead
-- Create a stash with identifier 'weedshop_stock' using ox_inventory's RegisterStash
CREATE TABLE IF NOT EXISTS `ez_weedshop_stock` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `item` VARCHAR(50) NOT NULL,
    `amount` INT(11) DEFAULT 0,
    `last_updated` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `item` (`item`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default stock items (optional)
INSERT INTO `ez_weedshop_stock` (`item`, `amount`) VALUES
    ('joint', 50),
    ('weed_bag', 30),
    ('joint_sativa', 25),
    ('joint_indica', 25),
    ('joint_hybrid', 25),
    ('weed_brownie', 15),
    ('weed_cookie', 15)
ON DUPLICATE KEY UPDATE `amount` = `amount`;


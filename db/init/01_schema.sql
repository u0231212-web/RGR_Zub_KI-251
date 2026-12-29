SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `Stadium` (
    `stadium_id` int PRIMARY KEY,
    `name` varchar(120) NOT NULL,
    `capacity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `Team` (
    `team_id` int PRIMARY KEY,
    `name` varchar(120) NOT NULL,
    `city` varchar(80) NOT NULL,
    `stadium_id` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `Season` (
    `season_id` int PRIMARY KEY,
    `year` varchar(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `player` (
    `player_id` int PRIMARY KEY,
    `full_name` varchar(120) NOT NULL,
    `position` varchar(40) NOT NULL,
    `team_id` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `Match` (
    `match_id` int PRIMARY KEY,
    `season_id` int NOT NULL,
    `home_team_id` int NOT NULL,
    `away_team_id` int NOT NULL,
    `stadium_id` int,
    `match_date` date NOT NULL,
    `home_goals` int DEFAULT 0,
    `away_goals` int DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `Match_event` (
    `event_id` int PRIMARY KEY,
    `match_id` int NOT NULL,
    `player_id` int NOT NULL,
    `minute` int NOT NULL,
    `event_type` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

ALTER TABLE `Team`
ADD CONSTRAINT `fk_team_stadium` FOREIGN KEY (`stadium_id`) REFERENCES `Stadium` (`stadium_id`);

ALTER TABLE `player`
ADD CONSTRAINT `fk_player_team` FOREIGN KEY (`team_id`) REFERENCES `Team` (`team_id`);

ALTER TABLE `Match`
ADD CONSTRAINT `fk_match_season` FOREIGN KEY (`season_id`) REFERENCES `Season` (`season_id`),
ADD CONSTRAINT `fk_match_home_team` FOREIGN KEY (`home_team_id`) REFERENCES `Team` (`team_id`),
ADD CONSTRAINT `fk_match_away_team` FOREIGN KEY (`away_team_id`) REFERENCES `Team` (`team_id`),
ADD CONSTRAINT `fk_match_stadium` FOREIGN KEY (`stadium_id`) REFERENCES `Stadium` (`stadium_id`);

ALTER TABLE `Match_event`
ADD CONSTRAINT `fk_event_match` FOREIGN KEY (`match_id`) REFERENCES `Match` (`match_id`),
ADD CONSTRAINT `fk_event_player` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`);
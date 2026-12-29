CREATE TABLE `Стадіон` (
`stadium_id` int PRIMARY KEY,
`name` varchar(120) NOT NULL,
`capacity` int NOT NULL
);

CREATE TABLE `Стадіон` (
`team_id` int PRIMARY KEY,
`name` varchar(120) NOT NULL,
`city` varchar(80) NOT NULL,
`stadium_id` int
);

CREATE TABLE `Стадіон` (
`season_id` int PRIMARY KEY,
`year` varchar(16) NOT NULL
);

CREATE TABLE `Стадіон` (
`player_id` int PRIMARY KEY,
`full_name` varchar(120) NOT NULL,
`position` varchar(40) NOT NULL,
`team_id` int
);

CREATE TABLE `Стадіон` (
`match_id` int PRIMARY KEY,
`season_id` int NOT NULL,
`home_team_id` int NOT NULL,
`away_team_id` int NOT NULL,
`stadium_id` int,
`match_date` date NOT NULL,
`home_goals` int DEFAULT 0,
`away_goals` int DEFAULT 0
);

CREATE TABLE `Стадіон` (
`event_id` int PRIMARY KEY,
`match_id` int NOT NULL,
`player_id` int NOT NULL,
`minute` int NOT NULL,
`event_type` varchar(40) NOT NULL
);

ALTER TABLE `Team` ADD FOREIGN KEY (`stadium_id`) REFERENCES `Стадіон` (`stadium_id`);
ALTER TABLE `player` ADD FOREIGN KEY (`team_id`) REFERENCES `Стадіон` (`team_id`);
ALTER TABLE `Match` ADD FOREIGN KEY (`season_id`) REFERENCES `Стадіон` (`season_id`);
ALTER TABLE `Match` ADD FOREIGN KEY (`home_team_id`) REFERENCES `Стадіон` (`team_id`);
ALTER TABLE `Match` ADD FOREIGN KEY (`away_team_id`) REFERENCES `Стадіон` (`team_id`);
ALTER TABLE `Match` ADD FOREIGN KEY (`stadium_id`) REFERENCES `Стадіон` (`stadium_id`);
ALTER TABLE `Match_event` ADD FOREIGN KEY (`match_id`) REFERENCES `Стадіон` (`match_id`);
ALTER TABLE `Match_event` ADD FOREIGN KEY (`player_id`) REFERENCES `Стадіон` (`player_id`);
SET NAMES utf8mb4;
START TRANSACTION;
UPDATE `Stadium` SET `name` = 'НСК «Олімпійський»' WHERE stadium_id = 1;
UPDATE `Stadium` SET `name` = 'Донбас Арена' WHERE stadium_id = 2;
UPDATE `Stadium` SET `name` = 'Арена Львів' WHERE stadium_id = 3;
UPDATE `Stadium` SET `name` = 'Чорноморець' WHERE stadium_id = 4;
COMMIT;
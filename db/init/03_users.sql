SET NAMES utf8mb4;
INSERT INTO `users` (`username`, `password_hash`, `role`)
VALUES ('ZubKI-251', '/r8Xcoe8GNM8kgQp/dMq', 'admin')
ON DUPLICATE KEY UPDATE
`password_hash` = VALUES(`password_hash`),
`role` = 'admin';
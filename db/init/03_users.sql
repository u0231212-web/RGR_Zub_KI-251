SET NAMES utf8mb4;

INSERT INTO `users` (`username`, `password_hash`, `role`)
VALUES ('ZubKI-251', '$2y$10$YEln.gWl/0VzzuCFtt4e1ObPLgaMz5hAI85h8wBEFnu3jlmGcp3hu', 'admin')
ON DUPLICATE KEY UPDATE
    `password_hash` = VALUES(`password_hash`),
    `role` = 'admin';
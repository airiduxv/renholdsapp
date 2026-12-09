DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('admin', 'cleaner') NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE rooms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  location VARCHAR(100) NOT NULL,
  frequency_days INT NOT NULL
);

CREATE TABLE assignments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  room_id INT NOT NULL,
  user_id INT NOT NULL,
  assigned_date DATE NOT NULL,
  cleaned_at DATETIME NULL,
  cleaned_by INT NULL,
  deviation VARCHAR(500) NULL,
  FOREIGN KEY (room_id) REFERENCES rooms(id),
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (cleaned_by) REFERENCES users(id)
);

-- Testbrukere, alle har passordet passord123
INSERT INTO users (name, username, password_hash, role) VALUES
('Admin', 'admin', '$2b$10$gwisllvVWUXvDr7vTL71xO0iMxP.x1O6UJD6mdTJIyfLP2YMbwCoq', 'admin'),
('Renholder En', 'renholder1', '$2b$10$gwisllvVWUXvDr7vTL71xO0iMxP.x1O6UJD6mdTJIyfLP2YMbwCoq', 'cleaner'),
('Renholder To', 'renholder2', '$2b$10$gwisllvVWUXvDr7vTL71xO0iMxP.x1O6UJD6mdTJIyfLP2YMbwCoq', 'cleaner');

INSERT INTO rooms (name, location, frequency_days) VALUES
('Klasserom A101', 'Bygg A, 1. etasje', 1),
('Kantine', 'Bygg B, 1. etasje', 1),
('Møterom', 'Bygg A, 2. etasje', 7);

-- Ett rom for i dag, ett forsinket og ett vasket
INSERT INTO assignments (room_id, user_id, assigned_date, cleaned_at, cleaned_by) VALUES
(1, 2, CURDATE(), NULL, NULL),
(2, 2, CURDATE() - INTERVAL 1 DAY, NULL, NULL),
(3, 3, CURDATE(), NOW(), 3);
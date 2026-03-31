CREATE DATABASE IF NOT EXISTS gym_db;
USE gym_db;
CREATE TABLE trainers (
    trainer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    join_date DATE DEFAULT (CURRENT_DATE)
);
CREATE TABLE subscriptions (
    sub_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    trainer_id INT NOT NULL,
    plan_type ENUM('Monthly', 'Quarterly', 'Yearly') NOT NULL,
    start_date DATE NOT NULL,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id) ON DELETE CASCADE
);
CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    visit_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE
);
INSERT INTO trainers (first_name, last_name, specialization, email) VALUES
('Бат', 'Болд', 'Bodybuilding', 'bat@gym.mn'),
('Сараа', 'Эрдэнэ', 'Yoga', 'saraa@gym.mn');

INSERT INTO members (first_name, last_name, email, phone) VALUES
('Дорж', 'Төмөр', 'dorj@gmail.com', '99112233'),
('Туяа', 'Ган', 'tuya@gmail.com', '88001122'),
('Болд', 'Хүү', 'boldoo@gmail.com', '95123456');

INSERT INTO subscriptions (member_id, trainer_id, plan_type, start_date) VALUES
(1, 1, 'Monthly', '2024-03-01'),
(2, 1, 'Yearly', '2024-03-05'),
(3, 2, 'Monthly', '2024-03-10');

INSERT INTO attendance (member_id, visit_date) VALUES
(1, '2024-03-12 08:00:00'),
(1, '2024-03-14 08:30:00'),
(2, '2024-03-12 10:00:00'),
(3, '2024-03-13 18:00:00');
SELECT m.first_name AS Member_Name, t.first_name AS Trainer_Name, s.plan_type
FROM members m
JOIN subscriptions s ON m.member_id = s.member_id
JOIN trainers t ON s.trainer_id = t.trainer_id;
SELECT t.first_name,(s.member_id) AS total_members
FROM trainers t
LEFT JOIN subscriptions s ON t.trainer_id = s.trainer_id
GROUP BY t.trainer_id, t.first_name;
SELECT t.first_name,(s.member_id) AS member_count
FROM trainers t
JOIN subscriptions s ON t.trainer_id = s.trainer_id
GROUP BY t.trainer_id
ORDER BY member_count DESC
LIMIT 1;
SELECT m.first_name,(a.attendance_id) AS visit_count
FROM members m
JOIN attendance a ON m.member_id = a.member_id
GROUP BY m.member_id, m.first_name
HAVING visit_count >= 2;
CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'AdminPassword123!';
GRANT ALL PRIVILEGES ON gym_db.* TO 'admin_user'@'localhost';
CREATE USER 'report_user'@'localhost' IDENTIFIED BY 'ReportPassword123!';
GRANT SELECT ON gym_db.* TO 'report_user'@'localhost';
FLUSH PRIVILEGES;

SHOW GRANTS FOR 'admin_user'@'localhost';
SHOW GRANTS FOR 'report_user'@'localhost'; 
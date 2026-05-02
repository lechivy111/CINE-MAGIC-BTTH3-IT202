CREATE DATABASE cine_magic;
USE cine_magic;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),

    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Secret Wars', 150, 13),
('Conan Movie 27', 110, 13),
('Deadpool 3', 130, 18),
('Kung Fu Panda 4', 95, 0);

INSERT INTO rooms (name, max_seats, status) VALUES
('Room 1', 100, 'active'),
('Room 2', 80, 'active'),
('Room 3', 120, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-01 10:00:00', 90000),
(2, 2, '2026-05-01 13:00:00', 85000),
(3, 1, '2026-05-01 16:00:00', 100000),
(4, 2, '2026-05-01 18:30:00', 80000),
(1, 1, '2026-05-01 21:00:00', 95000);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyen Van A', '0901234567'),
(2, 'Tran Thi B', '0912345678'),
(3, 'Le Van C', '0923456789'),
(4, 'Pham Thi D', '0934567890'),
(5, 'Hoang Van E', '0945678901'),
(1, 'Nguyen Van F', '0956789012'),
(2, 'Tran Thi G', '0967890123'),
(3, 'Le Van H', '0978901234'),
(4, 'Pham Thi I', '0989012345'),
(5, 'Hoang Van K', '0990123456');

UPDATE rooms
SET status = 'maintenance'
WHERE id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM bookings
WHERE phone = '0987654321';

SELECT id FROM showtimes WHERE movie_id = 3;
DELETE FROM bookings WHERE showtime_id = 3;
DELETE FROM showtimes WHERE movie_id = 3;
DELETE FROM movies WHERE id = 3;


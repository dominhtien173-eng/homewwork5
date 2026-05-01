DROP DATABASE IF EXISTS cinema_db;
CREATE DATABASE cinema_db;
USE cinema_db;

CREATE TABLE movie (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    age_limit INT DEFAULT 0 CHECK (age_limit IN (0, 18))
);

CREATE TABLE room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL,
    status ENUM('available', 'maintenance') DEFAULT 'available'
);

CREATE TABLE showtime (
    showtime_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_date DATETIME NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);

CREATE TABLE ticket (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    FOREIGN KEY (showtime_id) REFERENCES showtime(showtime_id)
);

DELIMITER $$

CREATE TRIGGER check_room_before_insert
BEFORE INSERT ON showtime
FOR EACH ROW
BEGIN
    DECLARE room_status VARCHAR(20);

    SELECT status INTO room_status
    FROM room
    WHERE room_id = NEW.room_id;

    IF room_status = 'maintenance' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Không thể tạo lịch chiếu cho phòng đang bảo trì!';
    END IF;
END $$

DELIMITER ;

INSERT INTO movie (title, age_limit) VALUES
('Avengers: Secret Wars', 0),
('Fast & Furious 11', 0),
('The Nun 2', 18),
('Dune: Part Two', 0);

INSERT INTO room (room_name, status) VALUES
('Room 1', 'available'),
('Room 2', 'available'),
('Room 3', 'maintenance');

INSERT INTO showtime (movie_id, room_id, show_date) VALUES
(1, 1, '2026-05-01 18:00:00'),
(2, 1, '2026-05-01 20:00:00'),
(3, 2, '2026-05-02 19:00:00'),
(4, 2, '2026-05-02 21:00:00'),
(1, 2, '2026-05-03 18:30:00');

INSERT INTO ticket (showtime_id, customer_name) VALUES
(1, 'Nguyen Van A'),
(1, 'Tran Thi B'),
(2, 'Le Van C'),
(2, 'Pham Thi D'),
(3, 'Hoang Van E'),
(3, 'Nguyen Thi F'),
(4, 'Tran Van G'),
(4, 'Le Thi H'),
(5, 'Pham Van I'),
(5, 'Hoang Thi K');

SELECT * FROM movie;
SELECT * FROM room;
SELECT * FROM showtime;
SELECT * FROM ticket;

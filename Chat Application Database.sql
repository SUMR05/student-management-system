CREATE DATABASE chat_app_db;
USE chat_app_db;
CREATE TABLE Users (
user_id INT PRIMARY KEY AUTO_INCREMENT,
username VARCHAR(50) UNIQUE,
email VARCHAR(100),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Chats (
chat_id INT PRIMARY KEY AUTO_INCREMENT,
user1_id INT,
user2_id INT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (user1_id) REFERENCES Users(user_id),
FOREIGN KEY (user2_id) REFERENCES Users(user_id)
);
CREATE TABLE Messages (
message_id INT PRIMARY KEY AUTO_INCREMENT,
chat_id INT,
sender_id INT,
message TEXT,
sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (chat_id) REFERENCES Chats(chat_id),
FOREIGN KEY (sender_id) REFERENCES Users(user_id)
);
INSERT INTO Users (username, email) VALUES
('Ravi', 'ravi@gmail.com'),
('Anjali', 'anjali@gmail.com'),
('Kiran', 'kiran@gmail.com');
INSERT INTO Chats (user1_id, user2_id) VALUES
(1,2),
(1,3);
INSERT INTO Messages (chat_id, sender_id, message) VALUES
(1,1,'Hi Anjali'),
(1,2,'Hello Ravi'),
(1,1,'How are you?'),
(2,1,'Hi Kiran'),
(2,3,'Hey!');
-- chat history
SELECT u.username, m.message, m.sent_at
FROM Messages m
JOIN Users u ON m.sender_id = u.user_id
WHERE m.chat_id = 1
ORDER BY m.sent_at;
-- last message per chat
SELECT m.chat_id, m.message, m.sent_at
FROM Messages m
JOIN (
SELECT chat_id, MAX(sent_at) AS last_time
FROM Messages
GROUP BY chat_id
) latest
ON m.chat_id = latest.chat_id AND m.sent_at = latest.last_time;
-- last message per user
SELECT u.username, m.message, m.sent_at
FROM Users u
JOIN Messages m ON u.user_id = m.sender_id
WHERE (m.sender_id, m.sent_at) IN (
SELECT sender_id, MAX(sent_at)
FROM Messages
GROUP BY sender_id
);
-- activate user
SELECT DISTINCT u.username
FROM Users u
JOIN Messages m ON u.user_id = m.sender_id
WHERE m.sent_at >= NOW() - INTERVAL 1 DAY;
-- indexing 
CREATE INDEX idx_chat_id ON Messages(chat_id);
CREATE INDEX idx_sender_id ON Messages(sender_id);
-- self join
SELECT c.chat_id, u1.username AS user1, u2.username AS user2
FROM Chats c
JOIN Users u1 ON c.user1_id = u1.user_id
JOIN Users u2 ON c.user2_id = u2.user_id;
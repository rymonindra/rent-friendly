-- Educational lab only: run locally, never deploy publicly.
-- Seed passwords are placeholders ('change-me'); change them locally.
CREATE DATABASE IF NOT EXISTS cyber_lab;
USE cyber_lab;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    bio TEXT
);

CREATE TABLE IF NOT EXISTS posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    username VARCHAR(50) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    username VARCHAR(50) NOT NULL,
    comment TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS likes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    UNIQUE KEY unique_like (post_id, user_id),
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Seed data
INSERT IGNORE INTO users (id, username, password, bio) VALUES
    (1, 'alice', 'change-me', 'Hello, I am Alice.'),
    (2, 'bob', 'change-me', 'Hello, I am Bob.');

INSERT IGNORE INTO posts (id, user_id, username, content) VALUES
    (1, 1, 'alice', 'Hello, this is a sample post for the lab.');

INSERT IGNORE INTO comments (id, post_id, username, comment) VALUES
    (1, 1, 'bob', 'Sample comment for testing.');

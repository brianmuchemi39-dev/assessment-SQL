CREATE TABLE users (
user_id SERIAL PRIMARY KEY,
username VARCHAR(50) UNIQUE,
email VARCHAR(100) UNIQUE,
full_name VARCHAR(100),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
post_id SERIAL PRIMARY KEY,
user_id INTEGER,
content TEXT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE comments (
comment_id SERIAL PRIMARY KEY,
post_id INTEGER,
user_id INTEGER,
comment_text TEXT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY (post_id) REFERENCES posts(post_id),
FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE likes (
like_id SERIAL PRIMARY KEY,
post_id INTEGER,
user_id INTEGER,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY (post_id) REFERENCES posts(post_id),
FOREIGN KEY (user_id) REFERENCES users(user_id)
);


INSERT INTO users (username, email, full_name) VALUES
('brian', 'brian@gmail.com', 'Brian Muchemi'),
('john', 'john@gmail.com', 'John Kamau'),
('mary', 'mary@gmail.com', 'Mary Wanjiku'),
('peter', 'peter@gmail.com', 'Peter Mwangi'),
('grace', 'grace@gmail.com', 'Grace Njeri');

SELECT * FROM users;


INSERT INTO posts (user_id, content)
VALUES
(1, 'Learning PostgreSQL is exciting.'),
(2, 'Today I started learning database management.'),
(3, 'Consistency is the key to success.'),
(4, 'Building my first social media database.'),
(5, 'Technology is changing the world.'),
(1, 'Practising SQL INSERT statements today.'),
(2, 'Learning how primary keys and foreign keys work.'),
(3, 'Never stop learning new skills.');

SELECT * FROM posts;


INSERT INTO comments (post_id, user_id, comment_text) VALUES
(1, 2, 'This is very interesting!'),
(1, 3, 'I agree with you.'),
(2, 1, 'Keep learning and improving.'),
(2, 4, 'Great initiative!'),
(3, 5, 'Consistency really matters.'),
(4, 1, 'I would love to see the finished project.'),
(5, 2, 'Technology is amazing.'),
(6, 3, 'SQL is becoming interesting.'),
(7, 4, 'Thanks for sharing this knowledge.'),
(8, 5, 'Never give up on your goals.');

SELECT * FROM comments;


INSERT INTO likes (post_id, user_id) VALUES
(1, 2),
(1, 3),
(2, 1),
(2, 4),
(3, 5),
(4, 1),
(5, 2),
(6, 3),
(7, 4),
(8, 5);

SELECT * FROM likes;
-- Registered users
SELECT * FROM users;

-- display posts
SELECT * FROM posts;

--display comments
SELECT * FROM comments;

-- posts created by a particular user.
SELECT * FROM posts WHERE user_id = 1;

--all users whose usernames start with the letter a
SELECT * FROM users WHERE username LIKE 'a%';

--posts created after a specific date
SELECT * FROM posts WHERE created_at > '2026-11-26';

-- all posts in descending order of creation date
SELECT * FROM posts ORDER BY created_at DESC;

--the total number of registered users.
SELECT COUNT(*) AS total_users FROM users;

--Display the total number of posts

SELECT COUNT(*) AS total_posts FROM posts;

--Display the total number of comments

SELECT COUNT(*) AS total_comments FROM comments;

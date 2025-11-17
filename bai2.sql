CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    email VARCHAR(100),
    username VARCHAR(50)
);

INSERT INTO Users (email, username)
SELECT 
    'user' || g || '@domain.com',
    'username' || g
FROM 
    generate_series(1, 50000) g;

INSERT INTO Users (email, username) VALUES ('example@example.com', 'testuser');

ANALYZE Users;

CREATE INDEX idx_users_email_hash
ON Users USING HASH (email);

EXPLAIN ANALYZE 
SELECT * FROM Users WHERE email = 'example@example.com';
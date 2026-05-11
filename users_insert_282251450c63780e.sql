-- SQL-запрос для вставки данных в таблицу пользователей

INSERT INTO users (id, username, email, first_name, last_name, created_at)
VALUES 
    (1, 'john_doe', 'john.doe@example.com', 'John', 'Doe', NOW()),
    (2, 'jane_smith', 'jane.smith@example.com', 'Jane', 'Smith', NOW()),
    (3, 'bob_wilson', 'bob.wilson@example.com', 'Bob', 'Wilson', NOW()),
    (4, 'alice_johnson', 'alice.johnson@example.com', 'Alice', 'Johnson', NOW()),
    (5, 'charlie_brown', 'charlie.brown@example.com', 'Charlie', 'Brown', NOW());

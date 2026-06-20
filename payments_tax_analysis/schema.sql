-- Пользователи платформы

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    registration_date DATE
);

-- Выплаты

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    user_id INT,
    payment_date DATE,
    payment_amount NUMERIC(10,2),

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
);

-- Налоги

CREATE TABLE taxes (
    tax_id INT PRIMARY KEY,
    payment_id INT,
    tax_amount NUMERIC(10,2),

    FOREIGN KEY (payment_id)
    REFERENCES payments(payment_id)
);

-- Обращения в поддержку

CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY,
    user_id INT,
    created_at DATE,
    issue_type VARCHAR(100),
    status VARCHAR(50),

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
);

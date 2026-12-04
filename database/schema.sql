-- Пользователи
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(255),
    password_hash TEXT
);

-- Категории
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

-- Объявления
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(id),
    category_id INT REFERENCES categories(id),
    title VARCHAR(150),
    description TEXT,
    price NUMERIC(12,2),
    price_unit VARCHAR(10),
    city VARCHAR(100),
    status VARCHAR(20) DEFAULT 'PUBLISHED'
);

-- Фотографии объявлений
CREATE TABLE product_images (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(id),
    image_url TEXT
);

-- Аренды
CREATE TABLE rentals (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(id),
    renter_id INT REFERENCES users(id),
    start_at TIMESTAMPTZ,
    end_at TIMESTAMPTZ,
    total_price NUMERIC(12,2),
    status VARCHAR(20) DEFAULT 'PENDING',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    owner_handover BOOLEAN DEFAULT FALSE,
    renter_handover BOOLEAN DEFAULT FALSE,
    owner_return BOOLEAN DEFAULT FALSE,
    renter_return BOOLEAN DEFAULT FALSE,
    was_overdue BOOLEAN DEFAULT FALSE
);

 -- Продление аренды
CREATE TABLE rental_extensions (
    id SERIAL PRIMARY KEY,
    rental_id INT REFERENCES rentals(id),
    requested_end_at TIMESTAMPTZ,
    status VARCHAR(20) DEFAULT 'PENDING',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Отзывы
CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    rental_id INT UNIQUE REFERENCES rentals(id),
    rating SMALLINT,
    comment TEXT,
    photos TEXT[],
    is_anonymous BOOLEAN DEFAULT FALSE
);

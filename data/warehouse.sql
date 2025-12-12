CREATE SCHEMA IF NOT EXISTS warehouse;

-- Dimension: Film
CREATE TABLE warehouse.dim_film (
    film_key SERIAL PRIMARY KEY,
    film_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER,
    language_name VARCHAR(20),
    category_name VARCHAR(25),
    rating VARCHAR(10),
    rating_code INTEGER,
    length_category VARCHAR(20),
    UNIQUE(film_id)
);

-- Dimension: Actor
CREATE TABLE warehouse.dim_actor (
    actor_key SERIAL PRIMARY KEY,
    actor_id INTEGER NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    full_name VARCHAR(91),
    birth_year INTEGER,
    age INTEGER,
    gender_code CHAR(1),
    UNIQUE(actor_id)
);

-- Dimension: Store
CREATE TABLE warehouse.dim_store (
    store_key SERIAL PRIMARY KEY,
    store_id INTEGER NOT NULL,
    store_name VARCHAR(50),
    city VARCHAR(50),
    country_name VARCHAR(50),
    country_region VARCHAR(20),
    UNIQUE(store_id)
);

-- FACT TABLE
CREATE TABLE warehouse.fact_rental (
    rental_key SERIAL PRIMARY KEY,
    rental_id INTEGER NOT NULL,
    film_key INTEGER NOT NULL,
    store_key INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    staff_id INTEGER NOT NULL,
    inventory_id INTEGER NOT NULL,
    rental_date VARCHAR(19) NOT NULL,
    return_date VARCHAR(19),
    amount NUMERIC(5,2),
    payment_date VARCHAR(19),
    rental_duration_days INTEGER,
    amount_category VARCHAR(10),
    FOREIGN KEY (film_key) REFERENCES warehouse.dim_film(film_key),
    FOREIGN KEY (store_key) REFERENCES warehouse.dim_store(store_key)
);

-- Bridge table (many to many)
CREATE TABLE warehouse.bridge_rental_actor (
    rental_key INTEGER NOT NULL,
    actor_key INTEGER NOT NULL,
    PRIMARY KEY (rental_key, actor_key),
    FOREIGN KEY (rental_key) REFERENCES warehouse.fact_rental(rental_key),
    FOREIGN KEY (actor_key) REFERENCES warehouse.dim_actor(actor_key)
);

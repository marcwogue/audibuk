CREATE TABLE users (
                       id           UUID         PRIMARY KEY,
                       keycloak_sub VARCHAR(64)  NOT NULL UNIQUE,
                       email        VARCHAR(255) UNIQUE,
                       display_name VARCHAR(100),
                       created_at   TIMESTAMPTZ  NOT NULL,
                       updated_at   TIMESTAMPTZ  NOT NULL
);

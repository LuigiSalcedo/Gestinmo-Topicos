CREATE TABLE administrators(
    ID SERIAL,
    NAME TEXT NOT NULL UNIQUE,
    PASSWORD TEXT NOT NULL
);

INSERT INTO administrators(name, password) VALUES(
    'gestinmo_advisors_admin', '$2a$12$yimwcAi6PYFzkIev9LSx0.yCwwTpzHvwp24SHEc4BQ.uOxkiYXxxu'
)
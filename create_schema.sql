DROP SCHEMA IF EXISTS LibraryManagement;

CREATE SCHEMA LibraryManagement
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE LibraryManagement;

CREATE TABLE authors (
    author_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(256) NOT NULL
);

CREATE TABLE genres (
    genre_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    genre_name VARCHAR(256) NOT NULL
);

CREATE TABLE books (
    book_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(256) NOT NULL,
    publication_year YEAR NOT NULL,
    author_id INT NOT NULL,
    genre_id INT NOT NULL,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE users (
    user_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(256) NOT NULL,
    email VARCHAR(256) NOT NULL
);

CREATE TABLE borrowed_books (
    borrow_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO authors (author_name)
VALUES
    ('Charles Dickens'),
    ('Ray Bradbury'),
    ('George Orwell'),
    ('J.K. Rowling'),
    ('Isaac Asimov');

INSERT INTO genres (genre_name)
VALUES
    ('Classic Fiction'),
    ('Science Fiction'),
    ('Fantasy'),
    ('Dystopian'),
    ('Non-Fiction');

INSERT INTO books (title, publication_year, author_id, genre_id)
SELECT v.title, v.publication_year, a.author_id, g.genre_id
FROM (
    SELECT
       'Fahrenheit 451'  AS title,
       '1953'            AS publication_year,
       'Ray Bradbury'    AS author_name,
       'Science Fiction' AS genre_name
    UNION ALL
    SELECT '1984',          '1949',  'George Orwell',  'Dystopian' UNION ALL
    SELECT 'Harry Potter',  '1997',  'J.K. Rowling',   'Fantasy' UNION ALL
    SELECT 'Foundation',    '1951',  'Isaac Asimov',   'Science Fiction' UNION ALL
    SELECT 'Animal Farm',   '1945',  'George Orwell',  'Dystopian'
) AS v
JOIN authors a ON a.author_name = v.author_name
JOIN genres g ON g.genre_name = v.genre_name;

INSERT INTO users (username, email)
VALUES
    ('john_doe',        'john@example.com'),
    ('jane_smith',      'jane@example.com'),
    ('bob_jones',       'bob@example.com'),
    ('alice_williams',  'alice@example.com'),
    ('charlie_brown',   'charlie@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date)
SELECT b.book_id, u.user_id, v.borrow_date, v.return_date
FROM (
    SELECT
        'Fahrenheit 451' AS title,
        'john_doe'       AS username,
        '2023-01-10'     AS borrow_date,
        '2023-01-20'     AS return_date
    UNION ALL
    SELECT '1984',          'jane_smith',      '2023-02-15',  '2023-02-25' UNION ALL
    SELECT 'Harry Potter',  'john_doe',        '2023-03-05',  NULL UNION ALL
    SELECT 'Foundation',    'bob_jones',       '2023-04-12',  '2023-04-20' UNION ALL
    SELECT 'Animal Farm',   'alice_williams',  '2023-05-01',  NULL
) AS v
JOIN books b ON b.title = v.title
JOIN users u ON u.username = v.username;

SELECT 'Book authors' as `table_name`, COUNT(1) as `row_count` FROM authors UNION ALL
SELECT 'Book genres', COUNT(1) FROM genres UNION ALL
SELECT 'Books', COUNT(1) FROM books UNION ALL
SELECT 'Users', COUNT(1) FROM users UNION ALL
SELECT 'Borrowed books', COUNT(1) FROM borrowed_books;

## Завдання 1

Створіть базу даних для керування бібліотекою книг згідно зі структурою, наведеною нижче.

```sql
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
```

![Результат створення схеми](screenshots/p1_create_schema.png)

## Завдання 2

Заповніть таблиці простими видуманими тестовими даними.

```sql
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
    SELECT 'Fahrenheit 451' AS title, '1953' AS publication_year, 'Ray Bradbury' AS author_name, 'Science Fiction' AS genre_name
    UNION ALL SELECT '1984',         '1949', 'George Orwell', 'Dystopian'
    UNION ALL SELECT 'Harry Potter', '1997', 'J.K. Rowling',  'Fantasy'
    UNION ALL SELECT 'Foundation',   '1951', 'Isaac Asimov',  'Science Fiction'
    UNION ALL SELECT 'Animal Farm',  '1945', 'George Orwell', 'Dystopian'
) AS v
JOIN authors a ON a.author_name = v.author_name
JOIN genres g ON g.genre_name = v.genre_name;

INSERT INTO users (username, email)
VALUES
    ('john_doe',       'john@example.com'),
    ('jane_smith',     'jane@example.com'),
    ('bob_jones',      'bob@example.com'),
    ('alice_williams', 'alice@example.com'),
    ('charlie_brown',  'charlie@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date)
SELECT b.book_id, u.user_id, v.borrow_date, v.return_date
FROM (
    SELECT 'Fahrenheit 451' AS title, 'john_doe' AS username, '2023-01-10' AS borrow_date, '2023-01-20' AS return_date
    UNION ALL SELECT '1984',         'jane_smith',     '2023-02-15', '2023-02-25'
    UNION ALL SELECT 'Harry Potter', 'john_doe',       '2023-03-05', NULL
    UNION ALL SELECT 'Foundation',   'bob_jones',      '2023-04-12', '2023-04-20'
    UNION ALL SELECT 'Animal Farm',  'alice_williams', '2023-05-01', NULL
) AS v
JOIN books b ON b.title = v.title
JOIN users u ON u.username = v.username;
```

![Результат заповнення даними](screenshots/p2_insert_data.png)

## Завдання 3

Напишіть запит за допомогою операторів FROM та INNER JOIN, що об'єднує всі таблиці даних:
order_details, orders, customers, products, categories, employees, shippers, suppliers.

```sql
SELECT
    o.id AS order_id,
    o.date AS order_date,
    c.name AS customer_name,
    s.name AS shipper_name,
    e.last_name AS employee_name,
    cat.name AS product_category,
    p.name AS product_name,
    sup.name AS product_supplier,
    p.price AS product_price,
    d.quantity AS quantity
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN shippers s ON s.id = o.shipper_id
JOIN employees e ON e.employee_id = o.employee_id
JOIN order_details d ON d.order_id = o.id
JOIN products p ON p.id = d.product_id
JOIN categories cat ON cat.id = p.category_id
JOIN suppliers sup ON sup.id = p.supplier_id
ORDER BY o.id, d.id;
```

![Результат JOIN всіх таблиць](screenshots/p3_join_all_tables.png)

## Завдання 4

### 4.1. Визначте, скільки рядків ви отримали (за допомогою оператора COUNT).

```sql
SELECT
    COUNT(*)
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN shippers s ON s.id = o.shipper_id
JOIN employees e ON e.employee_id = o.employee_id
JOIN order_details d ON d.order_id = o.id
JOIN products p ON p.id = d.product_id
JOIN categories cat ON cat.id = p.category_id
JOIN suppliers sup ON sup.id = p.supplier_id;
```

![Результат INNER JOIN COUNT](screenshots/p4_inner_join.png)

### 4.2. Змініть декілька операторів INNER на LEFT чи RIGHT.

```sql
SELECT
    COUNT(*)
FROM orders o
LEFT JOIN customers c ON c.id = o.customer_id
LEFT JOIN shippers s ON s.id = o.shipper_id
LEFT JOIN employees e ON e.employee_id = o.employee_id
LEFT JOIN order_details d ON d.order_id = o.id
LEFT JOIN products p ON p.id = d.product_id
LEFT JOIN categories cat ON cat.id = p.category_id
LEFT JOIN suppliers sup ON sup.id = p.supplier_id;
```

![Результат LEFT JOIN COUNT](screenshots/p4_left_join.png)

Кількість рядків не змінилася, тому що цілісність зв'язків забезпечена FOREIGN KEY — кожен зовнішній ключ має відповідний запис у пов'язаній таблиці, тому LEFT JOIN повертає той самий результат, що й INNER JOIN.

Проте, якщо використати RIGHT JOIN з таблицею customers, кількість зросте:

```sql
SELECT COUNT(*)
FROM orders o
RIGHT JOIN customers c ON c.id = o.customer_id;
```

![Результат RIGHT JOIN COUNT](screenshots/p4_right.png)

Результат — 213 замість 196, тому що RIGHT JOIN включає також покупців, у яких не було жодного замовлення.

### 4.3–4.7. Фінальний запит

- Оберіть тільки ті рядки, де employee_id > 3 та <= 10.
- Згрупуйте за іменем категорії, порахуйте кількість рядків у групі, середню кількість товару.
- Відфільтруйте рядки, де середня кількість товару більша за 21.
- Відсортуйте рядки за спаданням кількості рядків.
- Виведіть на екран чотири рядки з пропущеним першим рядком.

```sql
SELECT
    cat.name AS product_category,
    COUNT(d.id) AS order_lines_count,
    AVG(d.quantity) AS average_quantity
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN shippers s ON s.id = o.shipper_id
JOIN employees e ON e.employee_id = o.employee_id
JOIN order_details d ON d.order_id = o.id
JOIN products p ON p.id = d.product_id
JOIN categories cat ON cat.id = p.category_id
JOIN suppliers sup ON sup.id = p.supplier_id
WHERE e.employee_id > 3 AND e.employee_id <= 10
GROUP BY cat.name
HAVING average_quantity > 21
ORDER BY order_lines_count DESC
LIMIT 4 OFFSET 1;
```

![Результат фінального запиту](screenshots/p4_full_query.png)

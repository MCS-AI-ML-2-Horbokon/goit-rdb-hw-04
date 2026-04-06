USE northwind;

/*
Перейдіть до бази даних, з якою працювали у темі 3.
Напишіть запит за допомогою операторів FROM та INNER JOIN, що об’єднує всі таблиці даних,
які ми завантажили з файлів: order_details, orders, customers, products, categories, employees, shippers, suppliers.
Для цього ви маєте знайти спільні ключі. Перевірте правильність виконання запиту.
*/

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
ORDER BY
	o.id,
    d.id;

/*
Визначте, скільки рядків ви отримали (за допомогою оператора COUNT).
*/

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

/*
Змініть декілька операторів INNER на LEFT чи RIGHT.
Визначте, що відбувається з кількістю рядків. Чому? Напишіть відповідь у текстовому файлі.
*/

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

/*
Кількість рядків не змінилися, тому що цілісність зв'язків забезпечена FOREIGN KEY
*/

SELECT
    COUNT(*)
FROM orders o
INNER JOIN customers c ON c.id = o.customer_id;

/* 196 - кількість замовлень */

SELECT
    COUNT(*)
FROM orders o
RIGHT JOIN customers c ON c.id = o.customer_id;

/* 213 - включає також покупців, у яких не було жодного замовлення */
/*
На основі запита з пункта 3 виконайте наступне: оберіть тільки ті рядки, де employee_id > 3 та ≤ 10.

Згрупуйте за іменем категорії, порахуйте кількість рядків у групі, середню кількість товару
(кількість товару знаходиться в order_details.quantity)

Відфільтруйте рядки, де середня кількість товару більша за 21.
Відсортуйте рядки за спаданням кількості рядків.

Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.
*/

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

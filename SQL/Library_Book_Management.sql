

CREATE TABLE members
(
	member_id	INT PRIMARY KEY,
	member_name	VARCHAR(100) NOT NULL,
	city	VARCHAR(50),	
	membership_date	DATE

);

CREATE TABLE books
(
	book_id	INT PRIMARY KEY,
	book_title	VARCHAR(100) NOT NULL,
	author	VARCHAR(50),
	category	VARCHAR(50),	
	price	NUMERIC(10,2)

);

CREATE TABLE borrowing
(
	borrowing_id INT PRIMARY KEY,	
	member_id	INT,
	book_id		INT,
	borrow_date	DATE,
	return_date	DATE,
	status	VARCHAR(100),
	CONSTRAINT fk_borrowing_member FOREIGN KEY(member_id)
		REFERENCES members(member_id),
	CONSTRAINT fk_borrowing_book FOREIGN KEY(book_id)
		REFERENCES books(book_id)
);

COPY books(book_id,book_title,author,category,price)
FROM 'D:\Books.csv'
DELIMITER ','
CSV HEADER;

COPY members(member_id,member_name,city,membership_date)
FROM 'D:\members.csv'
DELIMITER ','
CSV HEADER;

COPY borrowing(borrowing_id,member_id,book_id,borrow_date,return_date,status) 
FROM 'D:\borrowings.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM books;
SELECT * FROM members;
SELECT * FROM borrowing;

SELECT COUNT(*) AS total_books FROM books;
SELECT COUNT(*) AS total_members FROM members;
SELECT COUNT(*) AS total_borrowing FROM borrowing;

SELECT * FROM books
WHERE book_id IS NULL 
OR book_title IS NULL
OR price IS NULL

SELECT * FROM books
WHERE price <= 0;

SELECT * FROM members
WHERE member_id IS NULL 
OR member_name IS NULL;

SELECT * FROM borrowing
WHERE borrowing_id IS NULL;

SELECT * FROM borrowing
WHERE status NOT IN ('borrowed', 'Returned');

SELECT * FROM borrowing
WHERE return_date < borrow_date;

SELECT br.* FROM borrowing br
LEFT JOIN members m ON br.member_id = m.member_id
WHERE m.member_id IS NULL

SELECT br.* 
FROM borrowing br
LEFT JOIN books b 
ON br.book_id = b.book_id
WHERE b.book_id IS NULL

SELECT m.member_name, br.borrowing_id
FROM members m
INNER JOIN borrowing br 
ON br.member_id = m.member_id;

SELECT 	m.member_id, m.member_name FROM members m
LEFT JOIN borrowing br
ON br.member_id = m.member_id
WHERE br.borrowing_id IS NULL;

SELECT m.member_name, b.book_title, br.borrow_date, br.status
FROM borrowing br
INNER JOIN members m ON br.member_id = m.member_id
INNER JOIN books b ON br.book_id = b.book_id;

SELECT * FROM members

SELECT * FROM books

SELECT * FROM borrowing

SELECT COUNT(*) AS total_members FROM members

SELECT COUNT(*) AS total_books FROM books

SELECT m.member_name, br.borrowing_id FROM members m
INNER JOIN borrowing br
ON m.member_id = br.member_id;

SELECT * FROM borrowing

SELECT m.member_name, br.book_id FROM members m
INNER JOIN borrowing br
ON m.member_id = br.member_id;

SELECT m.member_name, b.book_title FROM members m
INNER JOIN borrowing br ON m.member_id = br.member_id
INNER JOIN books b ON b.book_id = br.book_id;

SELECT br.borrowing_id, m.member_name, 
	   b.book_title, b.author, 
	   br.borrow_date, br.return_date, br.status 
FROM borrowing br
INNER JOIN members m ON m.member_id = br.member_id
INNER JOIN books b ON b.book_id = br.book_id;

SELECT m.member_name, b.book_title, br.borrow_date, br.status
FROM borrowing br
INNER JOIN members m ON m.member_id = br.member_id
INNER JOIN books b ON b.book_id = br.book_id
WHERE br.status = 'Borrowed';

SELECT m.member_name, b.book_title, br.borrow_date, br.status
FROM borrowing br
INNER JOIN members m ON m.member_id = br.member_id
INNER JOIN books b ON b.book_id = br.book_id
WHERE m.member_name = 'Aarav Sharma';

SELECT m.member_name, b.book_title, br.borrow_date, br.status
FROM borrowing br
INNER JOIN members m ON m.member_id = br.member_id
INNER JOIN books b ON b.book_id = br.book_id
WHERE m.member_name LIKE '%Sharma%';

SELECT b.book_title, b.author, m.member_name, br.borrow_date, br.status 
FROM borrowing br
INNER JOIN members m ON m.member_id = br.member_id
INNER JOIN books b ON b.book_id = br.book_id
WHERE b.category = 'Technology' AND br.status = 'Borrowed';

SELECT m.member_id, m.member_name,COUNT(br.borrowing_id) AS Books_Borrowed
FROM members m
INNER JOIN borrowing br ON m.member_id = br.member_id
GROUP BY  m.member_id, m.member_name
ORDER BY Books_Borrowed DESC;

SELECT m.member_id, m.member_name,COUNT(br.borrowing_id) AS Books_Borrowed
FROM members m
INNER JOIN borrowing br ON m.member_id = br.member_id
GROUP BY  m.member_id, m.member_name
ORDER BY Books_Borrowed DESC
LIMIT 5;

SELECT b.book_id, b.book_title, COUNT(br.borrowing_id) AS Times_borrowed
FROM books b
INNER JOIN borrowing br ON b.book_id = br.book_id
GROUP BY b.book_id, b.book_title
ORDER BY Times_borrowed DESC;

SELECT b.category, COUNT(br.borrowing_id) AS Times_borrowed
FROM books b
INNER JOIN borrowing br ON b.book_id = br.book_id
GROUP BY b.category
ORDER BY Times_borrowed DESC;

SELECT m.member_id, m.member_name FROM members m
LEFT JOIN borrowing br ON m.member_id = br.member_id
WHERE br.borrowing_id IS NULL;

SELECT m.member_id, m.member_name FROM members m
LEFT JOIN borrowing br ON m.member_id = br.member_id
WHERE br.borrowing_id IS NULL;

SELECT b.book_id, b.book_title, b.category FROM books b
LEFT JOIN borrowing br ON b.book_id = br.book_id
WHERE br.borrowing_id IS NULL;

SELECT b.category, COUNT(br.borrowing_id) AS Times_borrowed
FROM books b
INNER JOIN borrowing br ON b.book_id = br.book_id
GROUP BY b.category
ORDER BY Times_borrowed DESC;

SELECT 
COUNT(DISTINCT member_id) AS Active_members,
COUNT(DISTINCT borrowing_id) AS Total_borrowings,
COUNT(DISTINCT book_id) AS book_borrowed,
COUNT(DISTINCT CASE WHEN status = 'borrowed' THEN borrowing_id END) AS Currently_borrowed,
COUNT(DISTINCT CASE WHEN status = 'Returned' THEN borrowing_id END) AS returned_books
FROM borrowing;









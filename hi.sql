DROP TABLE IF EXISTS books;

CREATE TABLE books (
    Book_id INTEGER PRIMARY KEY,
    Title TEXT NOT NULL,
    genre TEXT NOT NULL,
    rating REAL NOT NULL,
    pages INTEGER NOT NULL,
    pub_year INTEGER NOT NULL
);

INSERT INTO books VALUES (1, 'The Great Gatsby', 'Fiction', 5, 180, 1925);
INSERT INTO books VALUES (2, 'Hunger Games', 'Fiction', 4.9, 374, 2008);
INSERT INTO books VALUES (3, 'The Hobbit', 'Fantasy', 5, 310, 1937);
INSERT INTO books VALUES (4, 'SKANDAR and the Unicorn thief', 'Fantasy', 3.9, 489, 2022);
INSERT INTO books VALUES (5, 'Fourth Wing', 'Romantasy', 4.8, 313, 2023);
INSERT INTO books VALUES (6, 'The Girl Who Drank the Moon', 'Fiction', 3.9, 374, 2016);
INSERT INTO books VALUES (7, 'The Night Circus', 'Mystery', 4.6, 374, 2011);
INSERT INTO books VALUES (8, 'The Da Vinci Code', 'Mystery', 4.5, 374, 2003);

SELECT * FROM books;


SELECT title, rating FROM books ORDER BY rating ASC;

SELECT title, rating FROM books ORDER BY rating DESC;

SELECT title, rating, genre FROM books ORDER BY genre ASC, rating DESC;



SELECT title, rating FROM books ORDER BY rating DESC LIMIT 3;

SELECT title, pub_year FROM books ORDER BY pub_year ASC LIMIT 3;


SELECT genre, COUNT(*) AS book_count FROM books GROUP BY genre; 

SELECT genre, SUM(pages) AS total_pages, AVG(rating) AS average_rating FROM books GROUP BY genre;

SELECT genre, COUNT(*) AS book_count
FROM books
GROUP BY genre
HAVING COUNT(*) > 2;

SELECT genre, AVG(rating) AS average_rating
FROM books
GROUP BY genre
HAVING AVG(rating) > 4.5;
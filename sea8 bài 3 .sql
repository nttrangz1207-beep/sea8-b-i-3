create database sea8;
use sea8; 
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    publication_year INT,
    pages INT
);
CREATE TABLE BorrowingRecords (
    record_id INT PRIMARY KEY,
    book_id INT,
    borrow_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);
-- đếm tổng số đầu sách 
SELECT COUNT(*) AS total_books
FROM Books;
-- tổng số trang của toàn bộ khách 
SELECT SUM(pages) AS total_pages_in_library
FROM Books;
-- số trang trung bình của mỗi cuốn sách 
SELECT AVG(pages) AS average_pages_per_book
FROM Books;
-- năm xuất bản cũ nhất và mới nhất 
SELECT MIN(publication_year) AS oldest_book_year
FROM Books;
SELECT MAX(publication_year) AS newest_book_year
FROM Books;
-- ngày mượn đầu tiên 
SELECT MIN(borrow_date) AS first_borrow_date
FROM BorrowingRecords;
-- sách xuất bản sau năm 2000
SELECT COUNT(*) AS books_after_2000
FROM Books
WHERE publication_year > 2000;


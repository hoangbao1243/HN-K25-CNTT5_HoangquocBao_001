CREATE DATABASE khaosat_02;
USE KhaoSat_02;

-- Bảng Books
CREATE TABLE Books (
    book_id VARCHAR(5) PRIMARY KEY NOT NULL,
    title VARCHAR(150) NOT NULL UNIQUE,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'Available',
    published_year INT
);

-- Bảng Members 
CREATE TABLE Members (
    member_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL
);

-- Bảng loans 
CREATE TABLE Loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id VARCHAR(5) NOT NULL,
    member_id VARCHAR(5) NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- Bảng Fines 
CREATE TABLE Fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT NOT NULL,
    fine_amount DECIMAL(10,2) NOT NULL,
    fine_reason VARCHAR(255) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);

 -- Liệt kê tất cả sách có giá từ 100,000 đến 500,000.
INSERT INTO Books VALUES
('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);

-- Lấy thông tin full_name, email của độc giả có họ 'Nguyễn'.
INSERT INTO Members VALUES
('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');

-- Hiển thị danh sách sách gồm title, author, sắp xếp theo price giảm dần.
INSERT INTO Loans VALUES
(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
(2, 'B04', 'M03', '2025-11-12', NULL),
(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
(4, 'B02', 'M05', '2025-12-01', NULL),
(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
(6, 'B05', 'M03', '2025-12-10', NULL);

INSERT INTO Fines VALUES
(1, 1, 15000.00, 'Quá hạn 5 ngày'),
(2, 3, 5000.00, 'Làm rách trang sách'),
(3, 5, 20000.00, 'Quá hạn 7 ngày');


-- Cập nhật membership_type của độc giả 'M01' thành 'Teacher'.
UPDATE Members 
SET membership_type = 'teacher'
WHERE member_id = 'M01';


-- Tăng giá sách (price) thêm 5% cho các sách thuộc thể loại 'Công nghệ'
SET SQL_SAFE_UPDATES=0;
UPDATE Books
SET price = price * 0.05
WHERE category = 'công nghệ';

-- Xóa các khoản phạt (Fines) có số tiền (fine_amount) nhỏ hơn 10,000.
DELETE FROM  Fines
WHERE fine_amount < 10000;

-- Cập nhật status của tất cả các cuốn sách có năm xuất bản (published_year) trước năm 2020 thành 'Lost'. 
UPDATE Books
set status = 'Lost'
WHERE 	published_year < 2020;

-- Cập nhật return_date thành ngày hiện tại cho tất cả các đơn mượn (Loans) của độc giả có mã 'M01' mà chưa trả sách (đang có return_date là NULL) 
UPDATE Loans
set return_date = CURDATE()
WHERE member_id ='M01' AND return_date IS NULL;

-- Liệt kê tất cả sách có giá từ 100,000 đến 500,000.

SELECT * FROM Books
WHERE price BETWEEN 100000 AND 500000;

-- Lấy thông tin full_name, email của độc giả có họ 'Nguyễn'.
SELECT full_name, email
FROM Members
WHERE full_name LIKE 'Nguyễn%';

-- Hiển thị danh sách sách gồm title, author, sắp xếp theo price giảm dần.
SELECT title, author 
FROM Books
ORDER BY price DESC;

-- Lấy ra 3 cuốn sách mới nhất (dựa trên published_year).
SELECT * 
FROM Books
ORDER BY published_year DESC;

-- Hiển thị thông tin mượn sách (Loans) diễn ra trong tháng 11/2025.
SELECT *
FROM Loans
WHERE MONTH(loan_date) = 11 AND YEAR(loan_date) = 2025;

-- Hiển thị danh sách các cuốn sách có tên (title) bắt đầu bằng chữ 'L' hoặc kết thúc bằng chữ 'n' 
SELECT *
FROM Books
WHERE title LIKE 'L%' OR title LIKE '%n';

-- Lấy thông tin các đơn mượn sách có ngày mượn (loan_date) nằm trong khoảng từ '2025-11-01' đến '2025-12-15' .
SELECT *
FROM Loans
WHERE loan_date BETWEEN '2025-11-01' AND '2025-12-15';

-- Hiển thị danh sách độc giả gồm member_id, full_name, phone và sắp xếp theo tên độc giả (full_name) theo bảng chữ cái (A-Z) 
SELECT member_id, full_name, phone
FROM Members
ORDER BY full_name ASC;

-- Hiển thị loan_id, full_name (độc giả), title (sách), loan_date của các độc giả loại 'Student'.
SELECT l.loan_id, m.full_name, b.title, l.loan_date
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE m.membership_type = 'Student';

-- Thống kê mỗi thể loại (category) có bao nhiêu cuốn sách.
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;

-- Liệt kê danh sách độc giả và tổng số lần họ đã mượn sách. Hiển thị cả người chưa mượn lần nào.
SELECT m.full_name, COUNT(l.loan_id) AS total_loans
FROM Members m
LEFT JOIN Loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.full_name;


-- Tìm các cuốn sách chưa từng được ai mượn.
SELECT b.title
FROM Books b
LEFT JOIN Loans l ON b.book_id = l.book_id
WHERE l.loan_id IS NULL;








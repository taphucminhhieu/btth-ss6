-- btth 
 create database btth_buoi6;
 use btth_buoi6;
 	
-- Tạo bảng Danh mục
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- Tạo bảng Sản phẩm
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2),
    category_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO categories (name) VALUES 
('Điện thoại'),   -- ID: 1
('Laptop'),       -- ID: 2
('Phụ kiện'),     -- ID: 3
('Gia dụng'),     -- ID: 4
('Thời trang');   -- ID: 5 (Danh mục trống không có sản phẩm)

-- Chèn dữ liệu mẫu cho Sản phẩm
INSERT INTO products (product_name, price, category_id) VALUES 
('iPhone 15', 25000000, 1),
('Samsung Galaxy S24', 22000000, 1),
('MacBook Air M2', 30000000, 2),
('Dell XPS 13', 28000000, 2),
('Tai nghe Bluetooth', 1500000, 3),
('Chuột không dây', 500000, 3),
('Nồi cơm điện', 1200000, 4),
('Sản phẩm chưa phân loại 1', 1000000, NULL), -- Product mồ côi
('Sản phẩm chưa phân loại 2', 2000000, NULL); -- Product mồ côi


 
 	
-- Câu 1: Liệt kê danh sách các bài viết kèm theo tên danh mục của chúng. Chỉ hiển thị những bài viết nào đã được phân loại vào một danh mục cụ thể.
SELECT 
    p.product_id,
    p.product_name,
    p.price,
    c.category_id,
    c.name
FROM products p 
INNER JOIN categories c 
ON p.category_id = c.category_id;


-- Câu 2: Hiển thị tất cả các bài viết có trong cơ sở dữ liệu. Với những bài viết chưa được gán danh mục, cột "Tên danh mục" phải hiển thị giá trị NULL.
SELECT 
    p.product_id,
    p.product_name,
    p.price,
    c.category_id,
    c.name
FROM products p 
LEFT JOIN categories c 
ON p.category_id = c.category_id;

-- Câu 3: Liệt kê tất cả các danh mục có trong hệ thống, kèm theo tiêu đề các bài viết thuộc danh mục đó (nếu có).
SELECT 
    p.product_id,
    p.product_name,
    p.price,
    c.category_id,
    c.name
FROM products p 
RIGHT JOIN categories c 
ON p.category_id = c.category_id;

-- Câu 4: Tìm ra những bài viết đang ở trạng thái "mồ côi" (những bài viết chưa được đưa vào bất kỳ danh mục nào).
SELECT 
    p.product_name,
    p.category_id
FROM products p
LEFT JOIN categories c 
ON p.category_id = c.category_id
WHERE c.category_id IS NULL;


-- Câu 5: Xuất danh sách các danh mục hiện đang "trống" (những danh mục chưa có bất kỳ bài viết nào được đăng).
SELECT 
    c.name,
    p.product_name
FROM categories c
LEFT JOIN products p 
ON c.category_id = p.category_id
WHERE p.product_id IS NULL;
-- Câu 6: Thống kê số lượng bài viết theo từng danh mục. Yêu cầu hiển thị đầy đủ tên tất cả danh mục, danh mục nào không có bài viết thì số lượng phải hiển thị là 0.
SELECT 
    c.name,
    COUNT(p.product_id) AS total_products
FROM categories c
LEFT JOIN products p 
ON c.category_id = p.category_id
GROUP BY c.name;
-- Câu 7: Lấy ra danh sách các bài viết kèm tên danh mục, nhưng chỉ lọc ra những bài viết thuộc về các danh mục có tên chứa chữ "Công nghệ".
SELECT 
    p.product_name,
    c.name
FROM products p
JOIN categories c 
ON p.category_id = c.category_id
WHERE c.name LIKE '%Công nghệ%'; 

-- Câu 8: Hiển thị danh sách gồm: Tên danh mục và Tiêu đề bài viết. Kết quả phải bao gồm cả những bài viết chưa có danh mục và những danh mục chưa có bài viết (Sử dụng phép gộp kết quả).
SELECT 
    c.name,
    p.product_name
FROM categories c
LEFT JOIN products p 
ON c.category_id = p.category_id

UNION

SELECT 
    c.name,
    p.product_name
FROM categories c
RIGHT JOIN products p 
ON c.category_id = p.category_id; 

-- Câu 9: Tìm danh mục có số lượng bài viết nhiều nhất. Hiển thị: Tên danh mục và Tổng số bài.
SELECT 
    c.name,
    COUNT(p.product_id) AS total_products
FROM categories c
LEFT JOIN products p 
ON c.category_id = p.category_id
GROUP BY c.name
ORDER BY total_products DESC
LIMIT 1;

-- Câu 10: Hiển thị danh sách các bài viết kèm tên danh mục, sắp xếp thứ tự theo Tên danh mục từ A-Z. Nếu trùng tên danh mục thì sắp xếp theo Ngày đăng giảm dần.
SELECT 
    p.product_name,
    c.name
FROM products p
LEFT JOIN categories c 
ON p.category_id = c.category_id
ORDER BY c.name ASC;
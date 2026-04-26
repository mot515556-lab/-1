-- ===== Projexa Database Setup =====
-- Complete database schema for Infinity Free hosting

-- Create Database
CREATE DATABASE IF NOT EXISTS projexa_db;
USE projexa_db;

-- ===== Users Table =====
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    company VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ===== Projects Table =====
CREATE TABLE IF NOT EXISTS projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(100) NOT NULL,
    icon VARCHAR(50),
    rating DECIMAL(3, 1) DEFAULT 4.5,
    reviews INT DEFAULT 0,
    image_url VARCHAR(500),
    features JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category),
    INDEX idx_price (price)
);

-- ===== Orders Table =====
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    customer_name VARCHAR(255) NOT NULL,
    customer_email VARCHAR(255) NOT NULL,
    customer_phone VARCHAR(20) NOT NULL,
    customer_company VARCHAR(255),
    description TEXT,
    payment_method VARCHAR(50),
    status VARCHAR(50) DEFAULT 'pending',
    total_price DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
);

-- ===== Order Items Table =====
CREATE TABLE IF NOT EXISTS order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    project_id INT NOT NULL,
    project_title VARCHAR(255),
    project_price DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

-- ===== Payments Table =====
CREATE TABLE IF NOT EXISTS payments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(50),
    transaction_id VARCHAR(255),
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    INDEX idx_status (status)
);

-- ===== Admin Logs Table =====
CREATE TABLE IF NOT EXISTS admin_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    action VARCHAR(255),
    details TEXT,
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_action (action),
    INDEX idx_created_at (created_at)
);

-- ===== Settings Table =====
CREATE TABLE IF NOT EXISTS settings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    setting_key VARCHAR(255) UNIQUE,
    setting_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ===== Visitors Table =====
CREATE TABLE IF NOT EXISTS visitors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ip_address VARCHAR(45),
    page_url VARCHAR(500),
    user_agent VARCHAR(500),
    referrer VARCHAR(500),
    visit_date DATE,
    visit_time TIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_date (visit_date),
    INDEX idx_ip (ip_address)
);

-- ===== Email Notifications Table =====
CREATE TABLE IF NOT EXISTS email_notifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    recipient_email VARCHAR(255),
    subject VARCHAR(255),
    message TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    sent_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_status (status)
);

-- ===== Insert Sample Data =====

-- Insert Sample Projects
INSERT INTO projects (title, description, price, category, icon, rating, reviews) VALUES
('تطبيق إدارة المخزون', 'نظام متكامل لإدارة المخزون والمبيعات', 2500, 'تطبيقات', '📦', 4.8, 45),
('منصة التعليم الإلكترونية', 'منصة تعليمية شاملة مع فيديوهات وامتحانات', 5000, 'تطوير الويب', '📚', 4.9, 78),
('تطبيق التوصيل السريع', 'تطبيق توصيل متقدم مع تتبع فوري', 7500, 'تطبيقات', '🚚', 4.7, 92),
('نظام إدارة المستشفيات', 'نظام متكامل لإدارة المستشفيات والعيادات', 10000, 'أنظمة', '🏥', 4.9, 156),
('تطبيق المحفظة الرقمية', 'محفظة رقمية آمنة مع دعم التحويلات', 4000, 'تطبيقات', '💳', 4.8, 103),
('منصة التجارة الإلكترونية', 'متجر إلكتروني متكامل مع نظام دفع', 6000, 'تطوير الويب', '🛍️', 4.9, 234);

-- Insert Sample User
INSERT INTO users (name, email, phone, company) VALUES
('أحمد محمد', 'ahmed@example.com', '+201001234567', 'شركة التقنية');

-- Insert Sample Order
INSERT INTO orders (customer_name, customer_email, customer_phone, description, payment_method, status, total_price) VALUES
('أحمد محمد', 'ahmed@example.com', '+201001234567', 'طلب تطبيق إدارة المخزون', 'vodafone', 'pending', 2500);

-- Insert Sample Order Item
INSERT INTO order_items (order_id, project_id, project_title, project_price) VALUES
(1, 1, 'تطبيق إدارة المخزون', 2500);

-- Insert Settings
INSERT INTO settings (setting_key, setting_value) VALUES
('site_name', 'Projexa'),
('site_email', 'info@projexa.com'),
('site_phone', '+20123456789'),
('site_description', 'منصة متكاملة للبيع والطلبات'),
('admin_password', 'admin123');

-- ===== Create Indexes for Performance =====
CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_project ON order_items(project_id);
CREATE INDEX idx_payments_order ON payments(order_id);
CREATE INDEX idx_payments_status ON payments(status);

-- ===== Verify Tables =====
SHOW TABLES;
SELECT COUNT(*) as total_projects FROM projects;
SELECT COUNT(*) as total_orders FROM orders;
SELECT COUNT(*) as total_users FROM users;

-- ===== End of Database Setup =====

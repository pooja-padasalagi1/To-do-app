-- Create Database
CREATE DATABASE IF NOT EXISTS Todo;
USE Todo;

-- Create Users Table
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Todos Table
CREATE TABLE IF NOT EXISTS todos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  text VARCHAR(500) NOT NULL,
  completed BOOLEAN DEFAULT FALSE,
  priority ENUM('low', 'medium', 'high') DEFAULT 'medium',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Create Indexes for better performance
CREATE INDEX idx_email ON users(email);
CREATE INDEX idx_user_id ON todos(user_id);

-- Insert Sample Data (Optional)
-- INSERT INTO users (name, email, password) VALUES ('John Doe', 'john@example.com', 'password123');
-- INSERT INTO todos (user_id, text, completed, priority) VALUES (1, 'Sample Todo', FALSE, 'high');

-- Display table structure
DESCRIBE users;
DESCRIBE todos;

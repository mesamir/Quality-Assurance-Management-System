USE qams_db;

-- Insert default admin user (password: admin123)
INSERT INTO users (username, email, password_hash, full_name, role) VALUES
('admin', 'admin@qams.com', '$2y$10$YourHashedPasswordHere', 'System Administrator', 'admin'),
('qa1', 'qa1@qams.com', '$2y$10$YourHashedPasswordHere', 'John Doe', 'qa_engineer'),
('dev1', 'dev1@qams.com', '$2y$10$YourHashedPasswordHere', 'Alex Smith', 'developer');

-- Insert sample project
INSERT INTO projects (name, description, start_date, end_date, status, created_by) VALUES
('E-commerce Platform', 'Online shopping platform with cart and payment', '2024-01-01', '2024-06-30', 'active', 1);

-- Insert project members
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES
(1, 1, 'Project Admin'),
(1, 2, 'Lead QA'),
(1, 3, 'Senior Developer');

-- Insert modules
INSERT INTO modules (project_id, name, description, created_by) VALUES
(1, 'Authentication', 'User login and registration', 1),
(1, 'Shopping Cart', 'Add/remove items from cart', 1),
(1, 'Payment Gateway', 'Process payments', 1);

-- Insert requirements
INSERT INTO requirements (module_id, title, description, type, priority, status, created_by) VALUES
(1, 'User Login', 'User should be able to login with valid credentials', 'functional', 'high', 'approved', 2),
(1, 'Password Reset', 'User should be able to reset forgotten password', 'functional', 'medium', 'approved', 2),
(2, 'Add to Cart', 'User can add items to shopping cart', 'functional', 'high', 'approved', 2);

-- Insert test cases
INSERT INTO test_cases (project_id, module_id, requirement_id, title, description, test_steps, expected_results, priority, type, status, created_by) VALUES
(1, 1, 1, 'TC-001: Valid Login', 'Test login with valid credentials', 
'["Navigate to login page", "Enter valid username", "Enter valid password", "Click login button"]',
'User should be redirected to dashboard', 'high', 'manual', 'approved', 2),
(1, 1, 1, 'TC-002: Invalid Login', 'Test login with invalid credentials',
'["Navigate to login page", "Enter invalid username", "Enter invalid password", "Click login button"]',
'Error message should be displayed', 'medium', 'manual', 'approved', 2);
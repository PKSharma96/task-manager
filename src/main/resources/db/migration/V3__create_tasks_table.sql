CREATE TABLE tasks (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    status VARCHAR(20),
    priority VARCHAR(20),
    due_date DATE,
    created_at DATETIME,
    updated_at DATETIME,
    assigned_to BIGINT,
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES users(id)
);


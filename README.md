# Setup Guide – Task Management REST API

This guide explains how to set up and run the Task Management REST API locally from scratch.

---

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Installation](#installation)
3. [Configuration](#configuration)
4. [Running the Application](#running-the-application)
5. [API Testing](#api-testing)
6. [Important Notes](#important-notes)

---

## Prerequisites

Ensure the following tools are installed on your system:

- **Java 17** or higher
- **Maven 3.6+**
- **MySQL 8.0+**
- **Git**

### Verify Installations

Run the following commands to verify:

\`\`\`bash
java -version
mvn -version
mysql --version
git --version
\`\`\`

---

## Installation

### 1. Clone the Repository

\`\`\`bash
git clone https://github.com/PKSharma96/task-manager.git
cd task-manager/taskmanager
\`\`\`

### 2. Set Up MySQL Database

#### Login to MySQL

\`\`\`bash
mysql -u root -p
\`\`\`

#### Create Database and User

\`\`\`sql
CREATE DATABASE taskdb;

CREATE USER 'taskuser'@'localhost' IDENTIFIED BY 'taskpass';
GRANT ALL PRIVILEGES ON taskdb.* TO 'taskuser'@'localhost';
FLUSH PRIVILEGES;

EXIT;
\`\`\`

---

## Configuration

### Update Application Properties

Edit the configuration file:

\`\`\`
src/main/resources/application.yaml
\`\`\`

Add or update the following configuration:

\`\`\`yaml
server:
  port: 8080

spring:
  datasource:
    url: jdbc:mysql://localhost:3306/taskdb
    username: taskuser
    password: taskpass
    driver-class-name: com.mysql.cj.jdbc.Driver

  jpa:
    hibernate:
      ddl-auto: validate
    show-sql: true
    properties:
      hibernate:
        format_sql: true

  flyway:
    enabled: true
    locations: classpath:db/migration

jwt:
  secret: myJwtSecretKey123456789
  expiration: 3600000
\`\`\`

---

## Running the Application

### Build the Project

\`\`\`bash
./mvnw clean install
\`\`\`

### Start the Application

\`\`\`bash
./mvnw spring-boot:run
\`\`\`

The application will start at:

\`\`\`
http://localhost:8080
\`\`\`

Flyway migrations will run automatically on startup.

### Stop the Application

Press `CTRL + C` in your terminal.

---

## API Testing

### Verify Application Health

**Endpoint:** `GET /api/health`

\`\`\`bash
curl http://localhost:8080/api/health
\`\`\`

**Expected Response:**

\`\`\`json
{
  "status": "UP"
}
\`\`\`

---

### API Endpoints

#### 1. Create a User

**Endpoint:** `POST /api/users`

**Request:**

\`\`\`json
{
  "name": "John Doe",
  "email": "john@example.com"
}
\`\`\`

#### 2. Login (Get JWT Token)

**Endpoint:** `POST /api/auth/login`

**Request:**

\`\`\`json
{
  "username": "admin",
  "password": "admin123"
}
\`\`\`

**Response:**

\`\`\`json
{
  "token": "<JWT_TOKEN>"
}
\`\`\`

Copy the token from the response.

#### 3. Access Secured APIs

**Authorization Header:**

\`\`\`
Authorization: Bearer <JWT_TOKEN>
\`\`\`

**Example: Create a Task**

**Endpoint:** `POST /api/tasks`

**Request:**

\`\`\`json
{
  "title": "Implement JWT",
  "description": "Secure task APIs",
  "status": "TODO",
  "priority": "HIGH"
}
\`\`\`

---

## Important Notes

- ✅ **User APIs** are publicly accessible (no authentication required)
- 🔒 **Task APIs** require JWT authentication
- 🔐 **Authentication** is stateless (JWT-based)
- 📋 **Exception Handling** provides proper HTTP status codes
- 🔄 **Flyway** automatically manages database migrations

---

## Troubleshooting

### Port Already in Use

If port 8080 is already in use, update `application.yaml`:

\`\`\`yaml
server:
  port: 8081
\`\`\`

### Database Connection Error

Verify MySQL is running and credentials in `application.yaml` are correct:

\`\`\`bash
mysql -u taskuser -p taskdb
\`\`\`

### Build Fails

Clean and rebuild:

\`\`\`bash
./mvnw clean install -DskipTests
\`\`\`

Postman Collection For API:
[TaskManager](https://alpha9-5586.postman.co/workspace/My-Workspace~711f73b4-b6b3-4d97-8b6f-de0644031a55/collection/37847440-72d2637b-6537-4b14-80ff-dcbc093473df?action=share&creator=37847440 "Task Manager")


---

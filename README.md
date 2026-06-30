# Task Manager API

Spring Boot REST API project.

## Run on Windows PowerShell

```powershell
cd "C:\Users\Sai Sumanth Suresh\Downloads\taskmanager"
.\mvnw.cmd spring-boot:run
```

The first run may download Maven automatically.

## Test API

Create task:

```http
POST http://localhost:8080/api/tasks
Content-Type: application/json
```

```json
{
  "title": "Learn Spring Boot",
  "description": "Build Task Manager API",
  "status": "PENDING",
  "dueDate": "2026-07-01"
}
```

Get all tasks:

```http
GET http://localhost:8080/api/tasks
```

H2 Console:

```text
http://localhost:8080/h2-console
```

JDBC URL:

```text
jdbc:h2:mem:taskdb
```

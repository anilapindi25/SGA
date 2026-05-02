# Doctor Department Management System

A full CRUD Spring Boot MVC web application for managing hospital departments and doctors.

## Tech Stack
- Java 17
- Spring Boot 3
- Spring MVC
- Spring Data JPA
- MySQL
- JSP, JSTL
- Bootstrap, Custom CSS
- JUnit 5, Mockito

## Database Configuration

The project includes a dedicated `database/` folder for SQL configuration and automation:

1. **`db-config.properties`**: Standalone configuration holding MySQL driver, credentials, and Hibernate properties. You can modify these values if your local MySQL setup requires different credentials.
   *(Note: The Spring Boot runtime configuration is still maintained separately in `src/main/resources/application.properties` to align with standard Spring Boot structures).*
   
2. **`hospital_db_setup.sql`**: A complete SQL script to initialize the database, tables, and seed data.

### How to run SQL setup manually

You can initialize the database natively via the MySQL CLI. Navigate to the `database` directory and run:

```bash
mysql -u root -p < hospital_db_setup.sql
```

Enter your password when prompted. The script will:
- Drop existing `hospital_db` and recreate it.
- Create `departments` and `doctors` tables with proper relationships.
- Insert 10 initial records for both entities.
- Verify inserted data via SELECT queries.

## Setup Instructions
1. Ensure MySQL is running on `localhost:3306`.
2. Ensure you have a root user with the password `yourpassword`.
3. If not, edit both the `src/main/resources/application.properties` and `database/db-config.properties` to match your MySQL credentials.
4. The database `hospital_db` will be created automatically by Spring Boot (`ddl-auto=update`) or you can run the SQL script as described above.

## Run Commands
```bash
mvn spring-boot:run
```

## Testing
```bash
mvn test
```

## Features
- Complete CRUD operations for Departments and Doctors.
- Custom Inner Join queries.
- Pre-populated sample data.
- Exception Handling (Resource Not Found, etc.).
- Responsive UI using Bootstrap and custom glassmorphism effects.

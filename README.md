# Student Management System

A full-stack Student Management System built with Spring Boot, MySQL, Docker, and Jenkins CI/CD pipeline.

## Tech Stack

- **Backend**: Spring Boot 3.2.5
- **Frontend**: Thymeleaf
- **Database**: MySQL 8.0
- **Build Tool**: Maven
- **Containerization**: Docker & Docker Compose
- **CI/CD**: Jenkins
- **Java Version**: 17

## Features

- Student CRUD operations (Create, Read, Update, Delete)
- RESTful API with Spring Boot
- Server-side rendering with Thymeleaf
- MySQL database integration with Spring Data JPA
- Bean validation for data integrity
- Dockerized application with multi-stage builds
- Automated CI/CD pipeline with Jenkins
- Health checks and monitoring

## Prerequisites

- Java 17 or higher
- Maven 3.9+
- Docker & Docker Compose
- Jenkins (for CI/CD)

## Getting Started

### Local Development

1. Clone the repository:
```bash
git clone <repository-url>
cd student-management
```

2. Build the application:
```bash
mvn clean install
```

3. Run the application:
```bash
mvn spring-boot:run
```

The application will be available at `http://localhost:8080`

### Docker Deployment

1. Start the application with Docker Compose:
```bash
docker-compose up -d
```

2. Access the application:
- Application: `http://localhost:8080`
- MySQL: `localhost:3307`

3. Stop the application:
```bash
docker-compose down
```

## Database Configuration

The application uses MySQL with the following default credentials:

- **Database**: `student_db`
- **Username**: `studentuser`
- **Password**: `studentpass`
- **Port**: 3307 (mapped from container's 3306)

## CI/CD Pipeline

The Jenkins pipeline automates the following stages:

1. **Checkout**: Pulls the latest code from the repository
2. **Build**: Compiles the application
3. **Test**: Runs unit tests and generates reports
4. **Package**: Creates the JAR file
5. **Docker Build**: Builds and tags the Docker image
6. **Deploy**: Deploys the application using Docker Compose

## Project Structure

```
student-management/
├── src/
│   ├── main/
│   │   ├── java/
│   │   └── resources/
│   └── test/
├── Dockerfile
├── docker-compose.yml
├── Jenkinsfile
├── pom.xml
└── README.md
```

## Docker Architecture

- **Multi-stage build**: Separates build and runtime environments for smaller image size
- **Non-root user**: Runs the application as a non-privileged user for security
- **Health checks**: Monitors application availability
- **Persistent storage**: MySQL data is stored in Docker volumes

## Testing

Run tests with Maven:
```bash
mvn test
```

The project uses H2 in-memory database for testing.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License.

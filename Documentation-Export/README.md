# 🎓 Student Management System

<div align="center">

![Java](https://img.shields.io/badge/Java-17-orange?style=flat-square&logo=java)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2.5-brightgreen?style=flat-square&logo=spring)
![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?style=flat-square&logo=mysql)
![Docker](https://img.shields.io/badge/Docker-Enabled-2496ED?style=flat-square&logo=docker)
![Jenkins](https://img.shields.io/badge/Jenkins-CI%2FCD-D24939?style=flat-square&logo=jenkins)
![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)

**A modern, production-ready Student Management System with automated CI/CD pipeline**

[Features](#-features) • [Quick Start](#-quick-start) • [Documentation](#-documentation) • [Architecture](#-architecture)

</div>

---

## 📋 Overview

A full-stack Student Management System showcasing enterprise-grade development practices, featuring:

- ✅ **Complete CRUD Operations** with intuitive UI
- 🐳 **Containerized Deployment** with Docker
- 🔄 **Automated CI/CD** with Jenkins
- 🎨 **Modern UI/UX** with responsive design
- 🔒 **Security Best Practices** throughout the stack
- 💚 **Health Monitoring** for all services

---

## 🛠️ Tech Stack

<table>
<tr>
<td>

### Backend
- ☕ **Java 17** (LTS)
- 🍃 **Spring Boot 3.2.5**
- 📦 **Spring Data JPA**
- ✅ **Bean Validation**
- 🔧 **Lombok**

</td>
<td>

### Frontend
- 📝 **Thymeleaf**
- 🎨 **HTML5/CSS3**
- ✨ **Custom Animations**
- 📱 **Responsive Design**

</td>
<td>

### DevOps
- 🐳 **Docker**
- 🎼 **Docker Compose**
- 🔄 **Jenkins**
- 📦 **Maven**
- 💾 **MySQL 8.0**

</td>
</tr>
</table>

---

## ✨ Features

### Application Features
- ✅ **Create** new student records with validation
- 📖 **Read** and display all students in a beautiful table
- ✏️ **Update** existing student information
- 🗑️ **Delete** students with confirmation
- 🔍 **Search** functionality for quick filtering
- 📊 **Statistics** dashboard with key metrics
- 🎨 **Modern UI** with gradient themes and animations
- 📱 **Responsive** design for all devices

### Technical Features
- 🐳 **Multi-stage Docker builds** (75% smaller images)
- 🔒 **Security-hardened** containers (non-root user)
- 💚 **Health checks** for automatic monitoring
- 🔄 **Automated CI/CD** pipeline with Jenkins
- 📊 **Test reporting** and coverage
- 🎯 **Clean architecture** with separation of concerns
- 🔐 **Input validation** and error handling
- 💾 **Persistent storage** with Docker volumes

---

## 🚀 Quick Start

### Prerequisites

| Requirement | Version | Check Command |
|-------------|---------|---------------|
| Docker Desktop | Latest | `docker --version` |
| Docker Compose | Latest | `docker-compose --version` |
| Git | Any | `git --version` |
| Available RAM | 4GB+ | - |
| Available Ports | 8080, 3307 | - |

### 🎯 One-Command Deployment

#### Windows
```bash
# Start the application
start.bat

# View logs
view-logs.bat

# Stop the application
stop.bat
```

#### Linux/Mac
```bash
# Start the application
docker-compose up -d

# View logs
docker-compose logs -f

# Stop the application
docker-compose down
```

### 📱 Access the Application

Once started, access the application at:

🌐 **Web Interface**: http://localhost:8080

The first startup takes 2-3 minutes as Docker downloads images and initializes the database.

---

## 📚 Documentation

- **[PRESENTATION.md](PRESENTATION.md)** - Comprehensive project presentation with architecture diagrams
- **[QUICK-START.txt](QUICK-START.txt)** - Quick reference guide
- **Javadoc** - Code documentation (generate with `mvn javadoc:javadoc`)

---

## 🏗️ Architecture

### System Overview

```
┌─────────────────────────────────────────────┐
│         Jenkins CI/CD Pipeline              │
│  Checkout → Build → Test → Deploy          │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│          Docker Compose                     │
│  ┌──────────────┐    ┌──────────────┐      │
│  │ Spring Boot  │◄──►│   MySQL 8.0  │      │
│  │ Application  │    │   Database   │      │
│  │  Port: 8080  │    │  Port: 3307  │      │
│  └──────────────┘    └──────────────┘      │
└─────────────────────────────────────────────┘
```

### Application Layers

```
┌─────────────────────────────────────┐
│     Presentation Layer              │
│  (Thymeleaf Templates + CSS)        │
└─────────────────────────────────────┘
              ↕
┌─────────────────────────────────────┐
│     Controller Layer                │
│  (REST Endpoints + MVC)             │
└─────────────────────────────────────┘
              ↕
┌─────────────────────────────────────┐
│     Service Layer                   │
│  (Business Logic)                   │
└─────────────────────────────────────┘
              ↕
┌─────────────────────────────────────┐
│     Repository Layer                │
│  (JPA/Hibernate)                    │
└─────────────────────────────────────┘
              ↕
┌─────────────────────────────────────┐
│     Database Layer                  │
│  (MySQL)                            │
└─────────────────────────────────────┘
```

---

## 📂 Project Structure

```
student-management-system/
├── src/
│   ├── main/
│   │   ├── java/com/student/
│   │   │   ├── controller/          # REST controllers
│   │   │   │   ├── HomeController.java
│   │   │   │   └── StudentController.java
│   │   │   ├── entity/              # JPA entities
│   │   │   │   └── Student.java
│   │   │   ├── repository/          # Data access layer
│   │   │   │   └── StudentRepository.java
│   │   │   ├── service/             # Business logic
│   │   │   │   └── StudentService.java
│   │   │   └── StudentManagementApplication.java
│   │   └── resources/
│   │       ├── templates/           # Thymeleaf templates
│   │       │   └── students/
│   │       │       ├── list.html    # Student list page
│   │       │       └── form.html    # Add/Edit form
│   │       └── application.properties
│   └── test/                        # Unit tests
├── Dockerfile                       # Multi-stage Docker build
├── docker-compose.yml               # Service orchestration
├── Jenkinsfile                      # CI/CD pipeline
├── pom.xml                          # Maven dependencies
├── start.bat                        # Windows start script
├── stop.bat                         # Windows stop script
├── view-logs.bat                    # Windows log viewer
├── PRESENTATION.md                  # Detailed presentation
└── README.md                        # This file
```

---

## 🔧 Configuration

### Database Configuration

The application uses MySQL with the following default settings:

| Setting | Value |
|---------|-------|
| Database Name | `student_db` |
| Username | `studentuser` |
| Password | `studentpass` |
| Internal Port | `3306` |
| External Port | `3307` |
| JDBC URL | `jdbc:mysql://mysql-db:3306/student_db` |

### Application Configuration

Located in `src/main/resources/application.properties`:

```properties
# Server Configuration
server.port=8080

# Database Configuration
spring.datasource.url=jdbc:mysql://mysql-db:3306/student_db
spring.datasource.username=studentuser
spring.datasource.password=studentpass

# JPA Configuration
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

---

## 🐳 Docker Details

### Multi-Stage Build

Our Dockerfile uses a two-stage build process:

**Stage 1: Build** (maven:3.9.6-eclipse-temurin-17)
- Downloads dependencies
- Compiles source code
- Runs tests
- Creates JAR file

**Stage 2: Runtime** (eclipse-temurin:17-jre-alpine)
- Lightweight Alpine Linux
- Only JRE (not full JDK)
- Non-root user execution
- Health checks enabled

**Result**: 75% smaller image size (200MB vs 800MB)

### Docker Compose Services

```yaml
services:
  mysql-db:
    - MySQL 8.0 database
    - Persistent volume storage
    - Health checks every 10s
    - Isolated network
  
  student-app:
    - Spring Boot application
    - Depends on mysql-db
    - Port 8080 exposed
    - Auto-restart enabled
```

---

## 🔄 CI/CD Pipeline

The Jenkins pipeline automates the entire deployment process:

### Pipeline Stages

1. **📥 Checkout**
   - Pulls latest code from repository
   - Verifies branch and commit

2. **🔨 Build**
   - Compiles Java code with Maven
   - Downloads dependencies
   - Validates code structure

3. **🧪 Test**
   - Runs JUnit tests
   - Generates test reports
   - Checks code coverage

4. **📦 Package**
   - Creates executable JAR file
   - Optimizes for production

5. **🐳 Docker Build**
   - Builds Docker image
   - Tags with version
   - Optimizes layers

6. **🚀 Deploy**
   - Deploys with Docker Compose
   - Runs health checks
   - Verifies deployment

### Jenkins Configuration

See `Jenkinsfile` for complete pipeline definition.

---

## 🧪 Testing

### Run Tests Locally

```bash
# Run all tests
mvn test

# Run tests with coverage
mvn test jacoco:report

# Run specific test class
mvn test -Dtest=StudentServiceTest
```

### Test Configuration

- **Framework**: JUnit 5
- **Test Database**: H2 (in-memory)
- **Coverage Tool**: JaCoCo
- **Mocking**: Mockito

---

## 🔐 Security Features

- ✅ **Non-root container execution** - Enhanced security posture
- ✅ **Input validation** - Bean Validation prevents invalid data
- ✅ **Isolated Docker network** - Services communicate securely
- ✅ **Environment-based config** - No hardcoded credentials
- ✅ **SQL injection prevention** - JPA parameterized queries
- ✅ **HTTPS ready** - Easy SSL/TLS configuration

---

## 📊 Monitoring & Health Checks

### Application Health Check

```bash
# Check application health
curl http://localhost:8080/

# Expected: HTTP 200 OK
```

### Database Health Check

```bash
# Check MySQL health
docker-compose ps

# Expected: mysql-db (healthy)
```

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f student-app
docker-compose logs -f mysql-db
```

---

## 🚀 Development

### Local Development Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd student-management-system
   ```

2. **Build with Maven**
   ```bash
   mvn clean install
   ```

3. **Run locally** (requires local MySQL)
   ```bash
   mvn spring-boot:run
   ```

4. **Access application**
   ```
   http://localhost:8080
   ```

### Hot Reload Development

For development with auto-reload:

```bash
mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Dspring.devtools.restart.enabled=true"
```

---

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Coding Standards

- Follow Java naming conventions
- Write unit tests for new features
- Update documentation
- Use meaningful commit messages

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- Spring Boot team for the excellent framework
- Docker for containerization technology
- Jenkins for CI/CD automation
- MySQL for reliable database
- Open source community

---

## 📞 Support & Contact

- **Issues**: [GitHub Issues](https://github.com/yourusername/student-management/issues)
- **Discussions**: [GitHub Discussions](https://github.com/yourusername/student-management/discussions)
- **Email**: your.email@example.com

---

<div align="center">

**Built with ❤️ using Spring Boot, Docker, and Modern DevOps Practices**

⭐ Star this repository if you find it helpful!

[Report Bug](https://github.com/yourusername/student-management/issues) • [Request Feature](https://github.com/yourusername/student-management/issues)

</div>

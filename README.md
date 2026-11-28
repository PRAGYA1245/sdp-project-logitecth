# 🚛 LogiFleet – Fleet Management System

LogiFleet is a **microservices-based fleet management system** designed to manage vehicles, trips, maintenance activities, authentication, and fleet operations through a centralized application.

The project follows a **Spring Boot microservices architecture**, where different business functionalities are developed and maintained as independent services. An API Gateway provides a single entry point to the backend services, while Eureka Server is used for service discovery.

---

## 📌 Project Overview

LogiFleet provides a centralized platform for managing fleet-related operations.

The system is divided into multiple independent services:

- 🔐 **Authentication Service** – Handles user authentication and authorization.
- 🚗 **Vehicle Service** – Manages vehicle information and fleet data.
- 🛣️ **Trip Service** – Manages trips and trip-related operations.
- 🔧 **Maintenance Service** – Handles vehicle maintenance records and activities.
- 🌐 **API Gateway** – Provides a single entry point for accessing backend services.
- 🔎 **Eureka Server** – Provides service discovery and communication between microservices.
- 💻 **Frontend** – Provides the user interface for interacting with the system.

---

## 🏗️ System Architecture

```text
                         ┌──────────────────────┐
                         │      Frontend        │
                         │   LogiFleet UI       │
                         └──────────┬───────────┘
                                    │
                                    ▼
                         ┌──────────────────────┐
                         │     API Gateway      │
                         │    Spring Cloud      │
                         └──────────┬───────────┘
                                    │
                 ┌──────────────────┼──────────────────┐
                 │                  │                  │
                 ▼                  ▼                  ▼
        ┌────────────────┐ ┌────────────────┐ ┌────────────────┐
        │ Auth Service   │ │ Vehicle Service│ │  Trip Service  │
        └────────────────┘ └────────────────┘ └────────────────┘
                 │                  │                  │
                 └──────────────────┼──────────────────┘
                                    │
                                    ▼
                         ┌──────────────────────┐
                         │ Maintenance Service  │
                         └──────────────────────┘

                         ┌──────────────────────┐
                         │   Eureka Server      │
                         │  Service Discovery   │
                         └──────────────────────┘
```

---

## ✨ Features

### 🔐 Authentication

- User authentication
- Secure access to application services
- Centralized authentication service
- Authentication handled independently from other business services

### 🚗 Vehicle Management

- Add and manage vehicles
- Maintain vehicle information
- Track fleet vehicles
- Access vehicle-related information through the API

### 🛣️ Trip Management

- Create and manage trips
- Maintain trip information
- Track fleet trips
- Connect trip operations with vehicle data

### 🔧 Maintenance Management

- Maintain vehicle maintenance records
- Track maintenance activities
- Manage vehicle servicing information
- Keep maintenance functionality independent as a separate microservice

### 🌐 API Gateway

The API Gateway acts as the single entry point for backend requests.

It provides:

- Centralized request routing
- Communication with backend microservices
- Simplified frontend-to-backend communication
- Separation between the frontend and individual services

### 🔎 Service Discovery

The Eureka Server allows microservices to register themselves and discover other services dynamically.

This avoids hard-coding service locations and makes the architecture easier to scale and maintain.

---

## 🧩 Microservices

| Service | Purpose |
|---|---|
| `eureka-server` | Service discovery and registration |
| `api-gateway` | Central entry point and request routing |
| `auth-service` | Authentication and authorization |
| `vehicle-service` | Vehicle and fleet management |
| `trip-service` | Trip management |
| `maintenance-service` | Vehicle maintenance management |
| `logifleet-frontend` | User interface |

---

## 🛠️ Technology Stack

### Backend

- Java
- Spring Boot
- Spring Cloud
- Spring Web
- Spring Data
- Spring Cloud Gateway
- Netflix Eureka

### Frontend

- Frontend application located in `logifleet-frontend`

### Architecture

- Microservices Architecture
- RESTful APIs
- Service Discovery
- API Gateway

### Development Tools

- Git
- GitHub
- Maven
- IntelliJ IDEA / Eclipse / VS Code

---

## 📁 Project Structure

```text
sdp/
│
├── api-gateway/
│   └── api-gateway/
│
├── auth-service/
│   └── auth-service/
│
├── eureka-server/
│   └── eureka-server/
│
├── maintenance-service/
│   └── maintenance-service/
│
├── trip-service/
│   └── trip-service/
│
├── vehicle-service/
│   └── vehicle-service/
│
├── logifleet-frontend/
│
└── PS040_TESTING_GUIDE.txt
```

The repository currently contains these major components as separate project directories.

---

## 🚀 Getting Started

### Prerequisites

Make sure the following are installed:

- Java JDK 17 or the Java version configured by the project
- Maven
- Git
- Node.js and npm if required by the frontend
- An IDE such as IntelliJ IDEA, Eclipse, or VS Code

---

## 📥 Clone the Repository

```bash
git clone https://github.com/git-shubham94/sdp.git
cd sdp
```

---

## ▶️ Running the Backend

Since the project uses multiple microservices, start the services in the following general order.

### 1. Start Eureka Server

Navigate to:

```bash
cd eureka-server/eureka-server
```

Run:

```bash
mvn spring-boot:run
```

Eureka Server provides service discovery for the other microservices.

---

### 2. Start Authentication Service

Navigate to:

```bash
cd auth-service/auth-service
```

Run:

```bash
mvn spring-boot:run
```

---

### 3. Start Vehicle Service

Navigate to:

```bash
cd vehicle-service/vehicle-service
```

Run:

```bash
mvn spring-boot:run
```

---

### 4. Start Trip Service

Navigate to:

```bash
cd trip-service/trip-service
```

Run:

```bash
mvn spring-boot:run
```

---

### 5. Start Maintenance Service

Navigate to:

```bash
cd maintenance-service/maintenance-service
```

Run:

```bash
mvn spring-boot:run
```

---

### 6. Start API Gateway

Navigate to:

```bash
cd api-gateway/api-gateway
```

Run:

```bash
mvn spring-boot:run
```

The API Gateway can then be used as the main backend entry point.

---

## 💻 Running the Frontend

Navigate to the frontend directory:

```bash
cd logifleet-frontend
```

Install the required dependencies:

```bash
npm install
```

Start the development server:

```bash
npm run dev
```

Open the URL shown in the terminal in your browser.

> **Note:** The exact frontend commands may depend on the frontend framework and configuration used in the project.

---

## 🔄 Application Flow

A typical request flows through the system as follows:

```text
User
  │
  ▼
Frontend
  │
  ▼
API Gateway
  │
  ├──────► Auth Service
  │
  ├──────► Vehicle Service
  │
  ├──────► Trip Service
  │
  └──────► Maintenance Service
                 │
                 ▼
             Database
```

Eureka Server handles service registration and discovery between the microservices.

---

## 🔒 Security

The authentication service is responsible for handling authentication and access control.

The architecture separates authentication from the business services so that security-related functionality can be managed independently.

---

## 🧪 Testing

Testing information and procedures are provided in:

```text
PS040_TESTING_GUIDE.txt
```

Refer to this file for the project's testing instructions and test scenarios.

---

## 📊 Advantages of the Architecture

### Scalability

Each service can be developed and scaled independently.

### Maintainability

Business functionality is separated into smaller services, making the codebase easier to maintain.

### Fault Isolation

A problem in one service does not necessarily require the entire application to be modified.

### Service Discovery

Eureka allows services to discover each other without requiring fixed service locations.

### Centralized Routing

The API Gateway provides a single entry point for frontend requests.

---

## 🔮 Future Enhancements

Possible future improvements include:

- Real-time vehicle tracking
- GPS integration
- Driver management
- Fleet analytics dashboard
- Fuel consumption monitoring
- Automated maintenance reminders
- Notification system
- Role-based access control
- Cloud deployment
- Containerization using Docker
- CI/CD pipeline integration

---

## 👥 Team / Contributors

**LogiFleet Development Team**

This project was developed as part of an academic Software Development Project (SDP).

---

## 📄 License

This project is developed for academic and educational purposes.

---

## 🔗 Repository

GitHub Repository:

https://github.com/git-shubham94/sdp

---

## ⭐ Conclusion

LogiFleet demonstrates how a traditional fleet management application can be designed using a **microservices architecture**.

By separating authentication, vehicle management, trip management, maintenance, service discovery, and API routing into independent components, the system provides a modular and scalable foundation for fleet management applications.

---

## ☁️ Deployment

The production-ready Docker, GitHub Actions, and Terraform deployment setup is
documented in [DEPLOYMENT.md](DEPLOYMENT.md). It deploys the React frontend,
API gateway, Eureka, four business services, and MySQL as a complete stack.

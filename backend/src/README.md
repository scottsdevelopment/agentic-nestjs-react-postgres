# Backend Project Structure

This document describes the organized folder structure of the NestJS backend application.

## 📁 Folder Structure

```
src/
├── app.controller.ts          # Main application controller
├── app.module.ts             # Root application module
├── app.service.ts            # Main application service
├── main.ts                   # Application entry point
├── config/                   # Configuration files
│   └── database.config.ts    # Database configuration
├── database/                 # Database related files
│   └── data-source.ts        # TypeORM datasource configuration
├── entities/                 # TypeORM entities
│   ├── index.ts             # Entity exports
│   └── user.entity.ts       # User entity
├── modules/                  # Feature modules
│   └── users/               # User module
│       ├── controllers/     # User controllers
│       │   └── user.controller.ts
│       ├── services/        # User services
│       │   └── user.service.ts
│       ├── dto/             # Data Transfer Objects
│       │   ├── create-user.dto.ts
│       │   ├── update-user.dto.ts
│       │   └── index.ts
│       ├── user.module.ts   # User module definition
│       └── index.ts         # Module exports
└── common/                   # Shared utilities (future use)
    ├── interfaces/          # TypeScript interfaces
    ├── decorators/          # Custom decorators
    ├── guards/              # Route guards
    └── pipes/               # Custom pipes
```

## 🏗️ Architecture Principles

### **Feature-Based Organization**
- Each feature (e.g., users) has its own module folder
- Controllers, services, and DTOs are grouped by feature
- Easy to scale and maintain as the application grows

### **Separation of Concerns**
- **Entities**: Database models and TypeORM decorators
- **DTOs**: Data validation and transformation
- **Services**: Business logic and data access
- **Controllers**: HTTP request/response handling
- **Config**: Environment-specific configurations

### **Scalability**
- New features can be added as new modules
- Common utilities are shared across modules
- Clear import paths with index files

## 📦 Key Features

- **TypeORM Integration**: Database entities and configuration
- **DTO Validation**: Request/response validation with class-validator
- **Modular Architecture**: Feature-based module organization
- **Type Safety**: Full TypeScript support throughout
- **Clean Imports**: Index files for clean import statements

## 🚀 Adding New Features

To add a new feature (e.g., "products"):

1. Create module folder: `modules/products/`
2. Add subfolders: `controllers/`, `services/`, `dto/`
3. Create entity: `entities/product.entity.ts`
4. Update module imports and exports
5. Add to main app module

This structure ensures maintainability, scalability, and follows NestJS best practices.

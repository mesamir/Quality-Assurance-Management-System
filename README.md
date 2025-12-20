# Quality Assurance Management System (QAMS)

**Project Type:** Web Application (Full-stack)  
**Frontend:** Angular 19  
**Backend:** PHP  
**Database:** MySQL  
**Version:** 1.0.0  
**Author:** Samir Adhikari  

---

## Table of Contents

1. [Project Overview](#project-overview)  
2. [Features](#features)  
3. [Technology Stack](#technology-stack)  
4. [Project Structure](#project-structure)  
5. [Setup Instructions](#setup-instructions)  
6. [Usage](#usage)  
7. [Contributing](#contributing)  
8. [License](#license)

---

## Project Overview

The **Quality Assurance Management System (QAMS)** is a web-based application designed to help organizations manage software testing efficiently.  
It allows users to manage projects, test cases, defects, and generate reports in a structured and role-based environment.

---

## Features

- User Authentication (Admin, Tester, Manager)  
- Project Management Dashboard  
- Test Case Management  
- Defect/Bug Tracking  
- Reports and Analytics  
- Role-based access control  

---

## Technology Stack

| Layer | Technology |
|-------|------------|
| Frontend | Angular 19 (Standalone Components, SCSS, Router, HttpClient) |
| Backend  | PHP |
| Database | MySQL |
| Development Tools | XAMPP, VSCode, Git, Node.js, npm |

---

## Project Structure

QAMS-Project/
├── backend/ # PHP backend
│ ├── api/ # API endpoints
│ ├── config/ # Database config, constants
│ ├── controllers/ # Request handling
│ ├── models/ # Database models
│ └── utils/ # Helper functions
├── frontend/
│ └── qams-frontend/ # Angular 19 SPA
├── database/
│ ├── schema/ # SQL table creation scripts
│ ├── seeds/ # Sample data
│ └── migrations/ # Migration scripts
├── documentation/ # Project docs, diagrams, reports
├── assets/ # Images, icons, static files
└── .gitignore

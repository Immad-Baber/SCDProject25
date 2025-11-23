# NodeVault: Dockerized Node.js Application with MongoDB

**Project Type:** Individual Project – Dockerizing and Deploying Applications
**CLO:** 5
**Date:** 2025

---

## **Objective**
The purpose of this project is to understand the challenges of deploying software due to environment inconsistencies and demonstrate how Docker and Docker Compose can solve these issues. Students also explore containerizing a Node.js backend and MongoDB database, adding features, and deploying in a simulated production environment.

---

## **Pre-requisites**
- Ubuntu Desktop or Server (WSL not allowed)
- Docker & Docker Compose installed
- Node.js (version 16 for host system, container uses Node 20)
- Git

---

## **Project Overview**

### **Part 1: Environment Inconsistency**
- The host server had Node.js v16 installed.
- Pulling the original Node.js backend code led to version conflicts when running natively.
- Errors encountered due to environment mismatches were resolved by using Docker containers.

---

### **Part 2: Solving with Docker**
- The application was containerized using Docker with Node.js v20.
- MongoDB container was used for database persistence.
- Docker image was built, tested locally, and pushed to Docker Hub:
- Image URL: `https://hub.docker.com/r/immadbaber/nodevault`

---

### **Part 3: Project Feature Enhancements**
The application was enhanced with the following features:

1. **Search Functionality**
 - Users can search records by ID or Name.
 - Search is case-insensitive.
 - Displays all matching records in the console.

2. **Sorting Capability**
 - Users can sort records by Name or Creation Date (Ascending/Descending).
 - Sorting only affects display order, not the underlying data.

3. **Export Vault Data**
 - Export all records to a formatted `export.txt` file in the project root.
 - Includes date, time, and total record count.

4. **Automatic Backup System**
 - Every change triggers a backup stored in `/backups`.
 - Backup filenames include timestamp for easy tracking.

5. **Vault Statistics**
 - Displays: total records, last modification date, longest name, earliest & latest creation dates.

6. **MongoDB Integration**
 - Replaced in-memory database with MongoDB.
 - Connection string is stored securely in a `.env` file.

---

### **Part 4: Containerization**
- Dockerfile created for the backend.
- Docker images were built and tested locally with MongoDB container.
- Verified container logs and processes running successfully.

---

### **Part 5: Manual Deployment**
- Created private Docker network to isolate containers. 
- Configured volumes for MongoDB persistence. 
- Demonstrated data persistence after container removal and restart. 

---

### **Part 6: Simplifying with Docker Compose**
- Docker Compose file orchestrates backend and MongoDB. 
- Supports environment variables via `.env`. 
- Single command `docker-compose up --build` launches all services. 

---

### **Project Structure**
SCDProject25/
├── app.js
├── main.js
├── db/
├── Dockerfile
├── docker-compose.yml
├── .env.example
├── package.json
├── package-lock.json
├── backups/
├── export.txt
└── README.md


### **Setup Instructions**
1. Clone the repository:

 git clone https://github.com/Immad-baber/SCDProject25.git
 
 cd SCDProject25

2. Install dependencies:
 npm install

3. Set up .env file (copy from .env.example):
 cp .env.example .env

4. Build and run containers:
 docker compose build --no-cache
 docker compose up # Connected to MongoDB



### **Key Takeways**
- Docker solves environment inconsistencies.
- Docker Compose simplifies multi-container deployments.
- MongoDB integration adds persistent storage.
- Automated backups and export functionality enhance data reliability.




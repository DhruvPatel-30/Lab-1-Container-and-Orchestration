# Lab 1 – Docker & Docker Compose

## Part A – Multiple Services Setup (MySQL + phpMyAdmin)

**Steps:**
1. Created `partA-docker-compose.yml` with:
   - MySQL database (port 3306)
   - phpMyAdmin (port 8081)
   - Environment variables for database credentials
2. Verified phpMyAdmin connects to MySQL using the internal Docker network.

## Part B – Persistent Data

**Steps:**
1. Added a named volume for MySQL data in `docker-compose.yml`.
2. Tested by restarting containers (`docker-compose down` & `up`) and confirmed data persisted.

## Part C – Application with Dependencies (PostgreSQL + pgAdmin)

**Steps:**
1. Created `partC-docker-compose.yml` with:
   - PostgreSQL database
   - pgAdmin4 GUI
   - Environment variables for PostgreSQL
   - `depends_on` with healthcheck to ensure pgAdmin starts after DB is healthy
2. Added server in pgAdmin:
   - Name: `PostgresLocal`
   - Host: `postgres`
   - Username: `user1`
   - Password: `pass123`
   - Verified `testdb` database is visible

   ## Part D – Scaling & Multi-Stage Build

### MySQL Scaling

**Steps:**
1. Created `partD-mysql-compose.yml` with `replicas: 3` for MySQL service.
2. Used Docker Swarm and overlay network to enable scaling.
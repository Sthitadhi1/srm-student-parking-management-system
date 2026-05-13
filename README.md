# SRM Student Parking Management System

A Java Spring Boot backend with SQL scripts for managing student parking at SRM. The project is structured so it can be uploaded directly to GitHub.

## Tech Stack

- Java 17
- Spring Boot 3
- Spring Web
- Spring Data JPA
- MySQL
- SQL schema and seed scripts
- Maven

## Features

- Register SRM students
- Register student vehicles
- Create and view parking slots
- Filter available slots by vehicle type
- Issue parking passes
- Cancel parking passes
- Record vehicle check-in and check-out
- Validate duplicate student, email, vehicle, pass, and slot assignments

## Project Structure

```text
srm-student-parking-management-system/
|-- database/
|   |-- schema.sql
|   `-- seed.sql
|-- src/main/java/com/srm/parking/
|   |-- controller/
|   |-- dto/
|   |-- entity/
|   |-- exception/
|   |-- repository/
|   |-- service/
|   `-- SrmParkingApplication.java
|-- src/main/resources/application.properties
|-- pom.xml
`-- README.md
```

## Database Setup

1. Open MySQL.
2. Run the schema script:

```sql
SOURCE database/schema.sql;
```

3. Optional: add sample data:

```sql
SOURCE database/seed.sql;
```

4. Update `src/main/resources/application.properties` with your MySQL password:

```properties
spring.datasource.username=root
spring.datasource.password=your_mysql_password
```

## Run the Backend

```bash
mvn spring-boot:run
```

The API runs at:

```text
http://localhost:8080
```

## API Endpoints

### Students

```http
GET /api/students
GET /api/students/{id}
POST /api/students
```

Example request:

```json
{
  "registrationNumber": "RA2311003010004",
  "name": "Priya Raman",
  "email": "priya.raman@srmist.edu.in",
  "phone": "9876543213",
  "department": "CSE",
  "yearOfStudy": 2
}
```

### Vehicles

```http
GET /api/vehicles
GET /api/vehicles?studentId=1
GET /api/vehicles/{id}
POST /api/vehicles
```

Example request:

```json
{
  "registrationPlate": "TN12GH3456",
  "vehicleType": "TWO_WHEELER",
  "model": "TVS Ntorq",
  "color": "Red",
  "studentId": 1
}
```

### Parking Slots

```http
GET /api/slots
GET /api/slots/available
GET /api/slots/available?vehicleType=TWO_WHEELER
GET /api/slots/{id}
POST /api/slots
```

Example request:

```json
{
  "slotCode": "A-TW-003",
  "zoneName": "Main Gate Two Wheeler Zone",
  "vehicleType": "TWO_WHEELER",
  "status": "AVAILABLE"
}
```

### Parking Passes

```http
GET /api/passes
GET /api/passes?activeOnly=true
POST /api/passes
PATCH /api/passes/{id}/cancel
```

Example request:

```json
{
  "vehicleId": 1,
  "slotId": 1,
  "validFrom": "2026-05-13",
  "validTo": "2026-12-31"
}
```

### Parking Logs

```http
GET /api/parking-logs
POST /api/parking-logs/check-in
POST /api/parking-logs/check-out
```

Example request:

```json
{
  "vehicleId": 1
}
```

## GitHub Upload

From this folder:

```bash
git init
git add .
git commit -m "Initial SRM student parking management system"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
git push -u origin main
```

## Notes

- Use `TWO_WHEELER` or `FOUR_WHEELER` for vehicle type values.
- Use `AVAILABLE`, `OCCUPIED`, or `MAINTENANCE` for slot status values.
- Use `ACTIVE`, `EXPIRED`, or `CANCELLED` for pass status values.

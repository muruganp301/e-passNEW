# 🎯 SQL Database Integration - Visual Guide

## System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                      BROWSER (Client)                           │
│  HTML + CSS + JavaScript                                        │
│  (Frontend Pages: admin-login.html, manage-passes.html, etc.)   │
└────────────────────────────┬────────────────────────────────────┘
                             │ HTTP Requests/Responses
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                    API SERVICE (js/api-service.js)              │
│  JavaScript Class for API Communication                         │
│  ApiService.getPasses()                                         │
│  ApiService.createPass()                                        │
│  ApiService.approvePass()                                       │
│  ApiService.login()                                             │
└────────────────────────────┬────────────────────────────────────┘
                             │ JSON Over HTTP
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                    EXPRESS.JS SERVER (server.js)                │
│  Port: 3000                                                     │
│                                                                 │
│  ┌────────────────────────────────────────────────────────┐   │
│  │  API Routes                                            │   │
│  │  /api/passes       ─► api/passes.js (CRUD)           │   │
│  │  /api/categories   ─► api/categories.js (CRUD)       │   │
│  │  /api/auth         ─► api/auth.js (Login/Register)   │   │
│  └────────────────────────────────────────────────────────┘   │
└────────────────────────────┬────────────────────────────────────┘
                             │ SQL Queries
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│              DATABASE LAYER (database/db-config.js)             │
│  SQLite Driver (sqlite3 npm package)                            │
│  Connection Pool & Query Execution                              │
└────────────────────────────┬────────────────────────────────────┘
                             │ File I/O
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                 SQLite DATABASE (database/epass.db)             │
│                                                                 │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐         │
│  │  categories  │  │    passes    │  │ admin_users  │         │
│  │   Table      │  │    Table     │  │    Table     │         │
│  └──────────────┘  └──────────────┘  └──────────────┘         │
│  ┌──────────────────────┐                                      │
│  │ verification_logs    │                                      │
│  │      Table           │                                      │
│  └──────────────────────┘                                      │
└─────────────────────────────────────────────────────────────────┘
```

---

## Data Flow Diagram

### Creating a New Pass

```
User (Browser)
    │
    ├─ Fills form with pass details
    │
    └─► Submit Form
        │
        ▼
    API Service (api-service.js)
        │
        ├─ Gathers form data
        │
        └─► POST /api/passes
            │
            ▼
        Express Server (server.js)
            │
            ├─ Receives request
            ├─ Validates data
            │
            └─► routes/passes.js
                │
                ├─ Generates Pass Number (PASS20260XXXXX)
                ├─ Prepares SQL INSERT
                │
                └─► Database (epass.db)
                    │
                    ├─ INSERT INTO passes
                    ├─ Auto-timestamp (createdAt)
                    ├─ Set Status = 'Pending'
                    │
                    └─► Return Success & Pass ID
                        │
                        ▼
                    Express Server
                        │
                        └─► Return JSON Response
                            │
                            ▼
                        API Service
                            │
                            └─► Update UI
                                │
                                ▼
                            User Sees Confirmation
```

### Approving a Pass

```
Admin Login
    │
    ├─ Username: admin
    ├─ Password: admin123
    │
    └─► POST /api/auth/login
        │
        ▼
    Database (admin_users table)
        │
        ├─ Find user record
        ├─ Verify password
        │
        └─► Success ─► Store token in localStorage
            │
            ▼
        Redirect to Dashboard
            │
            ▼
        GET /api/passes
            │
            ├─ Fetch all passes from database
            │
            └─► Display in table
                │
                ▼
            Admin clicks "Approve"
                │
                └─► PUT /api/passes/:id/approve
                    │
                    ▼
                UPDATE passes SET status = 'Approved'
                    │
                    ├─ Update database
                    ├─ Set updatedAt timestamp
                    │
                    └─► Return Success
                        │
                        ▼
                    UI refreshes
                        │
                        ▼
                    Admin sees "Approved" status
```

---

## File Dependency Tree

```
server.js (Main Server)
    │
    ├─► package.json (Dependencies)
    │
    ├─► api/
    │   ├─ passes.js
    │   ├─ categories.js
    │   └─ auth.js
    │
    ├─► database/
    │   ├─ db-config.js (Database Connection)
    │   └─ epass.db (SQLite Database File)
    │
    └─► (Static Files - HTML pages)

Frontend Pages (*.html)
    │
    └─► js/
        └─ api-service.js (API Communication)
            │
            └─► Calls Express API Endpoints
                │
                └─► Database
```

---

## Request/Response Flow

### GET /api/passes Example

```
REQUEST:
┌─────────────────────────────────────┐
│ GET /api/passes?status=Pending      │
│ Host: localhost:3000                │
│ Content-Type: application/json      │
└─────────────────────────────────────┘
         │
         ▼
    Express Router
         │
    ▼────────────────────┐
    Receive request      │
    Parse parameters     │
    │                    │
    └─► passes.js        │
        │                │
        ├─ Query database
        │ SELECT * FROM passes
        │ WHERE status = 'Pending'
        │
        └─► Database Executes Query
            │
            ▼
        Returns rows:
        [
          {id: 1, passNumber: "PASS20260001", ...},
          {id: 2, passNumber: "PASS20260002", ...},
          ...
        ]
         │
         ▼

RESPONSE:
┌─────────────────────────────────────┐
│ HTTP/1.1 200 OK                     │
│ Content-Type: application/json      │
│                                     │
│ [                                   │
│   {                                 │
│     "id": 1,                        │
│     "passNumber": "PASS20260001",    │
│     "category": "Medical",          │
│     "status": "Pending",            │
│     ...                             │
│   },                                │
│   ...                               │
│ ]                                   │
└─────────────────────────────────────┘
         │
         ▼
    JavaScript Receives JSON
         │
         ▼
    Update Frontend UI
         │
         ▼
    User Sees Pass List
```

---

## Database Schema Visualization

```
┌──────────────────────────────────────┐
│           CATEGORIES TABLE           │
├──────────────────────────────────────┤
│ id (PK)  │ name    │ description     │
├──────────────────────────────────────┤
│ 1        │ Medical │ For emergency   │
│ 2        │ Essential │ Gov services  │
│ 3        │ Goods   │ Transportation  │
└──────────────────────────────────────┘
           ▲
           │ Foreign Key
           │
┌──────────────────────────────────────────────────────┐
│                PASSES TABLE                          │
├──────────────────────────────────────────────────────┤
│ id │ passNumber │ category(FK) │ fullName │ status   │
├──────────────────────────────────────────────────────┤
│ 1  │ PASS... │ Medical   │ John Doe   │ Pending  │
│ 2  │ PASS... │ Essential │ Jane Smith │ Approved │
│ 3  │ PASS... │ Goods     │ Bob Jones  │ Rejected │
└──────────────────────────────────────────────────────┘
           │
           │ passNumber (FK)
           │
┌──────────────────────────────────────────────────────┐
│         VERIFICATION_LOGS TABLE                      │
├──────────────────────────────────────────────────────┤
│ id │ passNumber(FK) │ verificationStatus │ verifiedAt │
├──────────────────────────────────────────────────────┤
│ 1  │ PASS...        │ Valid              │ 2026-01-28 │
└──────────────────────────────────────────────────────┘

┌──────────────────────────────────────┐
│         ADMIN_USERS TABLE            │
├──────────────────────────────────────┤
│ id (PK) │ username │ password         │
├──────────────────────────────────────┤
│ 1       │ admin    │ admin123         │
└──────────────────────────────────────┘
```

---

## API Endpoint Tree

```
/api
├─ /health (GET)
│   └─ Returns API status
│
├─ /passes
│   ├─ (GET) List all passes
│   │
│   ├─ (POST) Create new pass
│   │   └─ Returns: {id, passNumber, message}
│   │
│   ├─ /:id
│   │   ├─ (GET) Get pass details
│   │   ├─ (PUT) Update pass
│   │   └─ (DELETE) Delete pass
│   │
│   ├─ /:id/approve (PUT)
│   │   └─ Approve pass, set status to 'Approved'
│   │
│   ├─ /:id/reject (PUT)
│   │   └─ Reject pass, set status to 'Rejected'
│   │
│   ├─ /verify/:passNumber (GET)
│   │   └─ Verify if pass exists and is valid
│   │
│   └─ /stats/summary (GET)
│       └─ Return count by status
│
├─ /categories
│   ├─ (GET) List all categories
│   ├─ (POST) Create category
│   │
│   ├─ /:id
│   │   ├─ (GET) Get category
│   │   ├─ (PUT) Update category
│   │   └─ (DELETE) Delete category
│
└─ /auth
    ├─ /login (POST)
    │   ├─ Input: {username, password}
    │   └─ Output: {success, user, token}
    │
    └─ /register (POST)
        ├─ Input: {username, password, email}
        └─ Output: {id, username, email}
```

---

## Request Status Codes

```
200 OK          ✓ Request successful
201 Created     ✓ Resource created
400 Bad Request ✗ Invalid data
401 Unauthorized ✗ Auth failed
404 Not Found   ✗ Resource not found
500 Server Error ✗ Server issue
```

---

## Component Communication

```
┌─ PRESENTATION LAYER ──┐
│                        │
│  *.html Pages         │
│  Bootstrap UI         │
│  CSS Styling          │
│                        │
└────────────┬───────────┘
             │
            ▼
┌─ API SERVICE LAYER ──┐
│                       │
│ api-service.js       │
│ ApiService class     │
│ Fetch requests       │
│ Error handling       │
│                       │
└────────────┬──────────┘
             │
            ▼
┌─ NETWORK LAYER ──────┐
│                       │
│ HTTP/REST            │
│ JSON format          │
│ CORS enabled         │
│                       │
└────────────┬──────────┘
             │
            ▼
┌─ APPLICATION LAYER ──┐
│                       │
│ server.js            │
│ Express.js           │
│ Route handlers       │
│ Request processing   │
│                       │
└────────────┬──────────┘
             │
            ▼
┌─ DATA ACCESS LAYER ──┐
│                       │
│ api/passes.js        │
│ api/categories.js    │
│ api/auth.js          │
│ Database queries     │
│                       │
└────────────┬──────────┘
             │
            ▼
┌─ DATABASE LAYER ─────┐
│                       │
│ db-config.js         │
│ SQLite Connection    │
│ Query execution      │
│                       │
└────────────┬──────────┘
             │
            ▼
┌─ STORAGE LAYER ──────┐
│                       │
│ epass.db             │
│ SQLite File          │
│ Data Persistence     │
│                       │
└───────────────────────┘
```

---

## Setup Process Flow

```
START
  │
  ├─ Check Node.js installed
  │
  ├─ npm install
  │  │
  │  ├─ Download express
  │  ├─ Download sqlite3
  │  ├─ Download cors
  │  └─ Download body-parser
  │
  ├─ npm start
  │  │
  │  ├─ Start Express server on port 3000
  │  │
  │  ├─ Load db-config.js
  │  │  │
  │  │  ├─ Open database/epass.db
  │  │  │
  │  │  ├─ Create tables if not exist:
  │  │  │  ├─ categories
  │  │  │  ├─ passes
  │  │  │  ├─ admin_users
  │  │  │  └─ verification_logs
  │  │  │
  │  │  ├─ Seed default data:
  │  │  │  ├─ 5 categories
  │  │  │  └─ 1 admin user (admin/admin123)
  │  │  │
  │  │  └─ Database ready
  │  │
  │  ├─ Register API routes
  │  │  ├─ /api/passes
  │  │  ├─ /api/categories
  │  │  └─ /api/auth
  │  │
  │  └─ Server running on http://localhost:3000
  │
  └─ READY TO USE
     │
     ├─ Open browser
     ├─ Navigate to http://localhost:3000
     ├─ Login with admin/admin123
     └─ Start managing passes!
```

---

## Performance Flow

```
Browser Request
    │
    ├─ Compression (optional)
    │
    ├─ Request Routing
    │
    ├─ Middleware Processing
    │
    ├─ Database Query
    │  ├─ Check Indexes
    │  ├─ Execute Query
    │  └─ Return Results
    │
    ├─ Response Formatting
    │
    ├─ Compression (optional)
    │
    └─ Return to Client

Response Time: ~10-50ms typical
```

---

This visual guide helps understand how all the components work together to create a complete E-Pass Management System with SQL database support!

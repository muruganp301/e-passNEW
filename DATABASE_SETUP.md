# E-Pass Management System - SQL Database Setup

## Database Schema

### Tables

#### 1. categories
```sql
CREATE TABLE categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    description TEXT,
    createdAt DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

#### 2. passes
```sql
CREATE TABLE passes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    passNumber TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL,
    fullName TEXT NOT NULL,
    contactNumber TEXT NOT NULL,
    email TEXT,
    identityType TEXT,
    idNumber TEXT,
    fromAddress TEXT NOT NULL,
    toAddress TEXT NOT NULL,
    purpose TEXT,
    passFromDate DATE NOT NULL,
    passToDate DATE NOT NULL,
    postingDate DATE NOT NULL,
    status TEXT DEFAULT 'Pending',
    createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category) REFERENCES categories(name)
);
```

#### 3. admin_users
```sql
CREATE TABLE admin_users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    email TEXT,
    createdAt DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

#### 4. verification_logs
```sql
CREATE TABLE verification_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    passNumber TEXT NOT NULL,
    verificationStatus TEXT,
    verifiedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    verifiedBy TEXT,
    FOREIGN KEY (passNumber) REFERENCES passes(passNumber)
);
```

## Installation & Setup

### 1. Prerequisites
- Node.js (v14 or higher)
- npm

### 2. Install Dependencies
```bash
cd "e:\e pass"
npm install
```

### 3. Run the Server
```bash
npm start
```

The server will start on `http://localhost:3000`

### 4. Database Location
SQLite database file is created at: `database/epass.db`

## API Endpoints

### Categories
- `GET /api/categories` - Get all categories
- `GET /api/categories/:id` - Get category by ID
- `POST /api/categories` - Create new category
- `PUT /api/categories/:id` - Update category
- `DELETE /api/categories/:id` - Delete category

### Passes
- `GET /api/passes` - Get all passes (with filters)
- `GET /api/passes/:id` - Get pass by ID
- `GET /api/passes/verify/:passNumber` - Verify pass by number
- `POST /api/passes` - Create new pass
- `PUT /api/passes/:id` - Update pass
- `PUT /api/passes/:id/approve` - Approve pass
- `PUT /api/passes/:id/reject` - Reject pass
- `DELETE /api/passes/:id` - Delete pass
- `GET /api/passes/stats/summary` - Get pass statistics

### Authentication
- `POST /api/auth/login` - Admin login
- `POST /api/auth/register` - Register new admin

## Default Admin User
- Username: `admin`
- Password: `admin123`
- Email: `admin@epass.com`

## Sample Data
The database automatically seeds with:
- 5 default pass categories
- 1 default admin user

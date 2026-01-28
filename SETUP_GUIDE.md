# SQL Database Integration - Setup & Usage Guide

## Overview
Your E-Pass Management System now includes:
- ✅ SQLite database with 4 main tables
- ✅ Node.js/Express backend API
- ✅ RESTful API endpoints for all operations
- ✅ Database migrations and seeding
- ✅ Admin authentication

## Quick Start

### Step 1: Install Node.js Dependencies
```bash
cd "e:\e pass"
npm install
```

This will install:
- `express` - Web server framework
- `sqlite3` - Database driver
- `cors` - Cross-origin requests
- `body-parser` - Request parsing

### Step 2: Start the Server
```bash
npm start
```

Expected output:
```
E-Pass Management System running on http://localhost:3000
Database: Connected to SQLite
Database tables created/verified
Sample categories added
Default admin user created
```

### Step 3: Verify Setup
Open your browser and go to:
- Frontend: `http://localhost:3000`
- API Health: `http://localhost:3000/api/health`

## Database Structure

### 1. Categories Table
Stores pass categories (Medical, Essential Services, etc.)

```
id (Primary Key) | name | description | createdAt
```

### 2. Passes Table  
Main table for pass applications and management

```
id | passNumber | category | fullName | contactNumber | email | identityType | idNumber | 
fromAddress | toAddress | purpose | passFromDate | passToDate | postingDate | status | 
createdAt | updatedAt
```

**Status Values:** Pending, Approved, Rejected

### 3. Admin Users Table
Stores admin login credentials

```
id | username | password | email | createdAt
```

### 4. Verification Logs Table
Tracks pass verification history

```
id | passNumber | verificationStatus | verifiedAt | verifiedBy
```

## API Endpoints Reference

### Passes Management
```
GET    /api/passes                    - List all passes (supports filters)
GET    /api/passes/:id                - Get pass by ID
GET    /api/passes/verify/:passNumber - Verify pass by number
POST   /api/passes                    - Create new pass
PUT    /api/passes/:id                - Update pass
PUT    /api/passes/:id/approve        - Approve pass
PUT    /api/passes/:id/reject         - Reject pass
DELETE /api/passes/:id                - Delete pass
```

### Categories Management
```
GET    /api/categories        - Get all categories
GET    /api/categories/:id    - Get category by ID
POST   /api/categories        - Create category
PUT    /api/categories/:id    - Update category
DELETE /api/categories/:id    - Delete category
```

### Authentication
```
POST   /api/auth/login        - Admin login
POST   /api/auth/register     - Register new admin
```

### Statistics
```
GET    /api/passes/stats/summary - Get pass statistics by status
```

## Sample API Requests

### Create a Pass
```bash
curl -X POST http://localhost:3000/api/passes \
  -H "Content-Type: application/json" \
  -d '{
    "category": "Medical Emergency",
    "fullName": "John Doe",
    "contactNumber": "9876543210",
    "email": "john@example.com",
    "identityType": "Aadhar Card",
    "idNumber": "1234-5678-9012",
    "fromAddress": "123 Main St",
    "toAddress": "Hospital St",
    "purpose": "Medical checkup",
    "passFromDate": "2026-01-28",
    "passToDate": "2026-01-28"
  }'
```

### Verify Pass
```bash
curl http://localhost:3000/api/passes/verify/PASS20260001
```

### Approve Pass
```bash
curl -X PUT http://localhost:3000/api/passes/1/approve
```

### Get Passes with Filters
```bash
curl "http://localhost:3000/api/passes?status=Pending&category=Medical%20Emergency"
```

## Default Admin Credentials
```
Username: admin
Password: admin123
Email: admin@epass.com
```

⚠️ **Important**: Change these credentials in production!

## Frontend Integration

The frontend uses `js/api-service.js` to communicate with the backend. This service class provides methods for:

```javascript
// Get all passes
await ApiService.getPasses();

// Create new pass
await ApiService.createPass(passData);

// Approve pass
await ApiService.approvePass(passId);

// Login
await ApiService.login(username, password);

// And more...
```

## Database File Location
```
database/epass.db
```

This is a SQLite database file. You can view it using:
- DB Browser for SQLite
- SQLite command line tools
- Any SQLite viewer

## Troubleshooting

### Server won't start
- Check if port 3000 is in use: `netstat -ano | findstr :3000`
- Make sure Node.js is installed: `node --version`
- Install dependencies: `npm install`

### Database errors
- Delete `database/epass.db` and restart server to recreate
- Check file permissions in the database folder

### API calls fail
- Ensure server is running on http://localhost:3000
- Check browser console for CORS errors
- Verify API_BASE_URL in `js/api-service.js` matches your server

### Login issues
- Use default credentials: admin / admin123
- Check `admin_users` table in database
- Review server logs for SQL errors

## Data Backup & Export

### Backup Database
```bash
# Windows
copy database\epass.db database\epass.db.backup
```

### Export to CSV
Use any SQLite tool or the database UI to export tables.

## Next Steps

1. **Change admin password** for security
2. **Customize categories** for your use case
3. **Add input validation** on frontend forms
4. **Implement JWT tokens** for better authentication
5. **Add email notifications** for pass approvals
6. **Create reporting dashboards** for analytics

## Support

For issues or questions about the database setup, check:
- Server logs (npm start output)
- Browser developer console (F12)
- `database/epass.db` integrity

---

**Database Setup Date:** January 28, 2026
**Version:** 1.0.0

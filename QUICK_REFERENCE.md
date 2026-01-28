# 📋 Quick Reference Card - SQL Database Integration

## 🚀 Start Server
```bash
cd "e:\e pass"
npm install     # First time only
npm start
```

## 🌐 Access Points
- **Frontend:** http://localhost:3000
- **Admin Login:** http://localhost:3000/admin-login.html
- **API Health:** http://localhost:3000/api/health

## 🔐 Default Login
| Field | Value |
|-------|-------|
| Username | `admin` |
| Password | `admin123` |

## 📂 Key Files
| File | Purpose |
|------|---------|
| `server.js` | Express server |
| `api/passes.js` | Pass API |
| `api/categories.js` | Category API |
| `api/auth.js` | Auth API |
| `database/epass.db` | SQLite database |
| `js/api-service.js` | API client |

## 🔌 API Endpoints Quick Reference

### Passes
```
GET    /api/passes              # List passes
POST   /api/passes              # Create pass
GET    /api/passes/:id          # Get pass
PUT    /api/passes/:id          # Update pass
PUT    /api/passes/:id/approve  # Approve
PUT    /api/passes/:id/reject   # Reject
DELETE /api/passes/:id          # Delete
GET    /api/passes/verify/:num  # Verify pass
```

### Categories
```
GET    /api/categories          # List
POST   /api/categories          # Create
GET    /api/categories/:id      # Get
PUT    /api/categories/:id      # Update
DELETE /api/categories/:id      # Delete
```

### Auth
```
POST   /api/auth/login          # Login
POST   /api/auth/register       # Register
```

## 📊 Database Tables
| Table | Purpose |
|-------|---------|
| categories | Pass types |
| passes | Pass data |
| admin_users | Admin accounts |
| verification_logs | Pass verification |

## 💻 JavaScript Usage

### Get Passes
```javascript
const passes = await ApiService.getPasses();
```

### Create Pass
```javascript
await ApiService.createPass({
    category: 'Medical Emergency',
    fullName: 'John Doe',
    contactNumber: '9876543210',
    email: 'john@example.com',
    fromAddress: '123 Main St',
    toAddress: 'Hospital',
    purpose: 'Medical checkup',
    passFromDate: '2026-01-28',
    passToDate: '2026-01-28'
});
```

### Approve Pass
```javascript
await ApiService.approvePass(passId);
```

### Login
```javascript
const result = await ApiService.login('admin', 'admin123');
```

## 📝 Pass Status Values
- `Pending` - New application
- `Approved` - Pass approved
- `Rejected` - Application rejected

## 🗄️ Default Categories
1. Medical Emergency
2. Essential Services
3. Goods Transport
4. Media
5. Banking

## 🐛 Troubleshooting

| Problem | Solution |
|---------|----------|
| Server won't start | `npm install` then `npm start` |
| Port in use | Change PORT in `.env` |
| Database error | Delete `database/epass.db`, restart |
| Login fails | Use admin/admin123 |
| API 404 | Check server running on :3000 |

## 📚 Documentation Files
- `README.md` - Main guide
- `SETUP_GUIDE.md` - Detailed setup
- `SETUP_CHECKLIST.md` - Implementation checklist
- `ARCHITECTURE_GUIDE.md` - System design
- `database/COMMON_QUERIES.sql` - SQL examples

## 🔍 Common SQL Queries

### Get pending passes
```sql
SELECT * FROM passes WHERE status = 'Pending';
```

### Count by status
```sql
SELECT status, COUNT(*) FROM passes GROUP BY status;
```

### Search passes
```sql
SELECT * FROM passes WHERE fullName LIKE '%John%';
```

### Get recent passes
```sql
SELECT * FROM passes ORDER BY createdAt DESC LIMIT 10;
```

## 🛠️ Development Commands

```bash
# Install dependencies
npm install

# Start server
npm start

# View package.json
cat package.json

# Check database exists
ls database/epass.db
```

## 📂 Project Structure
```
e:\e pass\
├── server.js          (Main server)
├── package.json       (Dependencies)
├── api/               (API routes)
├── database/          (Database files)
├── js/                (Frontend scripts)
├── css/               (Styles)
├── *.html             (Pages)
└── Documentation files
```

## ⚡ Performance Tips
- Database indexed on key fields
- Queries optimized with WHERE clauses
- Use filters to reduce data
- Pagination ready for large datasets

## 🔒 Security Notes
- ⚠️ Change admin password before production
- ⚠️ Hash passwords (not implemented yet)
- ⚠️ Implement JWT tokens for production
- ⚠️ Enable HTTPS in production

## 📊 Useful Statistics
- Total passes: `SELECT COUNT(*) FROM passes`
- Approved rate: `COUNT(*) WHERE status='Approved'`
- Avg processing time: By creation/update timestamps
- Category breakdown: Group by category

## 💡 Tips & Tricks

### Generate Sample Pass
- Use form at `/apply-pass.html`
- Creates pass with Pending status
- Auto-generates passNumber

### Filter Passes
- Use search box to find by name/email
- Click column headers to sort
- Use status filter dropdown

### Verify Pass
- Go to `/verify-pass.html`
- Enter pass number (e.g., PASS20260001)
- See full pass details

### Admin Operations
- Approve/Reject from dashboard
- Delete old passes
- Manage categories
- View statistics

## 🎯 Next Actions
1. [ ] Run `npm install`
2. [ ] Run `npm start`
3. [ ] Test login
4. [ ] Create test pass
5. [ ] Approve test pass
6. [ ] Change admin password

## 📞 Support
- Check `SETUP_GUIDE.md` for detailed help
- Review error messages in console
- Check database file exists
- Verify API endpoints responding

## 🎓 Learning Path
1. Understand architecture from `ARCHITECTURE_GUIDE.md`
2. Follow setup from `SETUP_GUIDE.md`
3. Use checklist from `SETUP_CHECKLIST.md`
4. Reference queries from `database/COMMON_QUERIES.sql`

---

**Version:** 1.0.0  
**Date:** January 28, 2026  
**Type:** E-Pass Management System with SQL Database

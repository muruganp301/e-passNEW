# E-Pass Management System

A comprehensive digital pass management system with SQL database integration, built for managing emergency passes and curfew permits.

## 🚀 Getting Started

### Prerequisites
- Node.js (v14 or higher)
- npm (comes with Node.js)
- Git (optional, for version control)

### Installation

1. **Install Dependencies**
   ```bash
   cd "e:\e pass"
   npm install
   ```

2. **Start the Server**
   ```bash
   npm start
   ```

3. **Access the Application**
   - Open your browser to `http://localhost:3000`
   - Default Admin Login: `admin` / `admin123`

## 📋 Features

### For Users
- ✅ Apply for emergency passes
- ✅ Verify pass validity
- ✅ Track application status
- ✅ Multiple pass categories
- ✅ Responsive design

### For Administrators
- ✅ Dashboard with statistics
- ✅ Manage pass applications
- ✅ Approve/Reject passes
- ✅ View all passes with filters
- ✅ Manage pass categories
- ✅ Search and verify passes

### Technical Features
- ✅ SQLite database
- ✅ RESTful API
- ✅ CORS enabled
- ✅ Static file serving
- ✅ Admin authentication
- ✅ Data validation

## 📁 Project Structure

```
e:\e pass\
├── api/                           # API endpoints
│   ├── passes.js                 # Pass operations
│   ├── categories.js             # Category operations
│   └── auth.js                   # Authentication
├── database/                      # Database files
│   ├── db-config.js              # Database configuration
│   ├── schema.sql                # Database schema
│   ├── COMMON_QUERIES.sql        # Useful SQL queries
│   └── epass.db                  # SQLite database (auto-created)
├── js/                            # Frontend scripts
│   └── api-service.js            # API client service
├── css/                           # Stylesheets
│   ├── style.css
│   └── dashboard.css
├── *.html                         # HTML pages
├── server.js                      # Express server
├── package.json                   # Dependencies
├── .env.example                   # Environment template
├── .gitignore                     # Git ignore file
├── README.md                      # This file
├── SETUP_GUIDE.md                # Detailed setup guide
├── DATABASE_SETUP.md             # Database documentation
└── DATABASE_INTEGRATION_SUMMARY.md # Integration summary
```

## 🔑 Quick Reference

### Default Credentials
| Field | Value |
|-------|-------|
| Username | admin |
| Password | admin123 |
| Email | admin@epass.com |

### Pass Categories
1. Medical Emergency
2. Essential Services
3. Goods Transport
4. Media
5. Banking

## 📚 Documentation

### Comprehensive Guides
- **[SETUP_GUIDE.md](SETUP_GUIDE.md)** - Complete setup and usage instructions
- **[DATABASE_SETUP.md](DATABASE_SETUP.md)** - Database overview and schema
- **[DATABASE_INTEGRATION_SUMMARY.md](DATABASE_INTEGRATION_SUMMARY.md)** - What's new summary

### Technical Reference
- **[database/schema.sql](database/schema.sql)** - Database schema definition
- **[database/COMMON_QUERIES.sql](database/COMMON_QUERIES.sql)** - Useful SQL queries

## 🔌 API Endpoints

### Pass Management
```
GET    /api/passes                    List all passes
POST   /api/passes                    Create new pass
GET    /api/passes/:id                Get pass details
PUT    /api/passes/:id                Update pass
PUT    /api/passes/:id/approve        Approve pass
PUT    /api/passes/:id/reject         Reject pass
DELETE /api/passes/:id                Delete pass
GET    /api/passes/verify/:passNumber Verify pass
```

### Categories
```
GET    /api/categories               List all categories
POST   /api/categories               Create category
GET    /api/categories/:id           Get category
PUT    /api/categories/:id           Update category
DELETE /api/categories/:id           Delete category
```

### Admin
```
POST   /api/auth/login               Admin login
POST   /api/auth/register            Register admin user
```

## 🗄️ Database

### Tables
- **categories** - Pass types and descriptions
- **passes** - Pass applications and data
- **admin_users** - Admin accounts
- **verification_logs** - Pass verification history

### Database File
```
database/epass.db
```

## 🛠️ Development

### Install Dependencies
```bash
npm install
```

### Start Development Server
```bash
npm start
```

### Project Dependencies
- `express` - Web server framework
- `sqlite3` - Database driver
- `cors` - Cross-origin requests
- `body-parser` - Request body parsing
- `nodemon` - Auto-reload (dev)

## 🔒 Security Considerations

### Current (Development)
- Basic authentication
- Plain text passwords
- CORS enabled for development

### TODO (Production)
- [ ] Implement JWT tokens
- [ ] Hash passwords (bcrypt)
- [ ] Add HTTPS/SSL
- [ ] Rate limiting
- [ ] Input validation
- [ ] CSRF protection
- [ ] Database backups

## 📊 Usage Examples

### Frontend (JavaScript)
```javascript
// Get all passes
const passes = await ApiService.getPasses();

// Create pass
const result = await ApiService.createPass({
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

// Approve pass
await ApiService.approvePass(passId);

// Verify pass
const pass = await ApiService.verifyPass('PASS20260001');
```

### Curl Examples
```bash
# Get all passes
curl http://localhost:3000/api/passes

# Create pass
curl -X POST http://localhost:3000/api/passes \
  -H "Content-Type: application/json" \
  -d '{...}'

# Login
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}'
```

## 🐛 Troubleshooting

### Server Won't Start
- Check if Node.js is installed: `node --version`
- Check if port 3000 is available
- Install dependencies: `npm install`

### Database Issues
- Delete `database/epass.db` to reset
- Check file permissions
- View server console for errors

### API Errors
- Ensure server is running
- Check `js/api-service.js` for correct API URL
- Review browser console for CORS errors

## 📝 Logs & Monitoring

### Server Output
```
E-Pass Management System running on http://localhost:3000
Database: Connected to SQLite
Database tables created/verified
Sample categories added
Default admin user created
```

### Error Messages
Check the console/terminal output when issues occur.

## 🚀 Deployment

For production deployment:

1. Change admin credentials
2. Update `.env` with production settings
3. Implement JWT authentication
4. Enable HTTPS/SSL
5. Set up database backups
6. Configure error logging
7. Deploy to production server

## 📞 Support & Help

### Documentation
- Check [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed instructions
- Review [database/COMMON_QUERIES.sql](database/COMMON_QUERIES.sql) for database operations
- See [DATABASE_INTEGRATION_SUMMARY.md](DATABASE_INTEGRATION_SUMMARY.md) for overview

### Common Issues
- Database connection: Check `database/` folder exists and is writable
- API calls failing: Verify server is running on correct port
- Authentication issues: Use default credentials `admin`/`admin123`

## 📄 License

This project is part of E-Pass Management System.

## 🔄 Version History

### v1.0.0 (Current)
- ✅ SQLite database integration
- ✅ Express.js server
- ✅ RESTful API
- ✅ Admin authentication
- ✅ Pass management
- ✅ Category management

## 👨‍💻 Development Notes

### File Organization
- `/api` - Express route handlers
- `/database` - Database configuration and schema
- `/js` - Frontend JavaScript utilities
- `/css` - Stylesheets
- Root level - HTML pages and server

### Adding New Features
1. Create API endpoint in `/api` folder
2. Add route in `server.js`
3. Create frontend integration in `js/api-service.js`
4. Update HTML pages to use new features

## ✨ Next Steps

1. Change admin password
2. Customize categories
3. Add email notifications
4. Create reporting dashboard
5. Implement data export
6. Set up automated backups

---

**Created:** January 28, 2026  
**Type:** E-Pass Management System  
**Database:** SQLite  
**Server:** Node.js + Express  
**Frontend:** HTML5 + Bootstrap + JavaScript
#   e - p a s s N E W  
 
# 🧑‍🤝‍🧑 Team Setup Guide — Smart Internship Tracker

Welcome to the project! Follow these steps to get the app running on your machine.

---

## ⚡ Quick Start (5 minutes)

### 1. Install Required Software

- **Python 3.8+** → [Download](https://www.python.org/downloads/)
- **MySQL 8.0+** → [Download](https://dev.mysql.com/downloads/installer/)
- **Postman** (for testing) → [Download](https://www.postman.com/downloads/)

### 2. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/smart-internship-tracker.git
cd smart-internship-tracker
```

### 3. Create Virtual Environment & Install Dependencies

```bash
# Create virtual environment
python -m venv venv

# Activate it
# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate

# Install packages
pip install -r requirements.txt
```

### 4. Configure Database

```bash
# Copy the environment template
copy .env.example .env        # Windows
cp .env.example .env          # macOS/Linux
```

Open `.env` and fill in YOUR MySQL password:

```
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=YOUR_MYSQL_PASSWORD_HERE
DB_NAME=internship_tracker
SECRET_KEY=my-super-secret-key-2026
```

### 5. Create the Database

Open **MySQL Workbench** → click the ⚡ icon → paste the contents of `database/schema.sql` → Run.

Or use terminal:
```bash
mysql -u root -p < database/schema.sql
```

### 6. Start the Server

```bash
python app.py
```

You should see:
```
============================================================
  Smart Internship Tracker System
  Running on http://127.0.0.1:5000
============================================================
```

### 7. Open in Browser

Go to **http://127.0.0.1:5000** — you'll see the login page!

---

## 🎨 For Frontend Developers

### Files you'll be editing:

| File | What it does |
|------|-------------|
| `static/index.html` | Main page structure (Student & Employer views) |
| `static/app.js` | All JavaScript logic (API calls, page switching, forms) |
| `static/styles.css` | All CSS styling (dark mode, glassmorphism, layout) |

### How to make changes:

1. Edit any file in the `static/` folder
2. **No need to restart the server** — just refresh the browser (`Ctrl+F5`)
3. The frontend talks to the backend through these API URLs:

| Action | JS Function | API Endpoint |
|--------|------------|-------------|
| Register | `handleRegister()` | `POST /api/auth/register` |
| Login | `handleLogin()` | `POST /api/auth/login` |
| List internships | `loadInternships()` | `GET /api/internships` |
| Apply | `applyToInternship()` | `POST /api/applications` |
| My applications | `loadMyApplications()` | `GET /api/applications/student/:id` |
| Add skill | `addMySkill()` | `POST /api/skills` |
| Upload resume | `uploadResume()` | `POST /api/students/resume` |
| Employer: Create internship | `createInternship()` | `POST /api/internships` |
| Employer: View applicants | `loadEmployerApplicants()` | `GET /api/applications` |
| Employer: Update status | `updateApplicationStatus()` | `PUT /api/applications/:id/status` |

### Important notes:

- The API helper function is `api(method, path, body)` in `app.js` — use it for all API calls
- All HTML output uses `escapeHtml()` to prevent XSS — always use it
- Auth tokens are stored in `localStorage` and sent automatically via the `api()` function

---

## 🧪 For Testers

### Run Automated Tests (70 tests)

```bash
python test_api.py
```

This tests ALL endpoints including:
- ✅ Registration & Login (Student + Company)
- ✅ Role-based access control (Student can't create internships)
- ✅ CRUD operations for all entities
- ✅ Input validation (bad emails, invalid CGPA, short passwords)
- ✅ Static file serving

### Manual Testing with Postman

1. Open Postman → Click **Import** → Select `postman_collection.json`
2. Run requests **in this order**:

| Step | Request | What to check |
|------|---------|--------------|
| 1 | Register Student | Response: `201`, has `token` and `user_id` |
| 2 | Register Company | Response: `201`, has `token` and `role: "company"` |
| 3 | Login Student | Response: `200`, returns valid token |
| 4 | Create Internship | Use company token in Authorization header → `201` |
| 5 | List Internships | Response: `200`, shows all internships |
| 6 | Apply to Internship | Use student token → `201` |
| 7 | My Applications | Response: `200`, shows student's applications |
| 8 | Update Status | Use company token, set status to "Interview Scheduled" → `200` |
| 9 | Add Skill | Use student token → `201` |
| 10 | Get Recommendations | Response: `200`, shows matched internships |

**How to add Authorization header:**
- Go to **Headers** tab
- Key: `Authorization`
- Value: `Bearer PASTE_TOKEN_HERE`

### UI Testing Checklist

| # | Test | Expected Result |
|---|------|----------------|
| 1 | Open http://127.0.0.1:5000 | Login page with Student/Employer toggle |
| 2 | Toggle to "Employer" | Title changes to "Employer Sign in" |
| 3 | Register a student | Redirects to dashboard with profile sidebar |
| 4 | Click "Jobs" tab | Shows internship listings with Apply buttons |
| 5 | Click "Apply" | Success toast appears |
| 6 | Click "Applied" tab | Shows application in table with status |
| 7 | Click user dropdown (top right) | Shows My Skills, Recommendations, Sign Out |
| 8 | Sign out & login as Employer | Shows "My Postings" and "Applicants" tabs |
| 9 | Create new internship | Form appears, posting created |
| 10 | View applicants | Shows table with status dropdown |

---

## 📂 Project Structure

```
smart-internship-tracker/
├── app.py                    ← START HERE (main server)
├── config.py                 ← Reads .env settings
├── requirements.txt          ← Python packages
├── test_api.py               ← Run this for automated tests
├── postman_collection.json   ← Import into Postman
├── .env.example              ← COPY this to .env
├── README.md                 ← Full API documentation
│
├── database/
│   ├── db_connection.py      ← MySQL connection
│   └── schema.sql            ← Run this to create the DB
│
├── models/                   ← SQL queries (don't change unless needed)
├── routes/                   ← API endpoints
├── services/                 ← Auth logic (JWT, bcrypt)
│
├── static/                   ← 🎨 FRONTEND FILES (edit these!)
│   ├── index.html
│   ├── app.js
│   └── styles.css
│
└── uploads/resumes/          ← Where resume PDFs get saved
```

---

## ❓ Common Issues

| Problem | Solution |
|---------|----------|
| `ModuleNotFoundError` | Run `pip install -r requirements.txt` |
| `Access denied for user 'root'` | Check your MySQL password in `.env` |
| `Unknown database 'internship_tracker'` | Run `database/schema.sql` first |
| `Port 5000 already in use` | Kill the other process or change `FLASK_PORT` in `.env` |
| Page shows blank after login | Clear browser cache (`Ctrl+Shift+Delete`) |

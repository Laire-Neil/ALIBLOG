# EVSU-OC ALIBLOG - Code Documentation for Developers

## 🏗️ Architecture Overview

### Design Pattern: Modified MVC

```
┌─────────────────┐
│   main.py       │  ← Entry Point
│  (Controller)   │
└────────┬────────┘
         │
    ┌────┴─────┬─────────┬──────────┐
    │          │         │          │
┌───▼───┐  ┌──▼───┐  ┌──▼────┐  ┌──▼────┐
│ Views │  │Models│  │Utils  │  │Assets │
├───────┤  ├──────┤  ├───────┤  ├───────┤
│modules│  │database│ │qr_gen │  │qr_codes│
└───────┘  └──────┘  └───────┘  └───────┘
```

---

## 📦 Module Breakdown

### 1. `main.py` - Application Controller

**Purpose**: Entry point and main navigation

**Key Components**:
```python
class MainApplication:
    def __init__(self)              # Initialize app and database
    def create_main_menu(self)      # Create main UI
    def open_registration(self)     # Launch registration module
    def open_scanner(self)          # Launch scanner module
    def open_admin_login(self)      # Launch admin panel
    def run(self)                   # Start event loop
```

**Flow**:
1. Initialize database (creates tables if needed)
2. Create main window with Tkinter
3. Display menu with three options
4. Handle navigation to sub-modules

---

### 2. `database/db_manager.py` - Data Layer

**Purpose**: All database operations

**Class Structure**:
```python
class DatabaseManager:
    # Setup
    def __init__(self, db_path)           # Initialize connection
    def initialize_database(self)         # Create tables
    
    # Admin operations
    def verify_admin(username, password)  # Check credentials
    
    # User operations
    def register_user(...)                # Add new user
    def get_user_by_qr_data(...)         # Find user by QR
    def check_id_exists(id_number)       # Prevent duplicates
    
    # Log operations
    def get_active_log(user_id)          # Check for Time-In
    def create_time_in(...)              # Record Time-In
    def create_time_out(log_id)          # Record Time-Out
    
    # Query operations
    def get_today_logs(self)             # Today's records
    def search_logs(...)                 # Advanced search
    def get_log_details(log_id)          # Detailed view
```

**Database Schema**:

```sql
-- Table 1: Admin Accounts
CREATE TABLE admin_accounts (
    admin_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL
);

-- Table 2: Registered Users
CREATE TABLE registered_users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    id_number TEXT NOT NULL,
    department TEXT NOT NULL,
    user_type TEXT NOT NULL CHECK(user_type IN ('Student', 'Teacher', 'Guest')),
    qr_path TEXT,
    registration_date TEXT NOT NULL
);

-- Table 3: Log Records
CREATE TABLE log_records (
    log_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    name TEXT NOT NULL,
    department_or_status TEXT NOT NULL,
    time_in TEXT NOT NULL,
    time_out TEXT,
    duration TEXT,
    date TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES registered_users(user_id)
);
```

---

### 3. `utils/qr_generator.py` - QR Utility

**Purpose**: Generate and parse QR codes

**Class Structure**:
```python
class QRCodeGenerator:
    def __init__(self, output_dir)           # Set output folder
    def generate_qr_code(...)                # Create QR image
    def parse_qr_data(qr_string)             # Parse scanned data
```

**QR Data Format**:
```
name|id_number|department|user_type
```

Example:
```
Juan Dela Cruz|2021-00001|Computer Science|Student
```

**QR Generation Process**:
1. Create data string (pipe-delimited)
2. Initialize QRCode instance with settings
3. Add data and generate matrix
4. Create PIL image
5. Save to file with timestamp
6. Return file path

---

### 4. `modules/registration.py` - Registration View

**Purpose**: User registration interface

**Key Features**:
- Radio buttons for user type selection
- Dynamic field enabling/disabling for guests
- Input validation
- QR code generation and display
- Save QR code functionality

**Validation Rules**:
- Name is required for all users
- ID and Department required for Student/Teacher
- Guests auto-fill ID and Department as "Guest"
- Duplicate ID check (except guests)

**Workflow**:
```
Select User Type → Fill Form → Validate → Generate QR → Save to DB → Display QR
```

---

### 5. `modules/scanner.py` - Scanner View

**Purpose**: QR scanning and Time-In/Out logging

**Key Features**:
- Real-time clock display
- QR code input field (keyboard/scanner)
- Automatic Time-In/Out detection
- Status feedback display

**Logic Flow**:
```python
def process_qr_scan(self):
    # 1. Get QR data
    qr_data = input_field.get()
    
    # 2. Parse QR data
    parsed = parse_qr_data(qr_data)
    
    # 3. Find user in database
    user = db.get_user_by_qr_data(name, id)
    
    # 4. Check for active log
    active_log = db.get_active_log(user_id)
    
    # 5. Decision
    if active_log:
        # User is logging OUT
        db.create_time_out(log_id)
    else:
        # User is logging IN
        db.create_time_in(user_id, ...)
```

**Time-In/Out Decision Matrix**:

| Situation | Active Log? | Action |
|-----------|-------------|--------|
| First scan | No | Record Time-In |
| Second scan | Yes | Record Time-Out + Calculate Duration |
| Third scan | No | Record new Time-In |

---

### 6. `modules/admin_panel.py` - Admin View

**Purpose**: Admin authentication and log management

**Components**:

#### AdminLoginWindow
- Simple login form
- Credential verification
- Opens dashboard on success

#### AdminDashboard
- Today's logs view
- Search functionality
- Filter options
- Export functionality
- Treeview table display

**Search/Filter System**:
```python
def search_logs(self):
    # Collect filters
    search_term = self.search_var.get()
    search_field = self.search_field_var.get()  # name, id_number, department
    user_type = self.user_type_var.get()        # Student, Teacher, Guest, All
    date_from = self.date_from_var.get()
    date_to = self.date_to_var.get()
    
    # Query database
    logs = db.search_logs(
        search_term=search_term,
        date_from=date_from,
        date_to=date_to,
        user_type_filter=user_type,
        search_field=search_field
    )
    
    # Display results
    self.populate_table(logs)
```

---

## 🔄 Data Flow Diagrams

### Registration Flow
```
User Input → Validation → QR Generation → Database Insert → Display QR
     ↓            ↓              ↓                ↓              ↓
  Form Data   Check Rules   Create PNG      Save User      Show Image
```

### Scanner Flow
```
QR Scan → Parse Data → Find User → Check Status → Log Action → Display Result
   ↓           ↓            ↓            ↓             ↓             ↓
 Input     Split by |   DB Query   Active Log?   Time-In/Out   Status Text
```

### Admin Query Flow
```
User Filters → Build Query → Execute SQL → Format Results → Display Table
     ↓              ↓              ↓              ↓                ↓
  GUI Inputs   Dynamic SQL    Database     List of Dicts      Treeview
```

---

## 🎨 UI Component Patterns

### Window Creation Pattern
```python
class MyWindow:
    def __init__(self, parent, db_manager):
        self.parent = parent
        self.db_manager = db_manager
        
        # Create new window
        self.window = tk.Toplevel(parent)
        self.window.title("Window Title")
        self.window.geometry("800x600")
        
        # Center window
        self.center_window(800, 600)
        
        # Create UI
        self.create_widgets()
    
    def center_window(self, width, height):
        # Calculate center position
        # Set geometry
    
    def create_widgets(self):
        # Build UI components
```

### Button Pattern
```python
button = tk.Button(
    parent_frame,
    text="Button Text",
    font=("Arial", 14, "bold"),
    bg="#3498db",              # Background color
    fg="white",                # Text color
    activebackground="#2980b9", # Hover color
    activeforeground="white",
    width=20,
    height=2,
    cursor="hand2",
    command=self.button_action
)
button.pack(pady=10)
```

---

## 🔐 Security Notes

### Current Implementation
⚠️ **Plain Text Passwords**: Passwords stored without hashing

### Recommended Improvements
```python
import hashlib

def hash_password(password):
    return hashlib.sha256(password.encode()).hexdigest()

# During registration
hashed = hash_password("admin123")
cursor.execute("INSERT INTO admin_accounts VALUES (?, ?)", (username, hashed))

# During login
input_hash = hash_password(input_password)
cursor.execute("SELECT * FROM admin_accounts WHERE username=? AND password=?", 
               (username, input_hash))
```

---

## 🧪 Testing Checklist

### Unit Testing (Manual)

**Registration Module**:
- [ ] Register student with valid data
- [ ] Register teacher with valid data
- [ ] Register guest (auto-fills Guest)
- [ ] Try duplicate ID (should fail)
- [ ] Try empty name (should fail)
- [ ] Generate and view QR code
- [ ] Save QR code to custom location

**Scanner Module**:
- [ ] Scan valid QR → Time-In
- [ ] Scan same QR → Time-Out
- [ ] Scan invalid QR → Error message
- [ ] Scan unregistered user → Error
- [ ] Check duration calculation accuracy

**Admin Panel**:
- [ ] Login with correct credentials
- [ ] Login with wrong credentials (should fail)
- [ ] View today's logs
- [ ] Search by name
- [ ] Search by ID number
- [ ] Search by department
- [ ] Filter by user type
- [ ] Filter by date range
- [ ] Double-click log for details
- [ ] Export logs to file

---

## 🚀 Extension Ideas

### Add Password Hashing
```python
# In db_manager.py
import hashlib

def hash_password(self, password):
    return hashlib.sha256(password.encode()).hexdigest()
```

### Add Email Notifications
```python
# New file: utils/email_sender.py
import smtplib
from email.mime.text import MIMEText

def send_notification(user_email, action):
    # Send email notification
    pass
```

### Add Statistics Dashboard
```python
# In admin_panel.py
def show_statistics(self):
    total_users = db.count_users()
    today_visitors = db.count_today_visitors()
    avg_duration = db.calculate_avg_duration()
    # Display in charts
```

---

## 📊 Performance Considerations

### Database Optimization
```python
# Add indexes for faster searches
cursor.execute("CREATE INDEX idx_date ON log_records(date)")
cursor.execute("CREATE INDEX idx_user_id ON log_records(user_id)")
cursor.execute("CREATE INDEX idx_id_number ON registered_users(id_number)")
```

### Large Dataset Handling
```python
# Implement pagination
def get_logs_paginated(self, page=1, per_page=100):
    offset = (page - 1) * per_page
    cursor.execute("""
        SELECT * FROM log_records 
        ORDER BY log_id DESC 
        LIMIT ? OFFSET ?
    """, (per_page, offset))
```

---

## 🐛 Common Issues & Solutions

### Issue: Tkinter Window Not Appearing
**Cause**: Main loop not called
**Solution**: Ensure `window.mainloop()` is called

### Issue: Database Locked
**Cause**: Multiple connections
**Solution**: Always close connections after operations

### Issue: QR Code Image Not Displaying
**Cause**: PIL image reference lost
**Solution**: Keep reference: `label.image = photo`

---

## 📚 Learning Resources

### For Beginners
1. **Python Basics**: [python.org/about/gettingstarted](https://python.org/about/gettingstarted)
2. **Tkinter Tutorial**: [realpython.com/python-gui-tkinter](https://realpython.com/python-gui-tkinter)
3. **SQLite Tutorial**: [sqlitetutorial.net](https://sqlitetutorial.net)

### For Advanced Users
1. **Python Design Patterns**: refactoring.guru
2. **Database Optimization**: use-the-index-luke.com
3. **GUI Best Practices**: docs.python.org/3/library/tkinter.html

---

**Happy Coding!** 💻✨

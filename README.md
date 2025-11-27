# EVSU-OC ALIBLOG - Automated Library Logbook System

![Python](https://img.shields.io/badge/Python-3.8%2B-blue)
![License](https://img.shields.io/badge/License-MIT-green)

## 📌 Overview

**EVSU-OC ALIBLOG** is an offline automated QR-based logbook system developed for **Eastern Visayas State University – Ormoc Campus Library**. It replaces the traditional paper logbook with a modern, efficient digital solution for tracking library visitors.

### Key Features

- ✅ **Offline Operation** - Works entirely offline on a single laptop
- 📝 **User Registration** - One-time registration with QR code generation
- 📷 **QR Code Scanning** - Automatic Time-In/Time-Out detection
- 🔐 **Admin Dashboard** - Comprehensive log viewing and management
- 🔍 **Advanced Search** - Search by name, ID, department, or date range
- 📊 **Export Logs** - Export records to text files
- 🎨 **User-Friendly Interface** - Large, readable fonts and intuitive design

---

## 📂 Project Structure

```
ALIBLOG/
│
├── main.py                      # Main application entry point
│
├── database/
│   ├── __init__.py
│   ├── db_manager.py           # Database operations and queries
│   └── aliblog.db              # SQLite database (auto-created)
│
├── utils/
│   ├── __init__.py
│   └── qr_generator.py         # QR code generation utility
│
├── modules/
│   ├── __init__.py
│   ├── registration.py         # User registration module
│   ├── scanner.py              # QR scanning and logging module
│   └── admin_panel.py          # Admin authentication and dashboard
│
├── assets/
│   └── qr_codes/               # Generated QR codes storage
│
├── requirements.txt            # Python dependencies
└── README.md                   # This file
```

---

## 🛠️ System Requirements

### Hardware
- **Processor**: Intel Core i3 or equivalent (minimum)
- **RAM**: 4GB (minimum)
- **Storage**: 500MB free space
- **Display**: 1024x768 resolution (minimum)
- **Peripherals**: USB QR code scanner (acts as keyboard input)

### Software
- **Operating System**: Windows 10/11, macOS, or Linux
- **Python**: Version 3.8 or higher

---

## 📦 Installation Guide

### Step 1: Install Python

1. Download Python from [python.org](https://www.python.org/downloads/)
2. During installation, **check "Add Python to PATH"**
3. Verify installation:
   ```bash
   python --version
   ```

### Step 2: Install Required Libraries

Open Command Prompt (Windows) or Terminal (Mac/Linux) and run:

```bash
pip install qrcode[pil] pillow tkcalendar
```

**Dependencies Explained:**
- `qrcode[pil]` - QR code generation
- `pillow` - Image processing
- `tkcalendar` - Date picker widget (optional but recommended)

### Step 3: Download the Project

1. Download or clone this project
2. Extract to a folder (e.g., `C:\Users\YourName\Desktop\ALIBLOG`)

### Step 4: Run the Application

Navigate to the project folder and run:

```bash
cd C:\Users\YourName\Desktop\ALIBLOG
python main.py
```

---

## 🚀 Usage Guide

### 1️⃣ Registration Module

**Purpose**: Register new users and generate QR codes

**Steps**:
1. Launch the application
2. Click **"📝 REGISTER NEW USER"**
3. Select user type:
   - **Student** - Requires ID number and department
   - **Teacher** - Requires ID number and department
   - **Guest** - Only requires name
4. Fill in the required information
5. Click **"✅ REGISTER & GENERATE QR"**
6. Save the generated QR code (optional: use **"💾 Save QR Code"** button)

**QR Code Format**:
```
Name|ID_Number|Department|UserType
```
Example: `Juan Dela Cruz|2021-00001|Computer Science|Student`

---

### 2️⃣ QR Scanner Module

**Purpose**: Log Time-In and Time-Out automatically

**Steps**:
1. Click **"📷 QR SCANNER (TIME-IN/OUT)"**
2. Scan the QR code using your QR scanner device
3. The system will automatically:
   - **First scan**: Record Time-In
   - **Second scan**: Record Time-Out and calculate duration

**Scanner Setup**:
- Most USB QR scanners work as keyboard input devices
- Simply scan the QR code, and data will appear in the input field
- Press Enter or click "Process Scan"

---

### 3️⃣ Admin Panel

**Purpose**: View, search, filter, and export log records

**Default Credentials**:
- **Username**: `admin`
- **Password**: `admin123`

**Features**:

#### View Today's Logs
- Click **"📅 Today"** to see all logs for the current day
- Auto-refreshes to show latest entries

#### Search Logs
1. Enter search term in the search box
2. Select search field: Name, ID Number, or Department
3. Optionally filter by:
   - User Type (Student/Teacher/Guest)
   - Date range (From - To)
4. Click **"🔍 Search"**

#### View Log Details
- Double-click any log entry to see detailed information

#### Export Logs
1. Search/filter for desired records
2. Click **"📄 Export"**
3. Choose save location
4. Logs will be exported as a formatted text file

---

## 🗄️ Database Structure

### Table 1: `admin_accounts`
| Column      | Type    | Description        |
|-------------|---------|-------------------|
| admin_id    | INTEGER | Primary Key       |
| username    | TEXT    | Admin username    |
| password    | TEXT    | Admin password    |

### Table 2: `registered_users`
| Column             | Type    | Description                |
|--------------------|---------|---------------------------|
| user_id            | INTEGER | Primary Key               |
| name               | TEXT    | User's full name          |
| id_number          | TEXT    | ID or "Guest"             |
| department         | TEXT    | Department or "Guest"     |
| user_type          | TEXT    | Student/Teacher/Guest     |
| qr_path            | TEXT    | Path to QR code image     |
| registration_date  | TEXT    | Registration timestamp    |

### Table 3: `log_records`
| Column                | Type    | Description                   |
|----------------------|---------|-------------------------------|
| log_id               | INTEGER | Primary Key                   |
| user_id              | INTEGER | Foreign Key (users)           |
| name                 | TEXT    | User's name                   |
| department_or_status | TEXT    | Department or "Guest"         |
| time_in              | TEXT    | Time-In (HH:MM:SS)            |
| time_out             | TEXT    | Time-Out (HH:MM:SS)           |
| duration             | TEXT    | Duration (HH:MM:SS)           |
| date                 | TEXT    | Date (YYYY-MM-DD)             |

---

## 🔧 Configuration

### Changing Admin Password

Edit `database/db_manager.py`, line 64:

```python
cursor.execute("""
    INSERT INTO admin_accounts (username, password)
    VALUES (?, ?)
""", ("admin", "your_new_password"))
```

Then delete `database/aliblog.db` and run the application again.

### Customizing QR Code Storage

Edit `utils/qr_generator.py`, line 18:

```python
def __init__(self, output_dir="assets/qr_codes"):
```

Change `output_dir` to your preferred location.

---

## 🐛 Troubleshooting

### Issue: "Module not found" error

**Solution**: Install missing dependencies
```bash
pip install qrcode[pil] pillow tkcalendar
```

### Issue: QR scanner not working

**Solution**: 
- Ensure scanner is connected via USB
- Test scanner in Notepad - it should type when scanning
- Make sure the input field in the scanner window is focused

### Issue: Database locked error

**Solution**: 
- Close all instances of the application
- Restart the application
- If persists, delete `database/aliblog.db` (data will be lost)

### Issue: Blurry UI on high-DPI displays

**Solution**: Add this to `main.py` before creating the main window:
```python
import ctypes
ctypes.windll.shcore.SetProcessDpiAwareness(1)
```

---

## 📝 Code Structure Explained

### MVC-Like Architecture

- **Models**: `database/db_manager.py` - All database operations
- **Views**: `modules/*.py` - All Tkinter UI components
- **Controllers**: Logic embedded in view classes
- **Utilities**: `utils/*.py` - Reusable helper functions

### Key Design Patterns

1. **Class-Based Organization**: Each module is a separate class
2. **Separation of Concerns**: Database, UI, and business logic are separated
3. **Reusability**: QR generator and database manager are reusable
4. **Error Handling**: Try-except blocks for database and file operations

---

## 🎓 For Beginners

### Understanding the Code Flow

1. **Startup** (`main.py`):
   - Creates database if it doesn't exist
   - Shows main menu with three options

2. **Registration** (`modules/registration.py`):
   - Validates user input
   - Generates QR code using `utils/qr_generator.py`
   - Saves user to database using `database/db_manager.py`

3. **Scanner** (`modules/scanner.py`):
   - Receives QR data (from scanner or manual input)
   - Parses QR data
   - Checks if user has active Time-In
   - Records Time-In or Time-Out accordingly

4. **Admin Panel** (`modules/admin_panel.py`):
   - Authenticates admin
   - Queries database for logs
   - Displays logs in a table
   - Provides search, filter, and export functions

---

## 📊 Sample Workflow

```
[User Registration]
     ↓
[Generate QR Code]
     ↓
[Print/Save QR Code]
     ↓
[User brings QR code to library]
     ↓
[First scan → Time-In logged]
     ↓
[User uses library]
     ↓
[Second scan → Time-Out logged + Duration calculated]
     ↓
[Admin views/exports logs]
```

---

## 🔒 Security Considerations

⚠️ **Important Notes**:

1. **Password Storage**: Current implementation stores passwords in plain text. For production use, consider hashing passwords using `bcrypt` or `hashlib`.

2. **Admin Access**: Keep admin credentials secure. Change default password immediately.

3. **Database Backup**: Regularly backup `database/aliblog.db` to prevent data loss.

4. **QR Code Security**: QR codes contain user information. Advise users to keep them secure.

---

## 🚧 Future Enhancements (Optional)

- [ ] PDF export functionality
- [ ] Graphical reports and statistics
- [ ] Email notifications
- [ ] Barcode support
- [ ] Multi-admin support
- [ ] Password hashing
- [ ] Automatic database backup
- [ ] Network/cloud sync

---

## 📄 License

This project is licensed under the MIT License - free to use, modify, and distribute.

---

## 👨‍💻 Developer Notes

### Adding New Features

1. **New database table**: Modify `database/db_manager.py` → `initialize_database()`
2. **New UI window**: Create new class in `modules/` directory
3. **New utility**: Add to `utils/` directory

### Testing Workflow

1. Test registration with all user types
2. Test scanner with valid/invalid QR codes
3. Test admin login with correct/incorrect credentials
4. Test search and filter functionality
5. Test export functionality

---

## 📞 Support

For issues, questions, or contributions:
- Check the troubleshooting section above
- Review the code comments for detailed explanations
- Contact your system administrator

---

## 🎉 Acknowledgments

Developed for **Eastern Visayas State University – Ormoc Campus Library**

Built with:
- Python 3.8+
- Tkinter (GUI)
- SQLite3 (Database)
- QRCode library (QR generation)
- PIL/Pillow (Image processing)

---

**Thank you for using EVSU-OC ALIBLOG!** 📚✨

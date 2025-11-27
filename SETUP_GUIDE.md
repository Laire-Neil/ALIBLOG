# EVSU-OC ALIBLOG - Quick Setup Guide

## 🚀 Quick Start (5 Minutes)

### Step 1: Install Python
- Download from: https://www.python.org/downloads/
- ⚠️ **IMPORTANT**: Check "Add Python to PATH" during installation

### Step 2: Install Dependencies
Open Command Prompt/Terminal in this folder and run:
```bash
pip install -r requirements.txt
```

### Step 3: Run the Application
```bash
python main.py
```

---

## 📋 First-Time Setup Checklist

✅ **Before Using the System:**

1. [ ] Python 3.8+ installed
2. [ ] All dependencies installed (see Step 2 above)
3. [ ] Database initialized (automatic on first run)
4. [ ] Admin credentials noted:
   - Username: `admin`
   - Password: `admin123`
5. [ ] QR scanner device connected and tested
6. [ ] Sample user registered for testing

---

## 🧪 Testing the System

### Test 1: Registration
1. Run the application
2. Click "📝 REGISTER NEW USER"
3. Register a test student:
   - Name: Test User
   - ID: 2024-00001
   - Department: Test Department
   - Type: Student
4. Save the QR code

### Test 2: Scanner
1. Click "📷 QR SCANNER"
2. Manually type or scan the QR data:
   ```
   Test User|2024-00001|Test Department|Student
   ```
3. Press Enter → Should see "TIME-IN recorded"
4. Scan again → Should see "TIME-OUT recorded"

### Test 3: Admin Panel
1. Click "🔐 ADMIN PANEL"
2. Login with: admin / admin123
3. Click "📅 Today" to view logs
4. Double-click a log entry to see details
5. Click "📄 Export" to test export functionality

---

## 📁 Important Files

| File/Folder | Purpose | Can Delete? |
|------------|---------|-------------|
| `main.py` | Application entry point | ❌ No |
| `database/aliblog.db` | All user and log data | ⚠️ Only if resetting |
| `assets/qr_codes/` | Generated QR codes | ✅ Yes (can regenerate) |
| `requirements.txt` | Dependency list | ❌ No |

---

## 🔧 Common Commands

### Install Dependencies
```bash
pip install -r requirements.txt
```

### Run Application
```bash
python main.py
```

### Check Python Version
```bash
python --version
```

### Upgrade pip (if needed)
```bash
python -m pip install --upgrade pip
```

---

## 🆘 Quick Troubleshooting

### Problem: "python is not recognized"
**Solution**: Python not in PATH. Reinstall Python and check "Add to PATH"

### Problem: "No module named 'qrcode'"
**Solution**: Run `pip install qrcode[pil]`

### Problem: "No module named 'PIL'"
**Solution**: Run `pip install Pillow`

### Problem: Database locked
**Solution**: Close all app instances and restart

### Problem: QR scanner not working
**Solution**: Test scanner in Notepad first. It should type text when scanning.

---

## 📞 Need Help?

1. Check README.md for detailed documentation
2. Review code comments for technical details
3. Check Troubleshooting section in README.md
4. Contact your system administrator

---

## ⚡ Pro Tips

- **Backup**: Regularly backup `database/aliblog.db`
- **Security**: Change default admin password after setup
- **QR Codes**: Store QR codes in a safe location or print them
- **Testing**: Test with dummy data before going live
- **Scanner**: Position QR code 5-10cm from scanner for best results

---

**Ready to go? Run `python main.py` to start!** 🎉

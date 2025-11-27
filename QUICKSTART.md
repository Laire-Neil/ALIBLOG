# 🚀 QUICK START GUIDE - EVSU-OC ALIBLOG

## ⚡ Get Started in 3 Steps!

### Step 1: Install Dependencies (2 minutes)
```bash
pip install qrcode[pil] Pillow tkcalendar
```

### Step 2: Run the Application
```bash
python main.py
```

### Step 3: Test the System
1. Click **"📝 REGISTER NEW USER"**
2. Register a test user and save QR code
3. Click **"📷 QR SCANNER"** and scan/paste the QR data
4. Click **"🔐 ADMIN PANEL"** (login: admin / admin123)

---

## 📸 System Screenshots (Text-Based UI Reference)

### Main Menu
```
╔════════════════════════════════════════════════╗
║                                                ║
║           EVSU-OC ALIBLOG                     ║
║     Automated Library Logbook System          ║
║                                                ║
╠════════════════════════════════════════════════╣
║                                                ║
║     [  📝 REGISTER NEW USER  ]                ║
║                                                ║
║     [  📷 QR SCANNER (TIME-IN/OUT)  ]        ║
║                                                ║
║     [  🔐 ADMIN PANEL  ]                      ║
║                                                ║
║     [  ❌ EXIT  ]                             ║
║                                                ║
╚════════════════════════════════════════════════╝
```

### Registration Window
```
╔════════════════════════════════════════════════╗
║           📝 USER REGISTRATION                 ║
╠════════════════════════════════════════════════╣
║                                                ║
║  User Type:  ○ Student  ○ Teacher  ○ Guest    ║
║                                                ║
║  Full Name:  [_________________________]      ║
║                                                ║
║  ID Number:  [_________________________]      ║
║                                                ║
║  Department: [_________________________]      ║
║                                                ║
║  [✅ REGISTER & GENERATE QR]  [🔄 CLEAR]     ║
║                                                ║
║  Generated QR Code:                            ║
║  ┌──────────┐                                 ║
║  │ QR Image │                                 ║
║  └──────────┘                                 ║
║  [💾 Save QR Code]                            ║
║                                                ║
╚════════════════════════════════════════════════╝
```

### QR Scanner Window
```
╔════════════════════════════════════════════════╗
║         📷 QR CODE SCANNER                     ║
║   Scan your QR code to log Time-In or Out     ║
╠════════════════════════════════════════════════╣
║                                                ║
║         Current Time:                          ║
║         02:30:45 PM                            ║
║         November 27, 2025                      ║
║                                                ║
║  Place QR code in front of scanner:            ║
║  [________________________________]            ║
║                                                ║
║  [✅ Process Scan]                            ║
║                                                ║
║  Scan Status:                                  ║
║  ┌────────────────────────────────┐           ║
║  │ ✅ SUCCESS                     │           ║
║  │                                │           ║
║  │ TIME-IN recorded successfully! │           ║
║  │ Name: Juan Dela Cruz          │           ║
║  │ ID: 2021-00001                │           ║
║  │ Time-In: 02:30:45              │           ║
║  │ Welcome to the library!        │           ║
║  └────────────────────────────────┘           ║
║                                                ║
╚════════════════════════════════════════════════╝
```

### Admin Dashboard
```
╔═══════════════════════════════════════════════════════════════════╗
║                    📊 ADMIN DASHBOARD                              ║
╠═══════════════════════════════════════════════════════════════════╣
║ Search: [__________] By: [Name▼] Type: [All▼]                    ║
║ From: [2025-11-01] To: [2025-11-27]                              ║
║ [🔍 Search] [📅 Today] [🔄 Refresh] [📄 Export]                  ║
╠═══════════════════════════════════════════════════════════════════╣
║ Log ID │ Name          │ Dept      │ Time In │ Time Out│ Duration║
║────────┼───────────────┼───────────┼─────────┼─────────┼─────────║
║  1001  │ Juan Dela Cruz│ Comp Sci  │ 08:00:00│ 10:30:00│ 02:30:00║
║  1002  │ Maria Santos  │ Teacher   │ 09:15:30│ 11:45:00│ 02:29:30║
║  1003  │ Guest User    │ Guest     │ 10:00:00│   ---   │   ---   ║
║  1004  │ Pedro Reyes   │ Engineer  │ 11:30:00│ 02:00:00│ 02:30:00║
╠═══════════════════════════════════════════════════════════════════╣
║ Showing 4 record(s)                                               ║
╚═══════════════════════════════════════════════════════════════════╝
```

---

## 🎯 Common Tasks

### Task 1: Register a Student
1. Open application → Click "📝 REGISTER NEW USER"
2. Select "Student"
3. Enter: Name, ID Number, Department
4. Click "✅ REGISTER & GENERATE QR"
5. Click "💾 Save QR Code" to save

### Task 2: Log Time-In
1. Click "📷 QR SCANNER"
2. Scan QR code (or paste: `Name|ID|Dept|Type`)
3. See "TIME-IN recorded successfully!"

### Task 3: Log Time-Out
1. Click "📷 QR SCANNER"
2. Scan the same QR code again
3. See "TIME-OUT recorded successfully!" with duration

### Task 4: View Today's Logs
1. Click "🔐 ADMIN PANEL"
2. Login: admin / admin123
3. Click "📅 Today"

### Task 5: Search by Name
1. In Admin Dashboard
2. Type name in "Search" box
3. Select "name" from dropdown
4. Click "🔍 Search"

### Task 6: Export Logs
1. In Admin Dashboard
2. Search/filter for desired records
3. Click "📄 Export"
4. Choose save location

---

## 🔑 Default Credentials

**Admin Login:**
- Username: `admin`
- Password: `admin123`

⚠️ **Important**: Change password after first login!

---

## 📋 System Requirements

- ✅ Python 3.8 or higher
- ✅ 4GB RAM minimum
- ✅ 500MB disk space
- ✅ USB QR scanner (optional - can use keyboard)
- ✅ Windows 10/11, macOS, or Linux

---

## 🐛 Quick Troubleshooting

| Problem | Solution |
|---------|----------|
| App won't start | Run: `pip install -r requirements.txt` |
| Module not found | Install: `pip install qrcode[pil] Pillow` |
| Scanner not working | Test in Notepad - should type text |
| Database error | Close all app instances, restart |
| Blurry UI | Adjust Windows display scaling |

---

## 📞 Need Help?

1. **Setup Issues**: See `SETUP_GUIDE.md`
2. **User Guide**: See `README.md`
3. **Technical Details**: See `DEVELOPER_GUIDE.md`
4. **Complete Info**: See `INSTALLATION_SUMMARY.md`

---

## 🎓 File Guide

| File | Purpose |
|------|---------|
| `main.py` | Run this to start |
| `README.md` | Complete documentation |
| `SETUP_GUIDE.md` | Installation guide |
| `DEVELOPER_GUIDE.md` | Technical details |
| `requirements.txt` | Dependencies |
| `install.bat` | Auto-installer (Windows) |

---

## ✅ First-Time Setup Checklist

- [ ] Python installed
- [ ] Dependencies installed (`pip install -r requirements.txt`)
- [ ] Application runs (`python main.py`)
- [ ] Test user registered
- [ ] QR code generated and saved
- [ ] Time-In/Out tested
- [ ] Admin login tested
- [ ] Logs viewed successfully

---

## 🚀 You're Ready!

The system is fully functional and ready to use. Start by registering users and testing the QR scanner!

**Questions?** Check the comprehensive documentation in `README.md`

---

**EVSU-OC ALIBLOG - Simple. Efficient. Reliable.** 📚✨

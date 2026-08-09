# SMART ATTENDANCE SYSTEM — 100% FREE LOCAL STACK

A complete, production-ready **Smart Attendance System** using an **ESP32 DOIT DevKit V1**, **RC522 RFID Reader**, **Python Flask Backend**, **SQLite Database**, and a modern **Stitch React Dashboard**.

---

## 🚀 ABSOLUTE ZERO-CLOUD GUARANTEE

This system runs **100% locally on your Windows PC and local Wi-Fi network**.
- ❌ No paid APIs or subscriptions
- ❌ No cloud services (AWS, Azure, GCP, Firebase, Supabase, MongoDB Atlas)
- ❌ No external dependencies after initial package setup
- ❌ Internet is NOT required during normal operation

---

## 🛠 SYSTEM ARCHITECTURE

```text
                    SMART ATTENDANCE SYSTEM

                         ┌─────────────┐
                         │   RC522     │
                         │ RFID Reader │
                         └──────┬──────┘
                                │ SPI
                                ▼
                         ┌─────────────┐
                         │    ESP32    │
                         │ DOIT DEVKIT │
                         └──────┬──────┘
                                │ Local Wi-Fi (HTTP POST)
                                ▼
                    ┌─────────────────────┐
                    │   Python Backend    │
                    │       Flask         │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │       SQLite        │
                    │  attendance.db      │
                    └──────────┬──────────┘
                               │ Real-time SSE / REST API
                               ▼
                    ┌─────────────────────┐
                    │  Stitch React UI    │
                    │   Web Dashboard     │
                    └─────────────────────┘
```

---

## 🔌 HARDWARE WIRING (RC522 to ESP32)

| RC522 Module Pin | ESP32 DOIT DevKit Pin | Notes |
| :--- | :--- | :--- |
| **3.3V** | **3V3** | ⚠️ Do NOT connect to 5V! |
| **GND** | **GND** | Ground connection |
| **RST** | **GPIO 22** | Reset Pin |
| **MISO** | **GPIO 19** | Master In Slave Out (SPI) |
| **MOSI** | **GPIO 23** | Master Out Slave In (SPI) |
| **SCK** | **GPIO 18** | Serial Clock (SPI) |
| **SDA (SS)** | **GPIO 5** | Slave Select / Chip Select |
| **IRQ** | *Not Connected* | Unused |

### Optional Indicators
- **Onboard LED**: GPIO 2 (Flashes on card scan)
- **Buzzer**: GPIO 4 (Bleeps on card scan: 2 short beeps = success, 1 medium beep = already marked, 1 long beep = unauthorized)

---

## 📂 PROJECT STRUCTURE

```text
Smart Attendence/
├── backend/
│   ├── app.py           # Main Flask application & SSE real-time stream
│   ├── config.py        # Server & DB configurations
│   ├── database.py      # SQLite connection, tables, indexes, auto-seeding
│   ├── students.py      # Student management routes (Add, Edit, Deactivate, Search)
│   ├── attendance.py    # ESP32 RFID scan ingestion & attendance history
│   ├── devices.py       # Device management & heartbeat API
│   ├── reports.py       # Reports, analytics & CSV export
│   ├── test_api.py      # Automated unit test suite
│   └── requirements.txt # Python dependencies (Flask, Flask-CORS)
├── database/
│   └── attendance.db    # Local SQLite database (Auto-created)
├── esp32/
│   └── smart_attendance.ino  # Complete Arduino IDE sketch
├── src/                 # React UI components & Stitch frontend
├── package.json
├── vite.config.ts
└── README.md
```

---

## 💻 WINDOWS SETUP INSTRUCTIONS

### Step 1: Clone / Open Directory
Open PowerShell in project folder (`e:\Smart Attendence`).

### Step 2: Set Up Python Backend

1. **Create Virtual Environment (Recommended)**:
   ```powershell
   python -m venv .venv
   ```

2. **Activate Virtual Environment**:
   ```powershell
   .venv\Scripts\activate
   ```

3. **Install Dependencies**:
   ```powershell
   pip install -r backend\requirements.txt
   ```

4. **Initialize & Test Database**:
   ```powershell
   python backend\test_api.py
   ```
   *(Expected output: 6 tests OK)*

5. **Start Local Backend Server**:
   ```powershell
   python backend\app.py
   ```
   *(Server will run on `0.0.0.0:5000`)*

---

### Step 3: Set Up React Frontend

Open a second PowerShell window:

1. **Install Node Dependencies**:
   ```powershell
   npm install
   ```

2. **Start Frontend Server**:
   ```powershell
   npm run dev
   ```
   *(Access UI at: `http://localhost:3000`)*

---

## 🌐 FIND PC LOCAL IP ADDRESS & CONFIGURE ESP32

To allow your ESP32 hardware to talk to the Flask server over local Wi-Fi:

1. Open PowerShell and run:
   ```powershell
   ipconfig
   ```
2. Look for **IPv4 Address** under your active Wi-Fi adapter (e.g. `192.168.1.10`).
3. Open `esp32/smart_attendance.ino` in Arduino IDE.
4. Update lines 32–36 with your Wi-Fi credentials and PC IP:
   ```cpp
   const char* WIFI_SSID     = "YOUR_WIFI_NAME";
   const char* WIFI_PASSWORD = "YOUR_WIFI_PASSWORD";
   const char* SERVER_IP     = "192.168.1.10"; // Replace with your PC IPv4
   const int   SERVER_PORT   = 5000;
   const char* DEVICE_ID     = "ESP32-001";
   ```
5. Connect your ESP32 via USB and click **Upload** in Arduino IDE.

---

## 🛡️ WINDOWS FIREWALL CONFIGURATION

If the ESP32 fails to connect to port `5000`, add an inbound rule for Flask:

Open PowerShell as **Administrator** and run:
```powershell
New-NetFirewallRule -DisplayName "Smart Attendance Server" -Direction Inbound -LocalPort 5000 -Protocol TCP -Action Allow
```

---

## 🧪 END-TO-END VERIFICATION TEST SUITE

### TEST 1: Dashboard Loading
- Open `http://localhost:3000`.
- **Expected**: Dashboard loads showing enrolled students and active devices status.

### TEST 2: Initial Student Seed
- Open **Student Directory** tab.
- **Expected**: Default student **Krishna** (`Student ID: ST001`, `RFID UID: 2A 52 AB 04`) is listed.

### TEST 3: Hardware Card Scan (First Scan)
- Tap test card (`2A 52 AB 04`) on the RC522 reader.
- **Expected**:
  - Serial Monitor shows HTTP 200 `{"success": true, "status": "present", "student_name": "Krishna"}`.
  - Website instantly shows Toast notification: `✓ Attendance Marked Successfully Krishna ST001`.
  - Dashboard counter **Present Today** increments by 1.

### TEST 4: Duplicate Card Scan Prevention
- Tap the same card (`2A 52 AB 04`) again on the same day.
- **Expected**:
  - Serial Monitor shows `{"success": true, "status": "already_present"}`.
  - Toast notification: `ℹ Attendance Already Marked Krishna ST001`.
  - Database contains no duplicate record for the day.

### TEST 5: Unknown Card Scan
- Tap an unregistered RFID card.
- **Expected**:
  - Toast notification: `✕ Unauthorized RFID Card`.
  - Serial Monitor shows `{"success": false, "status": "unauthorized"}`.

### TEST 6: CSV Report Export
- Open **Reports & Analytics** tab and click **Export CSV Report**.
- **Expected**: `attendance_report_<timestamp>.csv` downloads with complete records.

### TEST 7: Backend Persistence
- Stop Flask server, restart it, and refresh web interface.
- **Expected**: All student records and attendance logs remain stored in `database/attendance.db`.

---

## ❓ TROUBLESHOOTING

| Symptom | Cause | Resolution |
| :--- | :--- | :--- |
| ESP32 shows `HTTP Error: connection refused` | Wrong IP address or Firewall blocking port | Verify `ipconfig` IPv4 address and run the Firewall command above. |
| RC522 not detected warning in Serial | Wiring loose or incorrect pins | Check SPI connections (SCK=18, MISO=19, MOSI=23, SS=5, RST=22, 3V3=3.3V). |
| Website shows "Backend not connected" | Flask server not running | Ensure `python backend/app.py` is running on `0.0.0.0:5000`. |

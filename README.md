# Robot Framework - SauceDemo Login Automation

Automation testing menggunakan Robot Framework dengan Python untuk menguji fitur login pada website [SauceDemo](https://www.saucedemo.com).

## 📋 Deskripsi Project

Project ini mengimplementasikan automated testing untuk fitur login SauceDemo menggunakan Robot Framework dan Selenium Library. Struktur project menggunakan **Page Object Model (POM)** pattern untuk maintainability dan reusability yang lebih baik.

## 🎯 Test Scenarios

Test suite ini mencakup 6 skenario testing:

1. ✅ **TC001** - Successful Login With Valid Credentials
2. ❌ **TC002** - Login With Invalid Username
3. ❌ **TC003** - Login With Invalid Password
4. ❌ **TC004** - Login With Empty Username
5. ❌ **TC005** - Login With Empty Password
6. ❌ **TC006** - Login With Locked User Account

## 📁 Struktur Project

```
robotframeworkAI/
├── tests/
│   └── login_tests.robot          # Test cases untuk login
├── resources/
│   ├── keywords/
│   │   └── login_keywords.robot   # Reusable keywords
│   └── page_objects/
│       └── login_page.robot       # Page Object Model untuk login page
├── config/
│   └── settings.robot             # Global configuration
├── reports/                       # Test execution reports (generated)
├── requirements.txt               # Python dependencies
├── README.md                      # Dokumentasi ini
└── .gitignore                     # Git ignore rules
```

## 🔧 Prerequisites

Pastikan Anda sudah menginstall:

- **Python 3.8+** - [Download Python](https://www.python.org/downloads/)
- **pip** - Package installer untuk Python (biasanya sudah terinstall dengan Python)
- **Chrome Browser** - [Download Chrome](https://www.google.com/chrome/)

## 📦 Installation

### 1. Clone atau Download Project

```bash
cd "c:\Users\lutfi\Documents\AI Automation\robotframeworkAI"
```

### 2. (Opsional) Buat Virtual Environment

```powershell
# Membuat virtual environment
python -m venv venv

# Aktivasi virtual environment
.\venv\Scripts\activate
```

### 3. Install Dependencies

```powershell
pip install -r requirements.txt
```

Dependencies yang akan terinstall:
- `robotframework` - Framework testing utama
- `robotframework-seleniumlibrary` - Library untuk browser automation
- `webdriver-manager` - Automatic driver management
- `selenium` - Selenium WebDriver

## 🚀 Cara Menjalankan Test

### Menjalankan Semua Test

```powershell
robot --outputdir reports tests/login_tests.robot
```

### Menjalankan Test Berdasarkan Tag

```powershell
# Hanya test positive scenarios
robot --outputdir reports --include positive tests/login_tests.robot

# Hanya test negative scenarios
robot --outputdir reports --include negative tests/login_tests.robot

# Hanya smoke test
robot --outputdir reports --include smoke tests/login_tests.robot
```

### Menjalankan Test Tertentu

```powershell
# Menjalankan satu test case spesifik
robot --outputdir reports --test "TC001 - Successful Login With Valid Credentials" tests/login_tests.robot
```

### Opsi Tambahan

```powershell
# Menjalankan di headless mode (tanpa browser UI)
robot --outputdir reports --variable HEADLESS:True tests/login_tests.robot

# Menggunakan Firefox browser
robot --outputdir reports --variable BROWSER:Firefox tests/login_tests.robot
```

## 📊 Membaca Test Report

Setelah test selesai dijalankan, Robot Framework akan generate 3 file di folder `reports/`:

1. **report.html** - High-level test execution summary dengan statistik
2. **log.html** - Detailed test execution log dengan screenshots
3. **output.xml** - Machine-readable output untuk CI/CD integration

Buka file `report.html` atau `log.html` di browser untuk melihat hasil test.

## 🧪 Test Data

### Valid Credentials
- Username: `standard_user`
- Password: `secret_sauce`

### Locked User
- Username: `locked_out_user`
- Password: `secret_sauce`

## 🛠️ Troubleshooting

### Problem: ChromeDriver version mismatch
**Solution**: webdriver-manager akan otomatis mendownload ChromeDriver yang sesuai dengan versi Chrome Anda.

### Problem: Browser tidak terbuka
**Solution**: 
- Pastikan Chrome sudah terinstall
- Coba restart terminal/command prompt
- Verifikasi instalasi dengan: `pip list | findstr selenium`

### Problem: Test timeout
**Solution**: 
- Periksa koneksi internet
- Increase timeout di `config/settings.robot`:
  ```robot
  ${IMPLICIT_WAIT}    20s
  ${EXPLICIT_WAIT}    30s
  ```

## 📝 Customization

### Mengubah Browser

Edit file `config/settings.robot`:
```robot
${BROWSER}    Firefox    # atau Edge, Safari, dll
```

### Mengubah Timeout

Edit file `config/settings.robot`:
```robot
${IMPLICIT_WAIT}    15s
${EXPLICIT_WAIT}    25s
```

## 🤝 Contributing

Untuk menambahkan test case baru:

1. Tambahkan test case di `tests/login_tests.robot`
2. Jika perlu keyword baru, tambahkan di `resources/keywords/login_keywords.robot`
3. Jika perlu locator baru, tambahkan di `resources/page_objects/login_page.robot`

## 📞 Support

Jika menemui masalah atau ada pertanyaan, silakan buat issue atau hubungi maintainer project.

## 📄 License

Project ini dibuat untuk keperluan learning dan testing automation.

---

**Happy Testing! 🚀**

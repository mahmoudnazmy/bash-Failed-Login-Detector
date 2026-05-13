# 🔥 Failed Login Detector

<div align="center">

### 🚨 Lightweight Linux Log Analysis Tool Built With Bash

Detect suspicious failed login attempts from Linux authentication logs using powerful text-processing pipelines, regex, and AWK.

![Linux](https://img.shields.io/badge/Platform-Linux-black?style=for-the-badge&logo=linux)
![Bash](https://img.shields.io/badge/Bash-Scripting-121011?style=for-the-badge&logo=gnubash)
![Security](https://img.shields.io/badge/Cybersecurity-Log%20Analysis-red?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Active-success?style=for-the-badge)

</div>

---

# 📌 Overview

**Failed Login Detector** is a Bash-based security tool designed to analyze Linux authentication logs and identify repeated failed login attempts from suspicious IP addresses.

The project demonstrates practical Linux administration, log analysis, text parsing, and beginner SOC Analyst workflows using native Linux tools.

---

# ✨ Features

- 🔍 Detect failed SSH login attempts
- 🌐 Extract attacker IP addresses
- 📊 Count repeated attempts
- ⚡ Dual detection methods:
  - AWK-based parsing
  - Regex-based extraction
- 🎨 Colored terminal output
- 📈 Sorted results by attack frequency
- 🐧 Works directly with Linux auth logs
- 🛠️ Lightweight and dependency-free

---

# 🖼️ Example Output

```bash
===============================
🔥 Failed Login Detector
===============================

Type 1 if you want to use awk
Type 2 if you want to use regex

Enter your choice => 2

192.168.1.10 -> 15 attempts
10.0.0.7     -> 8 attempts
172.16.0.2   -> 3 attempts
```

---

# ⚙️ Technologies Used

| Tool | Purpose |
|------|----------|
| Bash | Core scripting language |
| grep | Log filtering |
| awk | Field extraction |
| Regex | IP matching |
| sort | Sorting output |
| uniq | Counting repeated IPs |
| while loop | Output formatting |

---

# 📂 Project Structure

```bash
failed-login-detector/
│
├── detector.sh
└── README.md
```

---

# 🚀 Installation

## Clone the Repository

```bash
git clone https://github.com/yourusername/failed-login-detector.git
```

---

## Navigate Into the Project

```bash
cd failed-login-detector
```

---

## Make the Script Executable

```bash
chmod +x detector.sh
```

---

## Run the Script

```bash
./detector.sh
```

---

# 🧠 How It Works

The script scans:

```bash
/var/log/auth.log
```

Then it:

1. Searches for failed login attempts
2. Extracts IP addresses
3. Counts repeated attempts
4. Sorts IPs by frequency
5. Displays clean formatted results

---

# 🔥 Detection Methods

## 1️⃣ AWK Method

Uses field extraction from log entries.

Example:

```bash
awk '{print $8}'
```

### Useful For

- Learning Linux log parsing
- Understanding field-based processing
- Practicing AWK fundamentals

---

## 2️⃣ Regex Method

Uses regular expressions to extract IP addresses dynamically.

Example:

```bash
grep -Eo '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+'
```

### Useful For

- Flexible parsing
- More reliable extraction
- Real-world log analysis workflows

---

# 📖 Skills Practiced

This project helps improve:

- Bash scripting
- Linux fundamentals
- Log analysis
- Regex
- Text processing
- SOC Analyst basics
- Security automation
- Linux pipelines

---

# 💡 Future Improvements

Planned features:

- 🚨 Brute-force attack alerts
- 📁 Custom log file support
- 📝 Logging system
- 📊 Attack statistics
- 🌍 Geolocation lookup for IPs
- 📤 Export reports
- ⏰ Real-time monitoring mode

---

# 🛡️ Example Use Cases

- SOC Analyst practice
- Linux security monitoring
- SSH attack detection
- Log parsing exercises
- Bash scripting portfolio projects

---

# 📜 License

This project is licensed under the MIT License.

---

# 👨‍💻 Author

Developed with ❤️ using Bash & Linux.

If you like the project, consider giving it a ⭐ on GitHub.

---

<div align="center">

### 🔥 Learn Linux • Practice Security • Build Tools

</div>

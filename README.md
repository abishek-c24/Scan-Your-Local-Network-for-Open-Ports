# Network Port Scanning & Security Analysis Task

## 📋 Project Overview

This project demonstrates **basic network reconnaissance skills** by scanning a local network for open ports using Nmap. The objective is to identify active devices, discover exposed services, and understand potential security risks from service exposure.

**Objective:** Learn to discover open ports on devices in a local network to understand network exposure and security risks.

---

## 🎯 Outcomes Achieved

- ✅ Basic network reconnaissance skills using Nmap
- ✅ Understanding of network service exposure and vulnerabilities
- ✅ Identification of active hosts and open ports on local network
- ✅ Documentation of security risks
- ✅ Analysis of common services and their threat levels

---

## 📁 Project Structure

```
network-port-scan/
├── README.md                 # This file
├── scan_results.txt          # Raw Nmap text output
├── scan_results.html         # Nmap HTML formatted report
├── docs/
│   └── SECURITY_ANALYSIS.md  # Detailed security findings
└── scripts/
    └── run_scan.sh           # Bash script to execute the scan
```

---

## 🔧 Tools & Technologies Used

- **Nmap 7.95** - Network mapping and open port discovery
- **Wireshark** (optional) - Packet analysis and traffic inspection
- **Linux/macOS/Windows Terminal** - Command-line execution

---

## 📊 Scan Summary

### Scan Parameters
- **Network Range:** `10.0.2.0/24`
- **Scan Type:** TCP SYN Scan (`-sS` flag)
- **Date/Time:** Thu Nov 13, 01:10:38 - 01:12:07, 2025
- **Duration:** ~10.5 seconds
- **Total IPs Scanned:** 256
- **Hosts Discovered:** 4 active hosts

### Results Overview

| Host IP   | Status | Open Ports Found | Services       |
|-----------|--------|------------------|-----------------|
| 10.0.2.2  | UP     | 6                | HTTP, MSRPC, SMB, ISS, Apex, MySQL |
| 10.0.2.3  | UP     | 6                | HTTP, MSRPC, SMB, ISS, Apex, MySQL |
| 10.0.2.4  | UP     | 6                | HTTP, MSRPC, SMB, ISS, Apex, MySQL |
| 10.0.2.15 | UP     | 0 (all closed)   | None           |

---

## 🔍 Open Ports & Services Identified

### High-Risk Ports Found

| Port  | Service          | Risk Level | Description                           |
|-------|-----------------|-----------|---------------------------------------|
| 80    | HTTP            | **HIGH**  | Web server; unencrypted traffic       |
| 135   | MSRPC           | **HIGH**  | Windows RPC; potential attack vector |
| 445   | SMB/Microsoft-DS | **CRITICAL** | Windows file sharing; ransomware risk |
| 902   | ISS RealSecure  | MEDIUM    | Security monitoring; verify if needed |
| 912   | Apex Mesh       | MEDIUM    | Mesh networking; verify legitimacy    |
| 3306  | MySQL Database  | **CRITICAL** | Database server; should be internal only |

---

## ⚠️ Security Risks & Recommendations

### Critical Findings

1. **Open SMB (Port 445)**
   - **Risk:** Vulnerable to WannaCry, NotPetya, and other ransomware
   - **Recommendation:** Restrict SMB access with firewall rules; limit to trusted internal networks only
   - **Action:** Implement network segmentation and IP-based firewall policies

2. **Exposed MySQL (Port 3306)**
   - **Risk:** Database accessible from network; potential for SQL injection or unauthorized data access
   - **Recommendation:** Bind MySQL to `127.0.0.1` (localhost only) or restrict connections to specific IPs
   - **Action:** Update MySQL configuration to limit network exposure

3. **Open HTTP (Port 80)**
   - **Risk:** Unencrypted web traffic; susceptible to MITM attacks
   - **Recommendation:** Use HTTPS (port 443) instead; disable HTTP or redirect to HTTPS
   - **Action:** Configure web server to enforce SSL/TLS

4. **Open MSRPC (Port 135)**
   - **Risk:** Windows Remote Procedure Call; potential exploitation vector
   - **Recommendation:** Block RPC access from untrusted networks
   - **Action:** Use Windows Defender Firewall to restrict MSRPC access

### Medium-Risk Findings

5. **Unknown Services (ISS RealSecure, Apex Mesh)**
   - **Risk:** Unfamiliar services; unclear purpose and potential vulnerabilities
   - **Recommendation:** Verify if these services are required; document their purpose
   - **Action:** Research and document service functionality; disable if unnecessary

---

## 📝 Step-by-Step Execution Guide

### Prerequisites

```bash
# Install Nmap
# On Ubuntu/Debian:
sudo apt-get update
sudo apt-get install nmap

# On macOS (using Homebrew):
brew install nmap

# On Windows:
# Download from https://nmap.org/download.html
```

### Step 1: Identify Your Local IP Range

```bash
# Linux/macOS:
ifconfig

# Windows:
ipconfig

# Example output: 192.168.1.5 (subnet: 192.168.1.0/24)
```

### Step 2: Run the TCP SYN Scan

```bash
# Basic scan:
sudo nmap -sS 10.0.2.0/24

# Save to text file:
sudo nmap -sS 10.0.2.0/24 -oN scan_results.txt

# Save to XML (for HTML conversion):
sudo nmap -sS 10.0.2.0/24 -oX scan_results.xml
```

### Step 3: Convert XML to HTML (Optional)

```bash
# Requires xsltproc (pre-installed on most Linux systems)
xsltproc scan_results.xml -o scan_results.html

# On macOS with Homebrew:
brew install libxslt
xsltproc scan_results.xml -o scan_results.html
```

### Step 4: Analyze Results

- Open `scan_results.html` in a web browser for a formatted report
- Review `scan_results.txt` for raw output
- Document all findings in a security analysis file

---

## 🛡️ Security Best Practices Applied

1. **Network Segmentation:** Identify network boundaries and separate critical services
2. **Principle of Least Privilege:** Only expose necessary services to required networks
3. **Firewall Rules:** Implement strict ingress/egress filtering
4. **Service Hardening:** Disable unnecessary services; configure remaining services securely
5. **Monitoring:** Implement IDS/IPS to detect suspicious network activity
6. **Regular Audits:** Perform periodic port scans to detect changes in network exposure

---

## 📚 Learning Resources

- **Nmap Official Documentation:** https://nmap.org/book/
- **OWASP Network Scanning Guide:** https://owasp.org/
- **RFC 793 (TCP Specification):** https://tools.ietf.org/html/rfc793
- **CIS Controls:** https://www.cisecurity.org/controls/

---

## 🚀 How to Reproduce

1. Clone this repository
2. Navigate to the project directory
3. Ensure Nmap is installed on your system
4. Run the scan using the provided script or commands:
   ```bash
   bash scripts/run_scan.sh
   ```
5. Review the generated `scan_results.txt` and `scan_results.html`
6. Reference `docs/SECURITY_ANALYSIS.md` for detailed findings

---

## 📄 Output Files

- **scan_results.txt** - Raw Nmap output in text format
- **scan_results.html** - Formatted HTML report for easy visualization
- **scan_results.xml** - XML output (intermediate format for HTML conversion)

---

## 💡 Key Takeaways

- Network reconnaissance is a critical first step in security audits
- Open ports represent potential attack vectors and must be carefully managed
- Regular port scans help identify unintended service exposure
- Firewall policies and network segmentation are essential for protecting systems
- Documentation and analysis of scan results enable informed security decisions

---

## 📞 Contact & Questions

For questions or feedback regarding this project, feel free to reach out or create an issue in this repository.

---

## 📄 License

This project is provided for educational purposes. Use responsibly and always obtain proper authorization before scanning networks you do not own.

**Disclaimer:** Port scanning should only be performed on networks you own or have explicit permission to test. Unauthorized network scanning may be illegal.

---

*Last Updated: November 13, 2025*
*Scan Duration: 10.51 seconds | Network Coverage: 256 IPs*

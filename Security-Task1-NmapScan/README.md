# Practical / Task 1: Basic Network Scanning with Nmap

## 1. Objective

To perform basic network scanning using Nmap on Kali Linux, identify active open ports, detect running service versions, and fingerprint the operating system of an authorized target host. The target is my own Kali Linux virtual machine.

## 2. Lab Setup

- **Main Laptop OS:** Windows
- **Virtual Machine Software:** Oracle VirtualBox
- **Linux OS Used:** Kali Linux 2026.3 (connected via NAT)
- **Tool Used:** Nmap (Network Mapper) 7.99. It comes pre-installed on Kali Linux; on Ubuntu or Debian it can be installed with `sudo apt install nmap`.
- **Target Scanned:** `10.0.2.15` (my own Kali VM, an authorized test target)
- **Services started for the test:** SSH and Apache2 web server

## 3. Commands Executed & Steps

### Preparation

To get the address of the VM and to have open ports to find, I read the IP with `ip a`, saved it in a variable, and started the SSH and Apache2 services:

    ip a
    IP=10.0.2.15
    systemctl start ssh
    systemctl start apache2

### A. Basic Port Scanning

To check if the host is active and find which common ports are open:

    nmap -p 22,25,80,110,143,443,554,1723,5900,8888 $IP -oN 1_basic.txt

**Result:** Host was confirmed live. SSH (port 22) and HTTP (port 80) were open. The other eight ports scanned (25, 110, 143, 443, 554, 1723, 5900, 8888) were filtered, which means no response was received.

### B. Service Version Detection

To inspect the exact software and versions running behind the discovered open ports:

    nmap -sV -p 22,25,80,110,143,443,554,1723,5900,8888 $IP -oN 2_service.txt

**Result:** Identified port 22 running OpenSSH 10.4p1 Debian 5 (protocol 2.0) and port 80 running Apache httpd 2.4.68 (Debian). Service info reported the OS as Linux.

### C. Operating System Detection

To estimate what operating system the target machine is running based on its network responses:

    nmap -O -p 22,25,80,110,143,443,554,1723,5900,8888 $IP -oN 3_os.txt

**Result:** No exact OS match was found. The best guess was Linux 5.0 - 6.2 (96%), which fits Kali Linux. Nmap warned that the result may be unreliable because it could not find both an open and a closed port. Network distance was 0 hops because I scanned my own machine.

## 4. Screenshots & Output Files

Captured outputs during the practical are saved inside the task directory:

- `screenshots/basic_scan.png`: Terminal capture showing the VM address, the started services and the basic port scan.
- `screenshots/version_scan.png`: Terminal capture showing service version detection (`-sV`).
- `screenshots/os_scan.png`: Terminal capture showing OS detection results (`-O`).
- `1_basic.txt`, `2_service.txt`, `3_os.txt`: Raw output of each scan.
- `nmap_scan_results.txt`: Structured results of all three scans.

## 5. Security Findings & Conclusion

- **Network Reconnaissance:** Initial port scanning helps a security analyst map out which services and ports are exposed on a machine, and shows how an attacker would see it. Here only two ports were open: SSH (22) and HTTP (80).
- **Open Services:** SSH (22) is a remote login service, and weak passwords can be brute-forced. HTTP (80) is a web server that sends data unencrypted, so HTTPS should be preferred.
- **Version Information:** Identifying exact service versions (OpenSSH 10.4p1 and Apache 2.4.68) helps check for known vulnerabilities in public databases (CVEs).
- **Filtered Ports:** Most ports gave no response, which usually means a firewall or packet filter is dropping the traffic.
- **System Protection:** Unnecessary open ports should be restricted or blocked using host-based firewalls such as UFW to prevent unauthorized access.

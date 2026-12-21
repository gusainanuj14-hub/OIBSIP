# Practical / Task 2: Basic Firewall Configuration with UFW

## 1. Objective

To set up a basic firewall on a Linux system using UFW (Uncomplicated Firewall), apply rules that allow and deny specific traffic, and verify the active rules.

## 2. Lab Setup

- **Main Laptop OS:** Windows
- **Virtual Machine Software:** Oracle VirtualBox
- **Linux OS Used:** Kali Linux 2026.3
- **Tool Used:** UFW (Uncomplicated Firewall) 0.36.2
- **Web server used for testing:** Apache2 (port 80)

## 3. Commands Executed & Steps

### A. Check UFW

To check that UFW is available:

    ufw version
    apt install ufw -y

**Result:** UFW 0.36.2 was already installed (package version 0.36.2-10), so nothing new was installed.

### B. Rules Applied

To allow SSH, block plain HTTP, allow HTTPS and block one IP range:

    ufw allow ssh
    ufw enable
    ufw deny http
    ufw allow https
    ufw deny from 203.0.113.0/24

| Rule | What it does | Why I chose it |
|---|---|---|
| `ufw allow ssh` | Allows port 22 | SSH is used for remote management. I allowed it first so I could not lock myself out. |
| `ufw deny http` | Blocks port 80 | HTTP is unencrypted, so plain web traffic is blocked. |
| `ufw allow https` | Allows port 443 | HTTPS is the encrypted, safer way to serve web pages. |
| `ufw deny from 203.0.113.0/24` | Blocks everything from this IP range | Shows how to block a suspicious network. This range is reserved for documentation, so it is safe to use. |

The default policy is deny incoming and allow outgoing. All rules are also available as a script, `ufw_configuration.sh`, which applies them in sequence.

### C. Verifying the Rules

To list the active rules:

    ufw status
    ufw status verbose

**Result:** The firewall was active with logging on (low) and the default policy `deny (incoming), allow (outgoing), disabled (routed)`. Port 22/tcp was allowed, 80/tcp was denied, 443 was allowed, and traffic from 203.0.113.0/24 was denied. The same rules were also applied to IPv6 (the `(v6)` lines).

### D. Testing That Denied Traffic Is Blocked

To confirm that the deny rule really works, I opened `http://<VM IP>` in the browser of my Windows laptop (a different machine from the VM), once before the `deny http` rule and once after it. Testing from inside the VM is not reliable, because a computer's own local traffic is not filtered the same way.

**Result:** [WRITE WHAT YOU SAW: before the rule the Apache page opened, after the rule the page did not load / timed out]

## 4. Screenshots & Output Files

Captured outputs during the practical are saved inside the task directory:

- `screenshots/ufw_status.png`: Terminal capture showing `ufw status` and `ufw status verbose`.
- `ufw_configuration.sh`: Script that applies all the rules in sequence.

## 5. Security Findings & Conclusion

- **SSH Allowed:** Port 22 stays open so the machine can still be managed remotely.
- **HTTP Blocked:** Port 80 is denied, so unencrypted web traffic can no longer reach the server. HTTPS (443) is allowed as the safe alternative.
- **Default Deny:** With incoming traffic denied by default, only services that are explicitly allowed are reachable, which shrinks the attack surface.
- **IP Range Blocked:** Traffic from 203.0.113.0/24 is dropped, showing how a suspicious network can be shut out.
- **IPv6 Covered:** UFW applied the same rules to IPv6, so there is no unprotected side door.

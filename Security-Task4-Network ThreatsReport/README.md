# Common Network Security Threats
### How they work, what they cost, and how to stop them

*Prepared by: Anuj Gusain | Oasis Infobyte SIP | Security Analyst Track | Task 4 (Research Report)*

## 1. Introduction

Every time you open a website, send a message or stream a video, your data hops across many networks you will never see. Most of the time that journey is boring, and that is exactly how it should be. But the same openness that makes the internet useful also makes it easy to abuse. Attackers do not always need to break into a computer. Often it is enough to flood it, listen in on it, pretend to be someone else, or quietly send people to the wrong address. In this report I look at four of the most common network-level threats: **DoS/DDoS attacks**, **Man-in-the-Middle (MITM) attacks**, **IP spoofing** and **DNS poisoning**. For each one I explain in simple words how it works, look at a real incident, describe the damage, and list three practical ways to defend against it. I wrote this as a learner, so I have tried to keep the language plain and the examples concrete.

## 2. DoS and DDoS Attacks

### How it works

Think of a small shop with one door. If a thousand people crowd in at once and just stand there, genuine customers cannot get inside. A **Denial-of-Service (DoS)** attack does the same to a server: it sends so much traffic, or such expensive requests, that the service slows down or falls over. When the traffic comes from thousands of hijacked devices instead of one machine, it is called a **Distributed DoS (DDoS)**, and it is much harder to block because there is no single source to ban. These devices together are called a **botnet**.

There are three common flavours: **volumetric** attacks that simply fill the pipe with data, **protocol** attacks such as a SYN flood that exhaust connection tables, and **application-layer** attacks such as an HTTP flood that keep a web app busy with heavy requests.

### Real-world example: the Dyn attack (October 2016)

On 21 October 2016, the DNS provider Dyn was hit by a huge DDoS attack driven by the **Mirai** botnet, which was built from poorly secured internet-connected devices such as cameras and home routers. Because many popular sites relied on Dyn to translate names into IP addresses, large parts of the internet became hard to reach for users, especially on the US east coast. Well-known services such as Twitter, Reddit and Netflix were affected. The sites themselves were fine; people just could not find them.

### Impact

1. Downtime and lost revenue for businesses that depend on being online.
2. Damage to customer trust and brand reputation.
3. Sometimes used as a smokescreen while attackers try something else, such as a break-in.
4. Extra cost for emergency response, extra bandwidth and customer support.

### Three mitigation strategies

1. **Use upstream DDoS protection.** A CDN or a scrubbing service absorbs and filters huge traffic before it reaches your own servers.
2. **Rate limiting and traffic filtering.** Limit how many requests one client can make, and use firewall rules and SYN cookies to drop obviously abusive traffic.
3. **Plan for it.** Add redundancy (more than one server or region), keep spare capacity, and write a clear incident response plan so the team knows who does what when an attack starts.

## 3. Man-in-the-Middle (MITM) Attacks

### How it works

Imagine passing a note to a friend through a stranger who secretly reads it, changes a word, and then hands it on. Neither of you notices. In a MITM attack the attacker sits between two parties and can read or modify what passes through. On a local network this can be done with **ARP spoofing**. On public Wi-Fi the attacker can set up a fake hotspot, often called an **evil twin**, with a name like the real one. Other tricks include **SSL stripping**, which pushes a user from HTTPS down to plain HTTP, and the use of fraudulent security certificates.

### Real-world example: DigiNotar (2011)

DigiNotar was a Dutch certificate authority, a company that vouches that a website's certificate is genuine. In 2011 attackers broke into it and issued fake certificates for many domains, including Google. Those fake certificates let attackers silently intercept encrypted traffic, and the investigation by Fox-IT found that a very large number of users, mostly in Iran, were exposed to it. Browsers eventually stopped trusting DigiNotar and the company went bankrupt. The lesson is that encryption is only as trustworthy as the system that issues the certificates.

### Impact

1. Stolen passwords, banking details and session cookies.
2. Attackers can alter data in transit, for example changing a payment account number.
3. Loss of privacy, since private messages and browsing can be read.
4. Very hard for a normal user to notice while it is happening.

### Three mitigation strategies

1. **Use HTTPS/TLS everywhere, with HSTS.** HSTS tells browsers to always use HTTPS, which defeats SSL stripping. Never ignore certificate warnings.
2. **Avoid untrusted Wi-Fi, or use a VPN.** If you must use public Wi-Fi, a VPN encrypts your traffic before it leaves your device.
3. **Harden the local network.** Use switch features such as Dynamic ARP Inspection and port security, and strong authentication such as 802.1X and multi-factor authentication, so a stolen password alone is not enough.

## 4. IP Spoofing

### How it works

Every network packet carries a source address, like the return address on an envelope. The internet does not check by default that this address is honest. In **IP spoofing** the attacker writes a fake source address on the packet. This is useful to them in three ways: to hide who they are, to trick systems that trust certain IP addresses, and, most importantly, to run **reflection and amplification** attacks, where a small spoofed request makes a server send a huge reply to the victim.

### Real-world example: GitHub (February 2018)

On 28 February 2018, GitHub was hit by what was then the largest DDoS attack on record, peaking at about 1.35 Tbps. Attackers sent small requests to exposed memcached servers while spoofing GitHub's IP address as the sender. The memcached servers then sent enormous replies to GitHub. GitHub moved its traffic to a DDoS protection provider and the disruption lasted under ten minutes. It shows how spoofing turns other people's misconfigured servers into weapons.

### Impact

1. Makes DDoS attacks far more powerful through amplification.
2. Makes it hard to trace the real attacker.
3. Can bypass weak security rules that trust an IP address, such as allowlists.
4. Innocent third parties get blamed or flooded with unwanted replies.

### Three mitigation strategies

1. **Ingress and egress filtering (BCP 38).** Routers should drop packets that arrive with a source address that cannot possibly be valid from that side of the network (RFC 2827).
2. **Never trust an IP address alone.** Use real authentication such as keys, tokens or certificates instead of "allow this IP" rules.
3. **Lock down amplifiers and watch traffic.** Disable unneeded UDP services such as public memcached, and use an IDS/IPS to spot unusual traffic patterns.

## 5. DNS Poisoning (DNS Spoofing)

### How it works

DNS is the phone book of the internet: it turns a name like example.com into an IP address. To save time, DNS servers keep recent answers in a **cache**. In **DNS poisoning** the attacker manages to slip a false answer into that cache. After that, everyone using that resolver who asks for the site is silently sent to the attacker's server, which may be a perfect copy of the real login page.

### Real-world example: the Kaminsky flaw (2008) and DNS hijacking campaigns

In 2008 researcher Dan Kaminsky disclosed a serious weakness in how many DNS servers handled queries. It made cache poisoning fast and practical, and software vendors rushed out coordinated patches. More recently, CISA's alert AA19-024A (2019) warned about a global DNS infrastructure hijacking campaign in which attackers changed DNS records of organisations to redirect traffic and capture credentials. That alert describes record tampering, which is closely related to poisoning: in both cases users are quietly sent to the wrong place.

### Impact

1. Phishing at scale, since the address bar can show the real domain name.
2. Credential theft and malware delivery from a "trusted" site.
3. Email interception if the attack targets mail records.
4. Long clean-up time, because bad cached answers can persist until they expire.

### Three mitigation strategies

1. **Deploy DNSSEC.** It adds digital signatures to DNS records so resolvers can detect forged answers (see NIST SP 800-81-2).
2. **Patch and harden resolvers.** Keep DNS software updated, use random source ports and transaction IDs, and do not allow open recursion for outsiders.
3. **Protect your domain account.** Use registrar lock and multi-factor authentication, and consider encrypted DNS (DoT/DoH) with a trusted resolver.

## 6. Comparison of the Four Threats

| Threat | Attack vector | Who is at risk | Difficulty to execute | Ease of mitigation |
|---|---|---|---|---|
| DoS/DDoS | Floods bandwidth, connections or app resources, often via a botnet | Websites, online services, DNS providers, e-commerce | Low to medium (attack services can be rented) | Medium: needs paid protection and planning |
| MITM | ARP spoofing, evil twin Wi-Fi, SSL stripping, rogue certificates | Users on public Wi-Fi, online banking and login users | Medium | Easy to medium: HTTPS, HSTS, VPN |
| IP spoofing | Forged source address in packet headers | Any internet host, mainly DDoS victims and IP-trusting systems | Medium (needs raw packet control) | Medium: depends on ISPs filtering (BCP 38) |
| DNS poisoning | False records injected into a DNS cache or zone | Users of the affected resolver, organisations and their customers | Medium to high | Medium: DNSSEC and patching |

## 7. Conclusion: Three Takeaways for a Network Administrator

1. **Defence needs layers.** No single tool stops all four threats. Combine filtering, encryption, authentication, patching and monitoring.
2. **Do the basics well.** Many incidents succeed because of exposed services, unpatched software, weak passwords or missing filtering, not because of exotic tricks.
3. **Prepare before it happens.** Keep backups, document an incident response plan, and test it, so that when an attack comes the team reacts calmly instead of improvising.

## 8. References

1. CISA. "Understanding Denial-of-Service Attacks" (Security Tip ST04-015). cisa.gov.
2. Dyn. "Dyn Analysis Summary Of Friday October 21 Attack" (2016). Dyn company blog.
3. GitHub Engineering. "February 28th DDoS Incident Report" (2018). github.blog.
4. Fox-IT. "Black Tulip: Report of the investigation into the DigiNotar Certificate Authority breach" (2012).
5. IETF. RFC 2827 / BCP 38, "Network Ingress Filtering: Defeating Denial of Service Attacks which employ IP Source Address Spoofing" (2000). rfc-editor.org.
6. CISA. Alert AA19-024A, "DNS Infrastructure Hijacking Campaign" (2019). cisa.gov.
7. NIST. Special Publication 800-81-2, "Secure Domain Name System (DNS) Deployment Guide" (2013). nist.gov.
8. NIST. Special Publication 800-52 Rev. 2, "Guidelines for the Selection, Configuration, and Use of TLS Implementations" (2019). nist.gov.

# Social Engineering Attacks
### Phishing, pretexting and baiting: how people get tricked and how to prevent it

*Prepared by: Anuj Gusain | Oasis Infobyte SIP | Security Analyst Track | Task 5 (Research Report)*

## 1. Introduction

Social engineering is the art of tricking people instead of hacking machines. The attacker does not try to break the lock; they convince someone to hand over the key. They play on trust, fear, curiosity, urgency and the simple human wish to be helpful. This is why it is considered one of the most effective attack vectors: firewalls and antivirus cannot stop a person who willingly shares a password. Verizon's Data Breach Investigations Report has repeatedly found that the human element is involved in well over half of all breaches (68% in the 2024 edition). In this report I cover **phishing**, **pretexting** and **baiting**, plus **quid pro quo** as a bonus. For each I explain how it works, look at a real case, and list practical prevention steps. I wrote it as a learner, in plain language.

## 2. Phishing

### What it is and how it works

Phishing means sending a message that looks like it comes from a trusted source, such as a bank, a boss or a delivery company, to make the victim click a link, open a file or share credentials. The message usually creates urgency ("your account will be locked in 24 hours"). The link leads to a fake login page that copies the real one, and anything typed there goes straight to the attacker.

### Types of phishing

1. **Spear phishing:** a targeted email written for one person or a small group, using personal details such as their name, job and colleagues.
2. **Whaling:** spear phishing aimed at senior executives, since they have the most access and authority.
3. **Vishing (voice phishing):** the attack happens over a phone call, for example a fake bank officer asking for an OTP.
4. **Smishing (SMS phishing):** the bait arrives as a text message with a malicious link.

### Case study: RSA SecurID breach (2011)

In March 2011, the security company RSA disclosed that it had been the victim of an advanced attack. According to RSA's own write-up, the attackers sent spear phishing emails to a small group of employees, with a spreadsheet attached that carried a title about a recruitment plan. When an employee opened it, hidden code exploited a software vulnerability and gave the attackers a foothold. From there they moved through the network and stole information related to RSA's SecurID authentication products. The lesson is that one believable email to one employee was enough to compromise a major security vendor.

### Four prevention recommendations

1. **Check before you click.** Look at the sender address, hover over links to see the real destination, and be suspicious of urgency and unexpected attachments.
2. **Use multi-factor authentication (MFA).** Even if a password is stolen, the attacker still cannot log in easily.
3. **Use email filtering and keep software updated.** Spam and attachment filters catch many attempts, and patches close the holes that malicious files try to use.
4. **Report, do not ignore.** Give staff an easy way to report suspicious emails so that the security team can warn everyone else.

## 3. Pretexting

### What it is and how an attacker builds a false scenario

Pretexting means inventing a believable story, the "pretext", to get information or access. Unlike a mass phishing email, it is more like acting. The attacker first researches the target using LinkedIn, company websites and social media. Then they pick a role such as IT helpdesk, new employee, auditor or vendor, and build a story that explains why they need something, for instance "I am from IT and I need to verify your login because of a system upgrade." Because the story fits the situation, the victim cooperates.

### Case study: Twitter hack (July 2020)

In July 2020, the accounts of many well-known people were used to post a bitcoin scam. Twitter said that attackers targeted its employees with a phone-based spear phishing campaign, and the New York Department of Financial Services later described how the callers posed as IT staff to get employees to enter their credentials on a fake page. Once they had access to internal tools, they took control of more than a hundred accounts in total. No complicated hacking was needed; a confident phone call with a good story was enough.

### Three prevention measures

1. **Verify identity through a second channel.** If someone calls asking for credentials or access, hang up and call back using the official number from the company directory.
2. **Set clear rules.** IT staff should never ask for passwords over the phone, and sensitive requests should need approval from a manager or a written ticket.
3. **Limit what one person can do.** Use least-privilege access and hardware security keys, so that one tricked employee cannot unlock critical systems.

## 4. Baiting

### What it is

Baiting works by offering something tempting, which makes curiosity or greed do the attacker's work. It comes in two forms:

1. **Physical baiting:** infected USB drives or CDs left in car parks, lobbies or toilets, sometimes with labels such as "Salary 2024" to tempt someone into plugging them in.
2. **Digital baiting:** fake download buttons, free movies, cracked software, and "free gift" ads that install malware when clicked.

### Case study: the infected flash drive at a US military base (2008)

In 2008, according to former US Deputy Defense Secretary William Lynn, malicious code spread within US military networks after an infected flash drive was inserted into a laptop at a base in the Middle East. The code, known as agent.btz, then spread across classified and unclassified systems, and the incident led to a ban on removable drives and a major rethink of the military's cyber defences. A separate 2016 University of Illinois experiment dropped around 300 USB drives on a campus and found that roughly 45% of them led someone to open a file, which shows how well the bait works on ordinary people.

### Three prevention measures

1. **Never plug in unknown devices.** Hand found USB drives to the IT or security team instead of testing them.
2. **Control the ports.** Disable autorun, restrict USB storage through policy, and scan all removable media with endpoint protection.
3. **Download only from official sources.** Avoid cracked software and "free" offers, and use a browser or DNS filter that blocks known malicious sites.

## 5. Bonus: Quid Pro Quo

In a quid pro quo attack the attacker offers a service or benefit in exchange for information or access. A common version is a caller who pretends to be from tech support and randomly dials numbers until they reach someone who really has a problem. They then "help" the person, and in the process ask them to disable antivirus, install a remote-access tool or share a password. The victim feels they got real help, so they rarely suspect anything.

1. **Prevention 1:** Only accept support through channels you started yourself, such as the official helpdesk.
2. **Prevention 2:** Never share passwords or install remote-access software for an unsolicited caller, and report the call to your security team.

## 6. Comparison Table

| Attack type | Primary target | Psychological lever exploited | Best countermeasure |
|---|---|---|---|
| Phishing | Email, SMS and phone users; executives in whaling | Urgency, fear, trust in a known brand or boss | MFA plus checking sender and link before clicking |
| Pretexting | Employees with access: helpdesk, finance, HR | Authority and the wish to be helpful | Verify identity through a second, official channel |
| Baiting | Curious users and staff in shared spaces | Curiosity and greed (something free) | Never plug in unknown devices; restrict USB and downloads |
| Quid pro quo | People with a real or perceived tech problem | Reciprocity: help is given, so help is returned | Use only official support channels |

## 7. Organisational Recommendations: Security Awareness Training Checklist

1. **Train everyone regularly.** Run short sessions when people join and refresh them at least every year, using real examples such as the cases in this report.
2. **Run phishing simulations.** Send safe test emails, track who clicks, and teach instead of punish.
3. **Make reporting easy.** Provide a one-click "report phishing" button and thank people who report, even for false alarms.
4. **Write clear verification rules.** Define how to confirm calls, payment changes and access requests, and no one should feel rude for following them.
5. **Back training with technology.** Enforce MFA, email filtering, USB controls and least-privilege access so that one mistake does not become a breach.

## 8. References

1. Verizon. "2024 Data Breach Investigations Report". verizon.com/business/resources/reports/dbir. (Check the latest edition for updated figures.)
2. CISA. "Avoiding Social Engineering and Phishing Attacks" (Security Tip ST04-014). cisa.gov.
3. Rivner, U. (RSA). "Anatomy of an Attack" (April 2011). RSA blog.
4. New York State Department of Financial Services. "Report on Twitter's July 2020 Cyber Incident" (October 2020). dfs.ny.gov.
5. Lynn, W. J. III. "Defending a New Domain: The Pentagon's Cyberstrategy". Foreign Affairs, September/October 2010.
6. Tischer, M. et al. "Users Really Do Plug in USB Drives They Find". IEEE Symposium on Security and Privacy, 2016.

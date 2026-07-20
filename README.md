# Active Directory User Reporting with PowerShell

## Project Overview

This project demonstrates how to automate Active Directory reporting using PowerShell in a Windows Server environment.

Instead of manually reviewing users through Active Directory Users and Computers (ADUC), the script generates multiple CSV reports and a dashboard summary, providing administrators with quick visibility into the health of the Active Directory environment.

---

## Project Objectives

This project automates the collection of Active Directory information by generating reports for:

- All Active Directory Users
- Disabled User Accounts
- Inactive User Accounts
- Locked-Out Accounts
- Password Never Exires Accounts
- Domain Admins Group Members
- Active Directory Dashboard Summary

---

## Technologies Used

- Windows Server 2022
- Active Directory Domain Services (AD DS)
- Windows PowerShell 7.1
- Active Directory PowerShell Module
- CSV Reporting

---

## Project Structure

```text
03-AD-User-Reporting
│
├── Reports
│   ├── ActiveDirectoryDashboard.csv
│   ├── AdminUsers.csv
│   ├── AllUsers.csv
│   ├── DisabledUsers.csv
│   ├── InactiveUsers.csv
│   ├── LockedOutUsers.csv
│   └── PasswordNeverExpires.csv
│
├── Scripts
│   └── AD-Reporting.ps1
│
├── Screenshots
│   ├── 01-Script-Execution.png
│   ├── 02-All-Users-Report.png
│   ├── 03-Disabled-Users.png
│   ├── 04-Inactive-Users.png
│   ├── 05-Locked-Accounts.png
│   ├── 06-Password-Never-Expires.png
│   ├── 07-Domain-Admins.png
│   ├── 08-Reports-Folder.png
│   └── 09-Dashboard-Summary.png
│
└── README.md
```

---

## Reports Generated

The PowerShell script automatically creates the following reports:

| Report | Description |
|---------|-------------|
| AllUsers.csv | Lists every Active Directory user |
| DisabledUsers.csv | Lists disabled accounts |
| InactiveUsers.csv | Lists users inactive for more than 30 days |
| LockedOutUsers.csv | Lists locked user accounts |
| PasswordNeverExpires.csv | Lists users whose passwords never expire |
| AdminUsers.csv | Lists members of the Domain Admins group |
| ActiveDirectoryDashboard.csv | Summary of key Active Directory statistics |

---

## Dashboard Summary

The script displays a dashboard in PowerShell showing:

- Total Users
- Enabled Users
- Disabled Users
- Inactive Users
- Locked Accounts
- Password Never Expires
- Domain Admins

The same summary is also exported to:

```text
ActiveDirectoryDashboard.csv
```

---

## How to Run

Open Windows PowerShell as Administrator.

Navigate to the Scripts folder.

```powershell
cd C:\PowerShell-Automation\03-AD-User-Reporting\Scripts
```

Run the script.

```powershell
.\AD-Reporting.ps1
```

After execution, all reports will be generated automatically inside the Reports folder.

---

## Screenshots

### Script Execution

![Script Execution](Screenshots/01-Script-Execution.png)

### All Users Report

![All Users](Screenshots/02-All-Users-Report.png)

### Disabled Users

![Disabled Users](Screenshots/03-Disabled-Users.png)

### Inactive Users

![Inactive Users](Screenshots/04-Inactive-Users.png)

### Locked Accounts

![Locked Accounts](Screenshots/05-Locked-Accounts.png)

### Password Never Expires

![Password Never Expires](Screenshots/06-Password-Never-Expires.png)

### Domain Admins

![Domain Admins](Screenshots/07-Domain-Admins.png)

### Reports Folder

![Reports Folder](Screenshots/08-Reports-Folder.png)

### Dashboard Summary

![Dashboard Summary](Screenshots/09-Dashboard-Summary.png)

---

## Skills Demonstrated

- Active Directory Administration
- PowerShell Automation
- Windows Server Administration
- User Reporting
- Security Auditing
- CSV Data Export
- Active Directory PowerShell Module
- IT Infrastructure Automation

---

## Learning Outcomes

Through this project I learned how to:

- Automate repetitive administrative tasks using PowerShell
- Generate enterprise-ready Active Directory reports
- Improve visibility into user account status
- Export structured data for auditing and compliance
- Organize PowerShell projects using a professional folder structure

---

## Author

**Michael Okwuora**

Systems & IT Support Engineer | Windows Server | Active Directory | Microsoft 365 | PowerShell | IT Infrastructure

---

## License

This project is provided for educational and portfolio purposes.

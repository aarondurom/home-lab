# home-lab

Windows Server 2025 Active Directory lab built in VirtualBox.

## Setup
- **DC01** — Windows Server 2025. Domain controller for `lab.local`, running AD DS and DNS.
- **CLIENT01** — Windows 11 Pro, joined to the domain.

## What's here
`New-Starters.ps1` — bulk-creates AD users from a CSV. Places each one in the right OU, sets a password with change-at-next-logon, and adds them to their department's security group. Per-user error handling so one failure doesn't stop the run.

## Built so far
- Domain controller promotion, DNS, static IP
- OU structure by department (Sales, IT, Finance)
- Users and global security groups
- Group Policy: 12-character minimum password, 5-attempt account lockout
- Windows 11 client joined to the domain and verified with a domain user login

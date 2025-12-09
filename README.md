 AUTOMATIC LINUX UPDATE + EMAIL NOTIFICATION SCRIPT
===============================================================

DESCRIPTION
-----------
This Bash script automatically:
 - Checks for available system updates
 - Installs the updates (apt update && apt upgrade)
 - Generates a plain-text report
 - Sends it to you by email using mutt + msmtp
 - Can be run manually or scheduled with cron

Perfect for servers, remote machines, or lazy admins.

---------------------------------------------------------------

REQUIREMENTS
------------
- Debian / Ubuntu / Linux Mint (APT-based distros)
- mutt installed:
    sudo apt install mutt
- msmtp installed (acts as the SMTP sender for mutt):
    sudo apt install msmtp msmtp-mta
- Script must run as root for apt operations

---------------------------------------------------------------

INSTALLATION
------------

1) Clone the repository:
    git clone https://github.com/TON_USER/TON_REPO.git
    cd TON_REPO

2) Make the script executable:
    chmod +x script_maj.bash

3) (Optional) Move it system-wide:
    sudo cp script_maj.bash /usr/local/bin/

4) Edit the script to configure:
    - Destination email address
    - Log file path
    - Hostname (optional)

---------------------------------------------------------------

EMAIL SENDING SETUP (IMPORTANT)
===============================

Mutt alone CANNOT send emails.
It requires a backend SMTP program like msmtp.

This script uses:
    mutt  --->  msmtp  --->  SMTP server (Gmail, Outlook, etc.)

---------------------------------------------------------------

MSMTP CONFIGURATION
-------------------

1) Create ~/.msmtprc:

Example for Gmail:

    account default
    host smtp.gmail.com
    port 587
    auth on
    tls on
    tls_starttls on
    user YOUR_EMAIL@gmail.com
    password "APP_PASSWORD"
    from YOUR_EMAIL@gmail.com

Example for Outlook/Hotmail:

    account default
    host smtp.office365.com
    port 587
    auth on
    tls on
    tls_starttls on
    user YOUR_EMAIL@outlook.com
    password "YOUR_PASSWORD"
    from YOUR_EMAIL@outlook.com

2) Secure the config:
    chmod 600 ~/.msmtprc

---------------------------------------------------------------

MUTT CONFIGURATION
------------------

Add these lines to ~/.muttrc:

    set sendmail="/usr/bin/msmtp"
    set use_from=yes
    set realname="Your Name"
    set from="your.email@example.com"

Mutt will now use msmtp to send emails properly.

---------------------------------------------------------------

TEST THE MAIL SYSTEM
--------------------

Before running the script, test your SMTP setup:

Test msmtp directly:
    echo "test via msmtp" | msmtp your.email@example.com

Test mutt:
    echo "test via mutt" | mutt -s "mail test" your.email@example.com

If you receive both → email system is OK.

---------------------------------------------------------------

MANUAL EXECUTION
----------------

Run the update script:

    ./script_maj.bash

---------------------------------------------------------------

CRON AUTOMATION (EVERY 3 DAYS AT 03:00)
---------------------------------------

Edit root's cron jobs:
    sudo crontab -e

Add:

    0 3 */3 * * /usr/local/bin/script_maj.bash

Cron will automatically:
 - check for updates
 - install updates
 - send an email report

---------------------------------------------------------------

EXAMPLE EMAIL REPORT
--------------------

Hostname: myserver
Date: 2025-01-01 03:00
Packages updated:
 - openssl
 - curl
 - libc6
Status: SUCCESS (0)

---------------------------------------------------------------

FUTURE IMPROVEMENTS
-------------------
 - Dry-run mode
 - HTML emails
 - GPG-signed reports
 - Python rewrite

===============================================================
END OF FILE
===============================================================


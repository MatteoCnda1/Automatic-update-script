#!/bin/bash

LOG_FILE="/var/log/update-check.log"
MAIL_TO="YOUR_MAIL"
HOSTNAME=$(hostname)
DATE=$(date '+%Y-%m-%d %H:%M:%S')

UPDATES=$(apt list --upgradable 2>/dev/null | grep -v "Listing..." )

if [ -z "$UPDATES" ]; then
    echo "[$DATE] Aucun package à mettre à jour." >> $LOG_FILE
    echo -e "[$DATE]\nAucune mise à jour disponible sur $HOSTNAME." | mutt -s "MAJ système : aucune update" $MAIL_TO
    exit 0
fi

apt update -y >/dev/null 2>&1
apt upgrade -y >/dev/null 2>&1
RET=$?

REPORT=$(cat << EOF
Rapport de mise à jour - $HOSTNAME
Date : $DATE

Packages mis à jour :
$UPDATES

Résultat de l'opération : $RET (0 = succès)
EOF
)


echo "[$DATE] Mise à jour effectuée. $RET" >> $LOG_FILE

echo "$REPORT" | mutt -s "MAJ système effectuée sur $HOSTNAME" $MAIL_TO


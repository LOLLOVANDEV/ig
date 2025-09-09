#!/bin/bash

# Variabili
USERNAME="tuo_username"
PASSWORD="tua_password"
TARGET_CONTENT_ID="123456"  # ID del contenuto che vuoi segnalare
REASON="violazione"  # Motivo della segnalazione (esempio: spam)

# Prima, fai il login e ottieni il cookie di sessione
curl -c cookies.txt -d "username=$USERNAME&password=$PASSWORD" -X POST https://www.instagram.com/accounts/login/

# Esegui una segnalazione per un singolo contenuto
curl -b cookies.txt -X POST https://www.instagram.com/reports/$TARGET_CONTENT_ID/ \
  -d "reason=$REASON"

# Loop per fare più segnalazioni
for i in {1..100}
do
  CONTENT_ID=$((RANDOM))  # Usa un ID casuale per il contenuto
  curl -b cookies.txt -X POST https://www.instagram.com/reports/$CONTENT_ID/ \
    -d "reason=$REASON"
  echo "Segnalazione $i inviata per content_id: $CONTENT_ID"
done

#!/bin/bash

# Create secure_vault directory in the user's home directory

SECURE_VAULT="$HOME/secure_vault"
mkdir -p "$SECURE_VAULT"

#Creating the required list of files

touch "$SECURE_VAULT/keys.txt"
touch "$SECURE_VAULT/secrets.txt"
touch "$SECURE_VAULT/logs.txt"

#Adding welcome messagevto each file

echo "Welcome to Keys Vault - Store your encryption keys securely" > "$VAULT_DIR/keys.txt"
echo "Welcome to Secrets Vault - Confidential data stored here" > "$VAULT_DIR/secrets.txt"
echo "Welcome to Logs Vault - System logs recorded here" > "$VAULT_DIR/logs.txt"

#Print a success message

echo "Successfully created a secured vualt at the $SECURE_VAULT directory"

#Listing the content of the $SECURE_VAULT directory in a long format

ls -l "$SECURE_VAULT"

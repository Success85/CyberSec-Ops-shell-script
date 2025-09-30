#!/bin/bash
SECURE_VAULT="$HOME/secure_vault"
SECRETS="$SECURE_VAULT/secrets.txt"
LOGS="$SECURE_VAULT/logs.txt"
KEYS="$SECURE_VAULT/keys.txt"

#Check if the vault directory exists or not

if [[ ! -d "$SECURE_VAULT" ]]; then
	echo "Error: $SECURE_VAULT does not exist. Run vault_setup.sh first."
	exit 1
fi

#Loop through the menu

while true; do 
	echo -e "\n===== Secure Vault Menu ====="
	echo "1) Add Secret"
	echo "2) Update Secret"
	echo "3) Add Log Entry"
	echo "4) Access Keys"
	echo "5) Exit"
	echo "=============================="
	read -p "Choose an option [1-5]: " choice

	case $choice in 
		1) #Add Secret 
			read -p "Enter new secret: " secret
			echo "$secret" >> "$SECRETS"
			echo "Secret added."
			;;
		2) #Update Secret
			read -p "Enter the secret to replace: " old_secret
			read -p "Enter the new secret: " new_secret
			if grep -q "$old_secret" "$SECRETS"; then
				sed -i "s/$old_secret/$new_secret/" "$SECRETS"
				echo "Secret Updated."
			else
				echo "No match found"
			fi
			;;
		3) #Add Log Entry
			read -p "Enter log message: " log_msg
			echo "$(date '+%Y-%m-%d %H:%M:%S') - $log_msg" >> "$LOGS"
			echo "Log entry added."
			;;
		4) #Access Keys
			echo "Access Denied"
			;;
		5) #Exit
			echo "Exiting Secure Vault..."
			break
			;;
		*) #Invalid input
			echo "Invalid option. Try again."
			;;
	esac
done

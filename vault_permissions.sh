#!/bin/bash
SECURE_VAULT="$HOME/secure_vault"

#Creating a funtion that handles the permission of the files in the secure_vault directory if it exists

update_permission(){
	local file=$1
	local default_permission=$2

	echo -n "Do you want to update permissions for $file? (y/n): "
	read choice

	if [[ "$choice" == "y" || "$choice" == "Y" ]]; then
		echo -n "Enter new permission (e.g., 600): "
		read perm

		if [[ -z "$perm" ]]; then
			perm=$default_permission
		fi
		chmod "$perm" "$SECURE_VAULT/$file"
		echo "Updated $file to permission $perm"
	else
		echo "Skipping $file"
	fi
}

#Checking if the step 1 was sucessful and vault directory was created

if [[ ! -d "$SECURE_VAULT" ]]; then
	echo "Error: $SECURE_VAULT does not exist. Run vault_setup.sh first"
	exit 1
fi

#Display the current permission of the secure vault directory
echo "Current permissions in $SECURE_VAULT:"
ls -l "$SECURE_VAULT"

#Update permissions for each file
update_permission "keys.txt" #600
update_permission "secrets.txt" #640
update_permission "logs.txt" #644

echo -e "\n Final file permissions:"
ls -l "$SECURE_VAULT"

#!/bin/bash

# Vault monitor

SECURE_VAULT="$HOME/secure_vault"
REPORT="./vault_report.txt"

# Check if vault exists
if [[ ! -d "$SECURE_VAULT" ]]; then
    echo "Error: $SECURE_VAULT does not exist. Run vault_setup.sh first."
    exit 1
fi

# Start report
echo "===== Secure Vault Report =====" > "$REPORT"
echo "Generated on: $(date)" >> "$REPORT"
echo "===============================" >> "$REPORT"

# Loop through files in secure_vault
for file in "$SECURE_VAULT"/*; do
    if [[ -f "$file" ]]; then
        filename=$(basename "$file")
        size_bytes=$(stat -c%s "$file")
        size_human=$(du -h "$file" | cut -f1)
        modified=$(stat -c%y "$file")
        perms=$(stat -c%A "$file")
        numeric_perms=$(stat -c%a "$file")

        echo -e "\nFile: $filename" >> "$REPORT"
        echo "Size: ${size_bytes} bytes (${size_human})" >> "$REPORT"
        echo "Last Modified: $modified" >> "$REPORT"
        echo "Permissions: $perms ($numeric_perms)" >> "$REPORT"

        if [[ "$numeric_perms" -gt 644 ]]; then
            echo "⚠️ SECURITY RISK DETECTED" >> "$REPORT"
        fi
    fi
done

echo -e "\nVault monitoring report created: $REPORT"

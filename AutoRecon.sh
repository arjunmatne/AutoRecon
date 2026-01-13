#!/bin/bash

echo "=============================="
echo "      AutoRecon Script        "
echo "=============================="

read -p "Enter target IP or domain: " target

echo "[+] Checking if target is alive..."
ping -c 2 $target > /dev/null

if [ $? -ne 0 ]; then
    echo "[-] Target is not reachable"
    exit 1
fi

echo "[+] Target is alive"

echo "[+] Running Nmap scan..."
nmap -F $target > nmap_scan.txt

echo "[+] Running Whois..."
whois $target > whois_info.txt

echo "[+] Recon completed!"
echo "[+] Results saved in:"
echo "    - nmap_scan.txt"
echo "    - whois_info.txt"

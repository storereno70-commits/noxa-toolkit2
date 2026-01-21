#!/usr/bin/env python3
"""
NOXA Toolkit - Main Python Script
Untuk Netlify deployment
"""

import os
import sys
import json
import time
import socket
import threading
from datetime import datetime

class NoxaToolkit:
    def __init__(self):
        self.version = "3.2.1"
        self.config = self.load_config()
        
    def load_config(self):
        """Load configuration"""
        default_config = {
            "version": self.version,
            "max_threads": 1000,
            "default_duration": 300,
            "auto_update": True
        }
        
        try:
            with open("config.json", "r") as f:
                return json.load(f)
        except:
            return default_config
    
    def banner(self):
        """Display banner"""
        banner = f"""
╔═══════════════════════════════════════╗
║         NOXA TOOLKIT v{self.version}          ║
║   Advanced Network Testing Platform   ║
╚═══════════════════════════════════════╝
"""
        print(banner)
    
    def menu(self):
        """Main menu"""
        self.banner()
        
        while True:
            print("\n" + "="*50)
            print("MAIN MENU")
            print("="*50)
            print("[1] Test Connection")
            print("[2] Port Scanner")
            print("[3] Network Stress Test")
            print("[4] Generate Configuration")
            print("[5] Update Toolkit")
            print("[6] Exit")
            print("[7] Visit Web Dashboard")
            
            choice = input("\nSelect option: ").strip()
            
            if choice == "1":
                self.test_connection()
            elif choice == "2":
                self.port_scanner()
            elif choice == "3":
                self.stress_test()
            elif choice == "4":
                self.generate_config()
            elif choice == "5":
                self.update_toolkit()
            elif choice == "6":
                print("\n[+] Exiting...")
                sys.exit(0)
            elif choice == "7":
                print("\n[+] Web Dashboard: https://noxa-toolkit.netlify.app")
            else:
                print("[!] Invalid option")

    def test_connection(self):
        """Test connection to target"""
        target = input("Enter target IP/hostname: ").strip()
        port =
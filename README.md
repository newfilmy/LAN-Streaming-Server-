# 🎬 Termux Movie Library

<p align="center">
  <b>A Lightweight Personal Media Streaming Server for Android</b>
  <br>
  Powered by Termux, PHP & Nginx
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android-green?style=for-the-badge&logo=android" alt="Android">
  <img src="https://img.shields.io/badge/Powered%20By-Termux-black?style=for-the-badge" alt="Termux">
  <img src="https://img.shields.io/badge/PHP-8.x-777BB4?style=for-the-badge&logo=php&logoColor=white" alt="PHP">
  <img src="https://img.shields.io/badge/Server-Nginx-009639?style=for-the-badge&logo=nginx&logoColor=white" alt="Nginx">
</p>

---

## 📖 About

A lightweight personal video streaming server powered by **Termux, PHP, and Nginx**.

Turn your Android smartphone into a personal media server and stream locally stored movies and videos over your Wi-Fi network.

Access your personal Movie Library from Windows, Android, or any device with a modern web browser — without transferring video files between devices.

---

## 📑 Table of Contents

- [✨ Features](#-features)
- [🛠 Requirements](#-requirements)
- [📦 Installation](#-installation)
- [🚀 Start the Server](#-start-the-server)
- [🌐 Access From Other Devices](#-access-from-other-devices)
- [▶ How to Use](#-how-to-use)
- [🔍 Troubleshooting](#-troubleshooting)
- [🔐 Security Notes](#-security-notes)
- [🧩 Architecture](#-architecture)
- [📄 License](#-license)

---

## ✨ Features

| Feature | Description |
|---|---|
| 🎬 Automatic Detection | Automatically detects supported video files |
| 📁 File Information | Displays filenames and file sizes |
| 🔢 Natural Sorting | Sorts videos alphabetically and naturally |
| ▶ Browser Playback | Plays videos directly in the browser |
| 📡 Direct Streaming | Streams videos through Nginx |
| 📱 Android VLC | Opens videos in VLC using Android Intent |
| 💻 Cross-Platform | Accessible from Windows, Android, and other devices |
| 🌙 Dark Interface | Clean, responsive dark-themed interface |
| ⚡ HTTP Range | Supports seeking through HTTP Range Requests |

---

## 🛠 Requirements

### 📱 Android Host Device

- Android Smartphone
- Termux
- PHP
- Nginx
- Termux Storage Permission

### 💻 Client Devices

- Modern Web Browser
- Same Wi-Fi Network as the Android Host
- VLC Media Player (for Android VLC integration)

---

## 📦 Installation

### 1. Install Required Packages

Open Termux and execute:

```bash
pkg update && pkg upgrade -y
pkg install php nginx curl -y

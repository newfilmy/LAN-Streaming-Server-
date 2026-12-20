🎬 **Termux** Movie Library

A lightweight personal video streaming server powered by Termux, PHP, and Nginx.

Stream your locally stored movies and videos over a Wi-Fi network using any device with a web browser.

✨ Features

- 🎬 Automatic video file detection.
- 📁 Displays video filenames and file sizes.
- 🔢 Natural alphabetical sorting.
- ▶ Browser-based video playback.
- 📡 Direct video streaming through Nginx.
- 📱 Android VLC integration using Android Intent.
- 💻 Compatible with Windows, Android, and other devices through browser playback.
- 🌙 Dark-themed responsive interface.
- ⚡ HTTP Range support for video seeking.

🛠 Requirements

On the Android host device:

- Android smartphone.
- Termux.
- PHP.
- Nginx.
- Termux storage permission.

On client devices:

- A modern web browser.
- Same Wi-Fi network as the Android host.
- VLC Media Player for Android VLC integration.

📦 Installation

1. Install Termux Packages

Open Termux and execute:

pkg update && pkg upgrade -y
pkg install php nginx curl -y

2. Grant Storage Permission

termux-setup-storage

Allow storage access when Android asks.

3. Create Project Directory

mkdir -p ~/storage/shared/phpServer

4. Add Your Videos

Copy your video files into:

Internal Storage/
└── phpServer/
    ├── movie1.mkv
    ├── movie2.mp4
    └── episode3.mkv

Supported formats:

- MKV
- MP4
- WEBM
- M4V
- MOV

5. Configure Nginx

Open the configuration file:

nano $PREFIX/etc/nginx/nginx.conf

Use the following configuration:

worker_processes 1;

events {
    worker_connections 1024;
}

http {

    include mime.types;

    default_type application/octet-stream;

    sendfile on;

    tcp_nopush on;

    tcp_nodelay on;

    keepalive_timeout 30;

    server {

        listen 8080;

        server_name localhost;

        location /videos/ {

            alias /storage/emulated/0/phpServer/;

            autoindex off;

            add_header Accept-Ranges bytes always;

            add_header Cache-Control "no-cache";

        }

        location /health {

            default_type text/plain;

            return 200 "Nginx is working!";

        }

    }

}

Test the configuration:

nginx -t

6. Create the Movie Library Script

Place the project's "stream.sh" file inside:

~/storage/shared/phpServer/

Make it executable:

chmod +x ~/storage/shared/phpServer/stream.sh

The script automatically generates "index.php", checks Nginx, and starts the PHP development server.

🚀 Start the Server

Execute:

cd ~/storage/shared/phpServer
bash stream.sh

When successful, the server will display:

================================
       MOVIE LIBRARY READY
================================

Browser: http://127.0.0.1:8000

Nginx:   http://127.0.0.1:8080

Keep Termux running while streaming.

🌐 Access From Other Devices

Connect your Android host and client devices to the same Wi-Fi network.

Find your Android device's local IP address from Android Wi-Fi settings.

For example:

192.168.21.152

Open the following address on another device:

http://192.168.21.152:8000

Your Movie Library should now appear.

▶ How to Use

Browser Play

Click Browser Play to play the selected video inside the browser.

Browser playback depends on the browser's supported video and audio codecs.

Open in VLC

On Android, click Open in VLC to send the video URL to VLC using Android Intent.

VLC must be installed.

On Windows, Browser Play is available. Directly launching VLC requires additional Windows application integration.

🔍 Troubleshooting

Movie Library Does Not Open

Check whether PHP is running:

curl http://127.0.0.1:8000

Nginx Is Not Working

Test:

nginx -t

Check:

curl http://127.0.0.1:8080/health

Expected output:

Nginx is working!

Video Does Not Play

Test direct video access:

http://ANDROID-IP:8080/videos/movie1.mkv

Check that:

- The video exists in the correct directory.
- Both devices are connected to the same network.
- Nginx is running.
- The filename and extension are correct.

Audio Does Not Work in Browser

Some browsers do not support audio codecs such as Dolby Digital Plus (E-AC-3).

Try VLC for better codec compatibility.

🔐 Security Notes

Important: This project is designed for personal local-network streaming.

- Anyone with network access to the exposed ports may access the Movie Library and available videos.
- The current version does not include user authentication.
- Do not expose the PHP development server directly to the public Internet.
- Do not share your public IP or expose ports without proper security configuration.
- Keep your Android and Termux environment updated.

🧩 Architecture

             ANDROID DEVICE
                  |
                TERMUX
                  |
          ┌───────┴────────┐
          |                |
       PHP SERVER       NGINX SERVER
       Port 8000        Port 8080
          |                |
          ▼                ▼
      MOVIE LIBRARY    VIDEO STREAMS
          |                |
          └───────┬────────┘
                  |
                WI-FI
                  |
          ┌───────┴────────┐
          |                |
        ANDROID          WINDOWS
        Browser          Browser
        VLC              Browser

📄 License

Specify your preferred license before publishing this project publicly.

---

Made with ❤️ using Termux, PHP, and Nginx.

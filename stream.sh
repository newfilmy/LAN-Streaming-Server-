#!/data/data/com.termux/files/usr/bin/bash

DIR="/storage/emulated/0/phpServer"

cd "$DIR" || exit 1

# Stop Caddy if it is using port 8000
pkill -x caddy 2>/dev/null || true

sleep 1

# Check Nginx
if ! curl -fsS http://127.0.0.1:8080/health >/dev/null 2>&1; then
    echo "Starting Nginx..."
    nginx || exit 1
fi

# Generate Movie Library
cat > index.php <<'PHP'
<?php

$extensions = ['mp4', 'mkv', 'webm', 'm4v', 'mov'];

$files = [];

foreach (scandir(__DIR__) as $file) {
    $path = __DIR__ . '/' . $file;

    if (
        is_file($path) &&
        !is_link($path) &&
        in_array(strtolower(pathinfo($file, PATHINFO_EXTENSION)), $extensions)
    ) {
        $files[] = $file;
    }
}

natcasesort($files);
$files = array_values($files);

$host = $_SERVER['HTTP_HOST'] ?? '127.0.0.1';
$host = preg_replace('/:\d+$/', '', $host);

$baseURL = "http://" . $host . ":8080/videos/";

function formatSize($bytes) {
    $units = ['B', 'KB', 'MB', 'GB', 'TB'];

    $i = 0;

    while ($bytes >= 1024 && $i < count($units) - 1) {
        $bytes /= 1024;
        $i++;
    }

    return round($bytes, 2) . ' ' . $units[$i];
}

$play = isset($_GET['play']) ? basename($_GET['play']) : null;

if ($play && in_array($play, $files, true)) {
    $videoURL = $baseURL . rawurlencode($play);
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title><?= htmlspecialchars($play) ?></title>

        <style>
            body {
                margin: 0;
                padding: 20px;
                background: #101014;
                color: white;
                font-family: system-ui, sans-serif;
            }

            .container {
                max-width: 1000px;
                margin: auto;
            }

            video {
                width: 100%;
                max-height: 75vh;
                background: black;
                border-radius: 12px;
            }

            a {
                color: #aaa;
                text-decoration: none;
            }
        </style>
    </head>

    <body>
        <div class="container">

            <p>
                <a href="/">← Back to Library</a>
            </p>

            <h3><?= htmlspecialchars($play) ?></h3>

            <video controls autoplay playsinline>
                <source src="<?= htmlspecialchars($videoURL) ?>">
            </video>

        </div>
    </body>
    </html>
    <?php
    exit;
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1">

<title>My Movie Library</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 20px;
    background: #101014;
    color: #eee;
    font-family: system-ui, sans-serif;
}

.container {
    max-width: 850px;
    margin: auto;
}

h2 {
    margin-bottom: 5px;
}

.subtitle {
    color: #888;
    font-size: 13px;
    margin-bottom: 25px;
}

.file {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 15px;
    margin-bottom: 10px;
    background: #1c1c23;
    border: 1px solid #30303a;
    border-radius: 10px;
}

.icon {
    font-size: 27px;
}

.info {
    flex: 1;
    min-width: 0;
}

.name {
    font-size: 14px;
    font-weight: 600;
    overflow-wrap: anywhere;
}

.size {
    color: #888;
    font-size: 12px;
    margin-top: 5px;
}

.actions {
    display: flex;
    gap: 7px;
}

button {
    border: 0;
    padding: 9px 12px;
    border-radius: 7px;
    cursor: pointer;
    font-size: 12px;
    font-weight: 600;
    white-space: nowrap;
}

.play {
    background: #e50914;
    color: white;
}

.copy {
    background: #30303b;
    color: white;
}

button:active {
    opacity: .7;
}

.empty {
    color: #888;
    text-align: center;
    padding: 50px 10px;
}

@media(max-width: 480px) {

    body {
        padding: 12px;
    }

    .file {
        gap: 8px;
        padding: 11px;
    }

    button {
        padding: 9px 8px;
        font-size: 11px;
    }

    .name {
        font-size: 12px;
    }

}

</style>
</head>

<body>

<div class="container">

    <h2>📁 My Movie Library</h2>

    <div class="subtitle">
        <?= count($files) ?> video files
    </div>

    <?php if (empty($files)): ?>

        <div class="empty">
            No video files found.
        </div>

    <?php endif; ?>

    <?php foreach ($files as $file):

        $url = $baseURL . rawurlencode($file);

        $size = filesize(__DIR__ . '/' . $file);

    ?>

    <div class="file">

        <div class="icon">🎬</div>

        <div class="info">

            <div class="name">
                <?= htmlspecialchars($file) ?>
            </div>

            <div class="size">
                <?= formatSize($size) ?>
            </div>

        </div>

        <div class="actions">

            <button class="play"
                onclick="location.href='?play=<?= rawurlencode($file) ?>'">
                ▶ Play
            </button>

            <button class="copy"
                data-url="<?= htmlspecialchars($url, ENT_QUOTES) ?>"
                onclick="copyLink(this)">
                🔗 Copy
            </button>

        </div>

    </div>

    <?php endforeach; ?>

</div>

<script>

async function copyLink(button) {

    const url = button.dataset.url;

    try {

        await navigator.clipboard.writeText(url);

    } catch (error) {

        const textarea = document.createElement('textarea');

        textarea.value = url;

        document.body.appendChild(textarea);

        textarea.select();

        document.execCommand('copy');

        textarea.remove();

    }

    const original = button.innerText;

    button.innerText = '✓ Copied';

    setTimeout(() => {
        button.innerText = original;
    }, 1500);

}

</script>

</body>
</html>
PHP

echo ""
echo "================================"
echo "       MOVIE LIBRARY"
echo "================================"
echo ""
echo "Browser: http://127.0.0.1:8000"
echo "Nginx:   http://127.0.0.1:8080"
echo ""
echo "Starting PHP Server..."
echo ""

php -S 0.0.0.0:8000 -t "$DIR"
# Browser URL Opener

A convenient bash script for quickly opening URLs and websites in your default browser with predefined shortcuts.

## Features

- **Predefined shortcuts** for popular websites (Google, GitHub, Stack Overflow, etc.)
- **Interactive mode** for continuous URL opening
- **Multi-URL support** to open several sites at once
- **Cross-platform compatibility** (macOS, Linux, Windows)
- **Auto-protocol detection** (adds http:// if missing)
- **Custom URL support** alongside shortcuts

## Usage

### Basic Usage
```bash
# Open a website using shortcut
./open_browser.sh google

# Open a custom URL
./open_browser.sh https://example.com

# Open without protocol (auto-adds http://)
./open_browser.sh example.com
```

### Interactive Mode
```bash
# Start interactive mode (no arguments)
./open_browser.sh
```

### Multiple URLs
```bash
# Open multiple sites at once
./open_browser.sh multi google github stackoverflow
```

### Help and Information
```bash
# Show available shortcuts
./open_browser.sh list

# Show help
./open_browser.sh help
```

## Available Shortcuts

The script includes shortcuts for:
- **Search & Info**: google, wikipedia, translate, weather, news
- **Development**: github, stackoverflow, localhost, local8080, local8000
- **Social**: twitter, linkedin, facebook, reddit
- **Productivity**: gmail, outlook, docs, drive, maps
- **Entertainment**: youtube, netflix, amazon
- **Custom**: tempo, memos, chatzalo, iihubslack

## Installation

1. Make the script executable:
```bash
chmod +x open_browser.sh
```

2. Optionally, add to your PATH for global access:
```bash
# Add to ~/.bashrc or ~/.zshrc
export PATH="$PATH:/path/to/script/directory"
```

## Browser Detection

The script automatically detects your operating system and uses the appropriate browser:
- **macOS**: Uses `open` command
- **Linux**: Tries Google Chrome, Firefox, Chromium, or xdg-open
- **Windows**: Uses `start` command

## Customization

To add your own shortcuts, edit the `URLS` associative array in the script:
```bash
declare -A URLS=(
    ["mysite"]="https://mywebsite.com"
    # ... other URLs
)
```
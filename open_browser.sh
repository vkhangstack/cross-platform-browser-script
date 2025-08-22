#!/bin/bash

# Pre-installed URL list with shortcuts
declare -A URLS=(
    ["google"]="https://www.google.com"
    ["github"]="https://github.com"
    ["stackoverflow"]="https://stackoverflow.com"
    ["youtube"]="https://www.youtube.com"
    ["reddit"]="https://www.reddit.com"
    ["twitter"]="https://twitter.com"
    ["linkedin"]="https://www.linkedin.com"
    ["facebook"]="https://www.facebook.com"
    ["amazon"]="https://www.amazon.com"
    ["netflix"]="https://www.netflix.com"
    ["gmail"]="https://mail.google.com"
    ["outlook"]="https://outlook.office365.com/mail/"
    ["news"]="https://news.ycombinator.com"
    ["weather"]="https://weather.com"
    ["docs"]="https://docs.google.com"
    ["drive"]="https://drive.google.com"
    ["maps"]="https://maps.google.com"
    ["translate"]="https://translate.google.com"
    ["wikipedia"]="https://www.wikipedia.org"
    ["localhost"]="http://localhost:3000"
    ["local8080"]="http://localhost:8080"
    ["local8000"]="http://localhost:8000"
    ["iihubslack"]="https://app.slack.com"
    ["tempo"]="https://tempo.phamvankhang.name.vn"
    ["memos"]="https://memos.vkhangstack.io.vn/"
    ["chatzalo"]="https://chat.zalo.me"
)

# Function to display available shortcuts
show_list() {
    echo "Available URL shortcuts:"
    echo "======================="
    for key in $(echo "${!URLS[@]}" | tr ' ' '\n' | sort); do
        printf "%-12s -> %s\n" "$key" "${URLS[$key]}"
    done
    echo ""
    echo "Usage examples:"
    echo "  $0 google"
    echo "  $0 github"
    echo "  $0 https://custom-url.com"
    echo "  $0 list    # Show this list"
}

# Function to open URL in browser
open_url() {
    local url="$1"
    
    # Check if URL is provided
    if [ -z "$url" ]; then
        echo "Usage: $0 <URL or shortcut>"
        echo "Use '$0 list' to see available shortcuts"
        exit 1
    fi
    
    # Show list if requested
    if [ "$url" = "list" ] || [ "$url" = "--list" ] || [ "$url" = "-l" ]; then
        show_list
        return 0
    fi
    
    # Check if it's a shortcut from our URL list
    if [[ -n "${URLS[$url]}" ]]; then
        url="${URLS[$url]}"
        echo "Using shortcut: $1 -> $url"
    else
        # Add http:// if no protocol specified and not a recognized URL
        if [[ ! "$url" =~ ^https?:// ]]; then
            url="http://$url"
        fi
    fi
    
    echo "Opening $url in browser..."
    
    # Detect operating system and open accordingly
    case "$(uname -s)" in
        Darwin*)
            # macOS
            open "$url"
            ;;
        Linux*)
            # Linux - try different browsers
            if command -v google-chrome &> /dev/null; then
                google-chrome "$url" &
            elif command -v firefox &> /dev/null; then
                firefox "$url" &
            elif command -v chromium-browser &> /dev/null; then
                chromium-browser "$url" &
            elif command -v xdg-open &> /dev/null; then
                xdg-open "$url" &
            else
                echo "No supported browser found"
                exit 1
            fi
            ;;
        CYGWIN*|MINGW32*|MSYS*|MINGW*)
            # Windows
            start "$url"
            ;;
        *)
            echo "Unsupported operating system"
            exit 1
            ;;
    esac
    
    echo "Browser opened successfully!"
}

# Function for interactive mode
interactive_mode() {
    echo "Interactive Mode - Browser URL Opener"
    echo "===================================="
    echo "Available shortcuts: ${!URLS[@]}"
    echo ""
    
    while true; do
        read -p "Enter URL or shortcut (or 'list' to see all, 'quit' to exit): " input
        
        case "$input" in
            "quit"|"exit"|"q")
                echo "Goodbye!"
                break
                ;;
            "list"|"l")
                show_list
                ;;
            "")
                echo "Please enter a URL or shortcut"
                ;;
            *)
                open_url "$input"
                echo ""
                ;;
        esac
    done
}

# Function to open multiple URLs
open_multiple() {
    shift  # Remove 'multi' from arguments
    for url in "$@"; do
        echo "Opening: $url"
        open_url "$url"
        sleep 1  # Small delay between opens
    done
}

# Main execution
case "$1" in
    "")
        # If no arguments provided, start interactive mode
        interactive_mode
        ;;
    "list"|"--list"|"-l")
        show_list
        ;;
    "multi")
        if [ $# -lt 2 ]; then
            echo "Usage: $0 multi <url1> <url2> ..."
            echo "Example: $0 multi google github stackoverflow"
        else
            open_multiple "$@"
        fi
        ;;
    "help"|"--help"|"-h")
        echo "Browser URL Opener"
        echo "=================="
        echo "Usage:"
        echo "  $0                    # Interactive mode"
        echo "  $0 <url/shortcut>     # Open single URL"
        echo "  $0 multi <urls...>    # Open multiple URLs"
        echo "  $0 list               # Show available shortcuts"
        echo "  $0 help               # Show this help"
        echo ""
        show_list
        ;;
    *)
        # Use provided argument as URL or shortcut
        open_url "$1"
        ;;
esac
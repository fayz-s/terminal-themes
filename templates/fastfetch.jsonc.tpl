{
    "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
    "logo": {
        "type": "small",
        "color": {
            "1": "magenta",
            "2": "cyan"
        }
    },
    "display": {
        "separator": " → ",
        "color": {
            "keys": "cyan",
            "title": "magenta"
        }
    },
    "modules": [
        {
            "type": "title",
            "format": "{user-name}@{host-name}",
            "key": "  "
        },
        "separator",
        {
            "type": "os",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰀵 \u001b[38;2;${PRIMARY_RGB}mOS"
        },
        {
            "type": "kernel",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰒓 \u001b[38;2;${PRIMARY_RGB}mKernel"
        },
        {
            "type": "uptime",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰅐 \u001b[38;2;${PRIMARY_RGB}mUptime"
        },
        {
            "type": "shell",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰞷 \u001b[38;2;${PRIMARY_RGB}mShell"
        },
        {
            "type": "terminal",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰄛 \u001b[38;2;${PRIMARY_RGB}mTerminal"
        },
        {
            "type": "cpu",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰻠 \u001b[38;2;${PRIMARY_RGB}mCPU"
        },
        {
            "type": "memory",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰍛 \u001b[38;2;${PRIMARY_RGB}mMemory"
        },
        {
            "type": "disk",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰋊 \u001b[38;2;${PRIMARY_RGB}mDisk",
            "folders": "/"
        },
        {
            "type": "battery",
            "key": "\u001b[38;2;${SECONDARY_RGB}m󰁹 \u001b[38;2;${PRIMARY_RGB}mBattery"
        },
        "separator",
        {
            "type": "colors",
            "symbol": "circle"
        }
    ]
}

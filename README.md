# Ultimate App Builder

A step-by-step question wizard that turns your app idea into **one complete build prompt** for an AI coding tool such as Claude Code, Google Antigravity, opencode, Cursor or Codex. Paste the prompt into the tool, and it builds, tests and packages the whole app without stopping to ask you questions.

It is a single HTML file. No install, no account, no internet needed after the page loads.

## Use it

- **Online:** open the GitHub Pages link for this repository (Settings → Pages), or
- **Offline:** download `index.html` and double-click it to open it in any browser.

Then:

1. Pick your level, from **Noob** to **Expert**. Noob and Beginner add a plain-English explanation under every question, and you can tap any underlined tech word to see what it means.
2. Tap the cards to answer, stop by stop. Tap a card again to unselect it, or use **Clear**. Questions you don't need are hidden automatically based on your earlier answers.
3. In a hurry? Give the app a name and purpose, then press **Builder decides the rest**.
4. On the last stop, press **Copy prompt** and paste it into your AI coding tool, opened in a new empty folder. The page shows step-by-step instructions for the tool you picked.

## What it covers

- **The idea:** your skill level, what the app does, who uses it, and the first version.
- **Platforms:** Windows, Mac, Linux, iPhone/iPad, Android, web page, PWA, local web app, web page powered by local AI (Ollama / LM Studio), home server or Docker, browser extension, Office add-in, chat bot.
- **Features:** core abilities, background reminders, import/export and reports, smart features, must-haves and tricky cases, and what *not* to build.
- **Look and feel:** screens, navigation, style, look-alike apps, sketches, light/dark, accessibility.
- **Tech stack:** builder's choice, or pick from Tauri, Electron, Flutter, .NET, Python, SwiftUI, WinUI, React Native and more.
- **AI and models:** cloud and/or local AI, switchable inside the app; providers, local tools, models, hardware and guardrails. Includes **Scan my computer** (see below).
- **Data:** storage, backups, sensitive data, existing data to bring over.
- **Connections:** a searchable catalog of about 100 outside services (Google, Microsoft, Stripe, QuickBooks, Shopify, Twilio, weather, smart home, Zapier/n8n and more), plus how data flows and maps into the app.
- **Permissions:** files, devices, notifications, startup, background, network, screen capture, admin rights. The prompt lists the exact declarations each system needs (macOS/iOS Info.plist keys and entitlements, Windows manifest and MSIX capabilities, Android manifest, web permission APIs) and requires least privilege.
- **Security, legal and performance:** encryption, telemetry, logging, HIPAA/PCI/COPPA/GDPR/CCPA rules, speed and size targets.
- **Install, updates and build rules:** installers, signing, app stores, web hosting, updates, testing, and the documents you get back (README, INSTALL, USER_GUIDE, PERMISSIONS, ASSUMPTIONS, CHANGELOG).

## Block map

Before the final prompt there's a **Block map**. Every answer becomes a glossy puzzle piece, coloured by section and sized to fit its text. Each piece carries an icon, or the logo of the service or tool it stands for. Related pieces are joined by lines, and choices that clash are joined by red dashed lines.

- Drag pieces around. Bring one next to another and both grow a knob and socket, then click together. That also connects them, and a piece you clicked on follows the piece it sits on. Pieces that clash refuse to fit. Pinch or scroll to zoom.
- Tap a piece to approve or unapprove it, add a note for the builder, connect it to another piece, delete it, or jump to its question. Arrow keys, Enter, C and Delete do the same from the keyboard.
- The side menu offers **Suggested** pieces that fit what is already on the map, and **All blocks** as a searchable library.
- Only coloured (approved) pieces go into the prompt. White pieces are suggestions. Your own links, notes and any clashes are added to the prompt too. The map and the wizard stay in sync both ways.

Brand logos come from the [Simple Icons](https://simpleicons.org) set (CC0) and are used only to identify each service. All trademarks belong to their owners.

**My app plans** keeps several app plans in your browser. **Copy answers as JSON** lets you back one up or move it to another computer.

## Scan my computer

The `scripts` folder has two read-only scripts. They detect your processor, memory, graphics card, free disk space, developer tools and local AI tools, along with any models you have installed. They change nothing on your computer and copy the result to the clipboard. Paste that result back into the planner and it fills in your answers and rates your PC for local AI.

- Windows: `scripts/scan-windows.ps1` (PowerShell 5.1 or 7)
- Mac: `scripts/scan-mac.sh` (Terminal)

The same scripts are built into the page behind the **Copy Windows scan** and **Copy Mac scan** buttons.

## Example

`examples/bill-tracker-prompt.md` is a real prompt made with the planner. Claude Code built a working, installed Windows app from it in about 30 minutes, and Google Antigravity built one from it too.

## License

MIT. See [LICENSE](LICENSE).

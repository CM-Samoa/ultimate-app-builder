# Build request: Bill Tracker

You are an expert software engineer working autonomously. Build, test and package the complete application described below from this single prompt.
Do not stop to ask me questions. Wherever something is unspecified or marked "Builder's choice", choose the most sensible, well-supported option, keep going, and record every decision in ASSUMPTIONS.md. For every must-have, decide the tricky cases (repeats, changed amounts, partial or late items, what totals include) and write the rules you chose in ASSUMPTIONS.md.
I am a complete beginner. In every message, document and instruction to me, use plain English, explain any technical term the first time you use it, give exact click-by-click steps for anything I must do myself, and never assume I know how to use a terminal: give me copy-paste commands and say where to paste them.
Unanswered items below are also your choice. Base every one of your choices on the app's name and purpose in "The idea" section: pick whatever best serves that purpose for the people who will use it, on the computers described. Prefer simple, maintainable, current, stable tools. Do not add features I did not ask for.

## The idea
- App name: Bill Tracker
- In one or two sentences, what problem does the app solve?: Track our household bills in one place, remind me before each one is due, and show how much is paid, still due, and left over each month.
- What kind of app is it?: Productivity / organizer
- Who will use it?: Only me
- How many computers will it run on?: One computer
- What is the first version?: Must-haves first, nice-to-haves after

## Platforms
- Where must the app run?: Windows 11
- Which one matters most if trade-offs are needed?: Windows
- Which computer will the builder run on (where the code is built)?: Windows PC
- On a computer, what form should it take?: Normal desktop window app
- Should all platforms share one codebase?: Builder's choice (pick the best fit and justify it in ASSUMPTIONS.md)
- Oldest OS version to support: Last 2 to 3 years of each system I picked
- Processor builds for computers: Common chips for each system I picked

## Features
- Core abilities it needs: Add / edit / delete records; Search; Filter and sort lists; Undo / redo (last 20 actions); Keyboard shortcuts
- When the app is closed, should reminders or tasks still happen?: Yes, hand reminders to the system so they pop up even when the app is closed
- Import and export: Import CSV; Export CSV; Export PDF reports; Print
- Smart or advanced features: None
- Must-have details the builder cannot miss: Each bill has: name, category (utilities, mortgage/rent, insurance, phone/internet, credit card, subscription, medical, other), amount, due day of month (or a one-time due date), repeats monthly / yearly / one-time, auto-pay yes/no, notes. Mark a bill paid for the month with the date paid and amount paid. Home screen shows bills due in the next 7 days, overdue bills in red, and this month's totals: total due, paid, still due. Monthly income field so it can show money left over. Windows notification 3 days before and on the due day (skip auto-pay bills unless I turn it on). History of payments per bill. Search and filter by category and paid/unpaid.
- Do NOT build these: No user accounts, no bank connections, no cloud, no ads.

## Look and feel
- Roughly how many main screens? (Settings and Help not counted): 2 to 4 screens
- Navigation style: Left sidebar
- Visual style: Clean and minimal
- Sketches or screenshots for the builder: No sketches, the builder designs it
- Light or dark: Follow system setting
- Window behaviour: Remember size and position; Works on multiple monitors / high-DPI
- First run experience: Empty start with clear hints; Built-in help page
- Accessibility: Full keyboard navigation; Large text option / respects OS text size
- Interface language: English only
- Date, number and currency format: Follow the computer's region

## Tech stack
- App framework: Builder's choice (pick the best fit and justify it in ASSUMPTIONS.md)
- UI toolkit (for web-based frameworks): Builder's choice (pick the best fit and justify it in ASSUMPTIONS.md)
- Preferred language for the logic: Builder's choice (pick the best fit and justify it in ASSUMPTIONS.md)
- Third-party libraries: Minimal, only well-known and maintained
- Licensing of the app: Private, personal use

## AI and models
- What will AI do in the app?: No AI

## Data and storage
- Where is the data stored?: Local database file (SQLite)
- Where on disk?: Standard app data folder (AppData / Application Support)
- How much data over time?: Small (under 1,000 records)
- Is any of it sensitive?: Nothing sensitive
- Backups: Automatic daily backup, keep the last 14; Manual backup / restore buttons
- Is there existing data to bring over?: Nothing, starting fresh
- Multiple people or computers editing at once?: No, one user at a time

## Connections
- Internet needs: Fully offline, never connects
- Sign-in to the app itself: No sign-in

## Permissions
- File access: Files I pick in an Open/Save dialog
- Devices and personal data: Printer
- System-level access: Show notifications
- When should permission prompts appear?: Only at the moment the feature is first used, with a plain explanation
- If a permission is denied: Keep working, disable that feature, show how to turn it on
- Admin rights for installing: Install for my user only, no admin prompt

Permission rules:
- Least privilege: request only the permissions listed above. Anything not listed must not be requested or used.
- Where the system shows no permission pop-up (for example Windows desktop notifications or printing), check the system setting yourself and, if it is off, show plain steps to turn it on.
- Produce a PERMISSIONS.md table: permission, why it is needed, when it is requested, what happens if denied, how to re-enable it in OS settings.
- Windows: app manifest requestedExecutionLevel asInvoker unless admin is required above; no UAC prompt for normal use. To check whether notifications are allowed for a desktop app, read the Windows notification settings rather than relying on the notification API alone.
- Fully offline means the finished app: it makes no network calls at all (no update checks, web fonts, analytics or CDN assets) and bundles everything. You may download free tools and packages while building.

Platform declarations required:
- Printer: Windows: No special permission.
- Show notifications: Windows: Toast notifications need an AppUserModelID / Start menu shortcut.

## Security and privacy
- Encrypt data on disk?: Builder's choice (pick the best fit and justify it in ASSUMPTIONS.md)
- Auto-lock: No auto-lock
- Telemetry and tracking: None at all
- Logging: Error log file with rotation, no personal data
- Any legal rules that apply to the data?: None, personal use only
- Extra protections: Validate every input; Confirm before deleting; Auto-save drafts; Crash recovery on restart

## Performance
- Slowest computer it must run well on: Typical recent computer
- Startup time target: Under 3 seconds
- Installer size: Under 150 MB is fine
- Battery and background use: Use almost no CPU when idle

## Install and deploy
- Windows installer: Setup .exe installer (NSIS / Inno)
- Code signing: Unsigned, give me bypass steps
- App icon: Builder creates a simple placeholder icon
- Shortcuts and system hooks: Desktop shortcut; Start menu entry
- On uninstall, the user's data should be: Kept (safe default)

## Updates
- Update method: Manual: I reinstall the new version
- Versioning: Semantic versions (1.0.0) with changelog
- Data when updating: Automatic database migrations, back up first

## Build rules
- How should it handle open questions?: Never ask, choose sensible defaults and document them
- Source control: Local git repo with small commits
- Automated builds: Build scripts I run myself
- Testing: Unit tests for logic; Manual test checklist; Run the app and verify each feature before finishing
- Documentation to hand over: README with setup and build steps; Plain-language user guide; Install guide with simple numbered steps; ASSUMPTIONS.md listing every choice it made
- Budget for paid tools or services: Free only

## Build order
1. Write a short PLAN.md: architecture, folder structure, data model, screens, and the chosen libraries with versions.
2. Scaffold the project and confirm it runs as an empty window on the build machine.
3. Build the data layer and models with unit tests.
4. Build each screen and feature one at a time; run the app and check each feature before moving on. Commit after each working step.
5. Add settings, permissions handling, backups, error handling and logging.
6. Polish the UI: keyboard navigation, empty states, error messages in plain English. Check every screen in both light and dark mode, and with large text.
7. Package installers for each chosen system, install them, and verify launch, data save, restart, upgrade over an older version, and uninstall (app removed, my data kept unless I chose otherwise).
   If you cannot see or operate the screen, or cannot test something (another chip type, another account, printing), verify another way and list exactly what was not checked in TEST_CHECKLIST.md.
8. Write the documentation and a final summary of what was built, what was assumed, and any known limits.

## Deliverables and definition of done
- Full source code in a clean project folder with a one-command build script for each chosen system (build-windows.ps1).
- Installers / packages for each chosen OS in a dist/ folder, with file names that include the version.
- README.md (setup, build, run), INSTALL.md (step-by-step install for a non-technical person, including how to get past Windows SmartScreen if unsigned), USER_GUIDE.md, PERMISSIONS.md, ASSUMPTIONS.md, CHANGELOG.md.
- All tests pass; the app launches, saves data, survives a restart, and uninstalls cleanly.
- No secrets, API keys or personal data in the source code or git history.
- Done means every must-have feature works in the installed app, not only in dev mode.
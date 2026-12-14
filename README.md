# CareDesk — Hospital Management Desktop
Independent C/GTK3 implementation inspired by https://github.com/Nandakishore-Menon/Hospital-Management-System (original authors credited there). Not a direct source port; no original database import. Educational demo only; use fictional data. No authentication, encryption, audit trail or clinical safeguards.

## macOS
Install Xcode command line tools (`xcode-select --install`) if needed and Homebrew, then `brew install gtk+3 sqlite pkg-config`. Open Terminal in this folder and run `make` then `./caredesk`. If pkg-config cannot locate SQLite, run `export PKG_CONFIG_PATH="$(brew --prefix sqlite)/lib/pkgconfig:$PKG_CONFIG_PATH"` before make.

## Ubuntu/Debian
`sudo apt install build-essential pkg-config libgtk-3-dev libsqlite3-dev`, then `make` and `./caredesk`.

## Windows
Install MSYS2 and open its UCRT64 terminal. Run `pacman -S --needed make mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-gtk3 mingw-w64-ucrt-x86_64-sqlite3 mingw-w64-ucrt-x86_64-pkgconf`. Navigate to the extracted folder and run `make`, then `./caredesk.exe` from UCRT64. Not a standalone installer.

## Usage
Register, select a row to edit or delete, search across ID/name/age/doctor/diagnosis/blood/status, and click column headers to sort. Status and measurements are free text. The SQLite database is created in the working directory; run from this folder so CSS and database are found. No sample records are included.

## Verification
GTK development libraries were unavailable in the creation environment, so the GUI has not been compiled or run. Suggested smoke test: add a fictional patient, search, edit, restart to verify persistence, delete and restart again.

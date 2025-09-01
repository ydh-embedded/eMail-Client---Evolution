# =============================================================================
# MANJARO LINUX - Evolution Installation Script
# Dateiname: install-evolution-manjaro.sh
# =============================================================================

#!/bin/bash

echo "🚀 Evolution Installation für Manjaro Linux"
echo "==========================================="

# Prüfe ob das Script als Root ausgeführt wird
if [[ $EUID -eq 0 ]]; then
   echo "❌ Bitte führe dieses Script NICHT als Root aus!"
   exit 1
fi

# System aktualisieren
echo "📦 Aktualisiere das System..."
sudo pacman -Syu --noconfirm || {
    echo "❌ Fehler beim System-Update"
    exit 1
}

# Evolution und Abhängigkeiten installieren
echo "📧 Installiere Evolution und Abhängigkeiten..."
sudo pacman -S --needed --noconfirm \
    evolution \
    evolution-data-server \
    evolution-ews \
    evolution-on \
    gvfs \
    gnome-keyring \
    libsecret \
    seahorse || {
    echo "❌ Fehler bei der Evolution Installation"
    exit 1
}

# Deutsche Rechtschreibprüfung
echo "🔤 Installiere deutsche Rechtschreibprüfung..."
sudo pacman -S --needed --noconfirm hunspell hunspell-de

# Dienste aktivieren
echo "⚙️  Konfiguriere Dienste..."
systemctl --user enable evolution-data-server
systemctl --user start evolution-data-server

echo "✅ Installation abgeschlossen!"
echo ""
echo "📧 Evolution wurde erfolgreich auf Manjaro installiert."
echo "Du kannst es über das Anwendungsmenü oder mit 'evolution' starten."
echo ""
echo "💡 Tipp: Beim ersten Start wirst du durch den Setup-Assistenten geführt."

# Frage ob Evolution gestartet werden soll
read -p "Möchtest du Evolution jetzt starten? (j/n): " start_evolution
if [[ $start_evolution =~ ^[Jj]$ ]]; then
    echo "🚀 Starte Evolution..."
    evolution &>/dev/null &
    disown
fi

echo "🎉 Fertig! Viel Spaß mit Evolution!"

# =============================================================================
# CACHYOS - Evolution Installation Script  
# Dateiname: install-evolution-cachyos.sh
# =============================================================================

#!/bin/bash

echo "🚀 Evolution Installation für CachyOS"
echo "====================================="

# Prüfe ob das Script als Root ausgeführt wird  
if [[ $EUID -eq 0 ]]; then
   echo "❌ Bitte führe dieses Script NICHT als Root aus!"
   exit 1
fi

# System aktualisieren
echo "📦 Aktualisiere das System..."
sudo pacman -Syu --noconfirm || {
    echo "❌ Fehler beim System-Update"
    exit 1
}

# Prüfe CachyOS Repositories
echo "🔍 Überprüfe CachyOS Repositories..."
if pacman-conf --repo-list | grep -q "cachyos"; then
    echo "✅ CachyOS Repositories sind aktiv"
else
    echo "⚠️  CachyOS Repositories nicht gefunden - verwende Standard Arch Repos"
fi

# Evolution und Abhängigkeiten installieren
echo "📧 Installiere Evolution und Abhängigkeiten..."
sudo pacman -S --needed --noconfirm \
    evolution \
    evolution-data-server \
    evolution-ews \
    evolution-on \
    gvfs \
    gnome-keyring \
    libsecret \
    seahorse || {
    echo "❌ Fehler bei der Evolution Installation"
    exit 1
}

# Rechtschreibprüfung (Deutsch + Englisch)
echo "🔤 Installiere Rechtschreibprüfung..."
sudo pacman -S --needed --noconfirm \
    hunspell \
    hunspell-de \
    hunspell-en_us

# Dienste aktivieren
echo "⚙️  Konfiguriere Dienste..."
systemctl --user enable evolution-data-server
systemctl --user start evolution-data-server

# Gnome Keyring starten falls nötig
if ! pgrep -x "gnome-keyring-d" > /dev/null; then
    echo "🔐 Starte Gnome Keyring..."
    eval $(gnome-keyring-daemon --start --components=pkcs11,secrets,ssh)
fi

echo "✅ Installation abgeschlossen!"
echo ""
echo "📧 Evolution wurde erfolgreich auf CachyOS installiert."
echo "Du kannst es über das Anwendungsmenü oder mit 'evolution' starten."
echo ""
echo "🚀 CachyOS Performance-Tipps:"
echo "   • Evolution nutzt optimierte CachyOS Bibliotheken"
echo "   • Für beste Leistung aktiviere alle CPU-Optimierungen"
echo "   • Cache-Einstellungen sind bereits für CachyOS optimiert"

# Frage ob Evolution gestartet werden soll
read -p "Möchtest du Evolution jetzt starten? (j/n): " start_evolution
if [[ $start_evolution =~ ^[Jj]$ ]]; then
    echo "🚀 Starte Evolution..."
    evolution &>/dev/null &
    disown
fi

echo "🎉 Fertig! Viel Spaß mit Evolution auf CachyOS!"
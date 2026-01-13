#!/bin/bash

# =========================================
# Script : setup_nextcloud.sh
# Auteur : Rayane - Étudiant BTS SIO SISR
# Objectif : Installer Nextcloud sur Debian 12
# =========================================

# Vérification des droits administrateur
if [ "$EUID" -ne 0 ]; then
  echo "Veuillez exécuter ce script en tant que root ou avec sudo"
  exit 1
fi

echo "=== Début de l'installation de Nextcloud ==="

# Mise à jour du système
echo "Mise à jour du système..."
apt update -y && apt upgrade -y

# Installation des paquets nécessaires
echo "Installation d'Apache, PHP et MariaDB..."
apt install -y apache2 mariadb-server libapache2-mod-php \
php php-gd php-mysql php-curl php-mbstring php-intl php-gmp php-bcmath php-xml php-zip unzip curl

# Démarrage des services
systemctl enable apache2 mariadb
systemctl start apache2 mariadb

# Téléchargement de Nextcloud
echo "Téléchargement de Nextcloud..."
cd /tmp || exit
curl -LO https://download.nextcloud.com/server/releases/latest.zip
unzip latest.zip

# Déplacement vers le répertoire web
mv nextcloud /var/www/

# Permissions
echo "Configuration des permissions..."
chown -R www-data:www-data /var/www/nextcloud
chmod -R 750 /var/www/nextcloud

# Configuration Apache basique
cat <<EOF > /etc/apache2/sites-available/nextcloud.conf
<VirtualHost *:80>
    DocumentRoot /var/www/nextcloud
    <Directory /var/www/nextcloud/>
        Require all granted
        AllowOverride All
        Options FollowSymLinks MultiViews
    </Directory>
</VirtualHost>
EOF

a2ensite nextcloud.conf
a2enmod rewrite headers env dir mime
systemctl reload apache2

echo "=== Installation terminée ==="
echo "Accédez à Nextcloud via votre navigateur : http://ADRESSE_IP_VM"
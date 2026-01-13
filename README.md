# 📦 Déploiement automatisé de Nextcloud

## 🎓 Contexte pédagogique
Ce projet a été réalisé dans le cadre du **BTS SIO option SISR**. Il a pour objectif de mettre en pratique les compétences liées à l’administration système Linux, à l’automatisation par script Bash et au déploiement de services réseau.

Le projet consiste à automatiser l’installation d’un serveur **Nextcloud** sur une machine **Debian 12**, déployée dans un environnement de virtualisation (VirtualBox ou Proxmox).

---

## 🎯 Objectifs du projet
- [x] Automatiser l’installation de Nextcloud.
- [x] Comprendre les dépendances nécessaires (Apache, PHP, MariaDB).
- [x] Déployer un service accessible via un navigateur web.
- [x] Être capable de reproduire l’installation sur une VM.

---

## 🖥️ Environnement cible
* **Système d’exploitation** : Debian 12 (Bookworm)
* **Type de machine** : Machine virtuelle (VirtualBox ou Proxmox)
* **Accès** : Compte `root` ou utilisateur avec `sudo`.

---

## ⚙️ Prérequis
Avant de lancer le script, assurez-vous de mettre à jour le système :


1.  **MAJ système :**
    ```bash
    apt update && apt upgrade -y
    apt install -y sudo curl unzip
    ```
La machine doit disposer :

D’une connexion réseau fonctionnelle.

D’au moins 2 Go de RAM (recommandé).


2.  **Cloner le dépôt Git  :**
    ```bash
    git clone [https://github.com/TON_UTILISATEUR/nextcloud-auto-setup.git](https://github.com/TON_UTILISATEUR/nextcloud-auto-setup.git)
    cd nextcloud-auto-setup/scripts
    ```
3.  **Rendre le script exécutable :**
    ```bash
    chmod +x setup_nextcloud.sh
    ```
4.  **Lancer l’installation :**
    ```bash
    sudo ./setup_nextcloud.sh
    ```

## 🧠 Compétences mises en œuvre
- ✅ Administration Linux (Debian)
- ✅ Gestion des services (Apache, MariaDB)
- ✅ Scripting Bash (Automatisation)
- ✅ Virtualisation (VirtualBox / Proxmox)Markdown.

---




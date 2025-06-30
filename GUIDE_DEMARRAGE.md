# 🚀 Guide de démarrage - Application Chat Room

## 📋 Qu'est-ce que ce projet ?

Ce projet est une **application de chat en temps réel** qui permet aux utilisateurs de discuter dans différentes salles thématiques selon leurs intentions relationnelles :
- 🫂 **Friendship Zone** : Pour se faire des amis
- 💕 **Dating Lounge** : Pour les rencontres amoureuses  
- 💬 **Casual Conversations** : Pour discuter librement
- 💍 **Marriage Minded** : Pour ceux qui cherchent le mariage

## 🛠️ Technologies utilisées

- **Frontend** : React + TypeScript + TailwindCSS
- **Backend** : Node.js + Express
- **Base de données** : MySQL
- **Authentification** : JWT (JSON Web Tokens)
- **Email** : Nodemailer (Gmail)

## 📁 Structure du projet

```
chatroom/
├── project/
│   ├── backend/          # Serveur Node.js
│   │   ├── index.js      # Code principal du serveur
│   │   ├── uploads/      # Dossier pour les images
│   │   ├── package.json  # Dépendances du backend
│   │   └── .env          # Variables d'environnement
│   └── frontend/         # Application React
│       ├── src/          # Code source React
│       ├── package.json  # Dépendances du frontend
│       └── vite.config.ts
```

## 🔧 Configuration étape par étape

### Étape 1 : Vérifier les prérequis

Assurez-vous d'avoir installé :
- ✅ **Node.js** (version 16 ou plus récente)
- ✅ **MySQL** (serveur local ou en ligne)
- ✅ **Git** (pour cloner le projet)

### Étape 2 : Configuration de la base de données MySQL

1. **Créez une base de données MySQL** :
   ```sql
   CREATE DATABASE pgroupeb_chatroom_db;
   ```

2. **Créez un utilisateur MySQL** (si pas déjà fait) :
   ```sql
   CREATE USER 'pgroupeb_chatroomuser'@'localhost' IDENTIFIED BY 'sAMARA<>5';
   GRANT ALL PRIVILEGES ON pgroupeb_chatroom_db.* TO 'pgroupeb_chatroomuser'@'localhost';
   FLUSH PRIVILEGES;
   ```

3. **Créez les tables nécessaires** :
   ```sql
   USE pgroupeb_chatroom_db;

   -- Table des utilisateurs
   CREATE TABLE users (
       id INT AUTO_INCREMENT PRIMARY KEY,
       username VARCHAR(50) UNIQUE NOT NULL,
       email VARCHAR(100) UNIQUE NOT NULL,
       password VARCHAR(255) NOT NULL,
       first_name VARCHAR(50),
       last_name VARCHAR(50),
       age INT,
       gender VARCHAR(20),
       bio TEXT,
       interests JSON,
       location VARCHAR(100),
       avatar_url VARCHAR(255),
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
   );

   -- Table des salles de chat
   CREATE TABLE rooms (
       id INT AUTO_INCREMENT PRIMARY KEY,
       name VARCHAR(100) NOT NULL,
       description TEXT,
       type VARCHAR(50) NOT NULL,
       user_count INT DEFAULT 0,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );

   -- Table des messages
   CREATE TABLE messages (
       id INT AUTO_INCREMENT PRIMARY KEY,
       room_id INT,
       sender_id INT,
       sender_username VARCHAR(50),
       content TEXT NOT NULL,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
       FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE SET NULL
   );

   -- Table des participants aux salles
   CREATE TABLE room_participants (
       id INT AUTO_INCREMENT PRIMARY KEY,
       room_id INT,
       user_id INT,
       last_seen TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
       FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
       UNIQUE KEY unique_room_user (room_id, user_id)
   );

   -- Table des signalements
   CREATE TABLE reports (
       id INT AUTO_INCREMENT PRIMARY KEY,
       message_id INT,
       reported_by INT,
       reason TEXT NOT NULL,
       status VARCHAR(20) DEFAULT 'pending',
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       reviewed_at TIMESTAMP NULL,
       reviewed_by INT NULL,
       FOREIGN KEY (message_id) REFERENCES messages(id) ON DELETE CASCADE,
       FOREIGN KEY (reported_by) REFERENCES users(id) ON DELETE SET NULL,
       FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL
   );

   -- Table des blocages d'utilisateurs
   CREATE TABLE user_blocks (
       id INT AUTO_INCREMENT PRIMARY KEY,
       user_id INT,
       blocked_user_id INT,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
       FOREIGN KEY (blocked_user_id) REFERENCES users(id) ON DELETE CASCADE,
       UNIQUE KEY unique_block (user_id, blocked_user_id)
   );

   -- Insérer les salles de chat par défaut
   INSERT INTO rooms (name, description, type) VALUES 
   ('Friendship Zone', 'Connect with people looking for meaningful friendships', 'friendship'),
   ('Dating Lounge', 'Chat with others interested in dating and relationships', 'dating'),
   ('Casual Conversations', 'Just looking to chat? This is your space', 'casual'),
   ('Marriage Minded', 'For those seeking a serious commitment and marriage', 'marriage');
   ```

### Étape 3 : Configuration du fichier .env

Votre fichier `.env` dans le dossier `project/backend/` doit contenir :

```env
# Configuration MySQL
DB_HOST=localhost
DB_USER=pgroupeb_chatroomuser
DB_PASSWORD=sAMARA<>5
DB_NAME=pgroupeb_chatroom_db

# Configuration JWT
JWT_SECRET=SYSCOA90

# Configuration email
RESET_EMAIL_FROM=koneelabass1@gmail.com
RESET_EMAIL_PASSWORD=gska fuqu amht ypvz

# Configuration du serveur Express
PORT=3306
```

### Étape 4 : Installation des dépendances

1. **Installer les dépendances du backend** :
   ```bash
   cd project/backend
   npm install
   ```

2. **Installer les dépendances du frontend** :
   ```bash
   cd ../frontend
   npm install
   ```

### Étape 5 : Démarrer l'application

1. **Démarrer le serveur backend** (dans un premier terminal) :
   ```bash
   cd project/backend
   npm run dev
   ```
   Le serveur devrait démarrer sur le port 3306

2. **Démarrer l'application frontend** (dans un second terminal) :
   ```bash
   cd project/frontend
   npm run dev
   ```
   L'application devrait s'ouvrir sur `http://localhost:5173`

## 🎯 Comment utiliser l'application

### 1. **Créer un compte**
- Allez sur `http://localhost:5173`
- Cliquez sur "S'inscrire"
- Remplissez le formulaire avec vos informations

### 2. **Se connecter**
- Utilisez votre email et mot de passe
- Vous serez redirigé vers la page principale

### 3. **Utiliser le chat**
- Choisissez une salle de chat dans la sidebar
- Tapez vos messages dans la zone de texte
- Les messages s'affichent en temps réel

### 4. **Gérer votre profil**
- Cliquez sur votre avatar pour accéder au profil
- Modifiez vos informations personnelles
- Ajoutez une photo de profil

## 🔍 Fonctionnalités principales

### ✅ **Authentification**
- Inscription/Connexion sécurisée
- Réinitialisation de mot de passe par email
- Sessions persistantes

### ✅ **Chat en temps réel**
- Messages instantanés
- 4 salles thématiques
- Horodatage des messages
- Interface responsive

### ✅ **Gestion des utilisateurs**
- Profils personnalisables
- Recherche d'utilisateurs
- Blocage d'utilisateurs
- Signalement de messages

### ✅ **Interface moderne**
- Design avec TailwindCSS
- Navigation intuitive
- Animations fluides
- Compatible mobile

## 🚨 Résolution des problèmes courants

### **Erreur de connexion à la base de données**
- Vérifiez que MySQL est démarré
- Vérifiez les informations dans le fichier `.env`
- Testez la connexion avec un client MySQL

### **Erreur de port déjà utilisé**
- Changez le port dans le fichier `.env`
- Ou arrêtez le service qui utilise le port

### **Erreur de dépendances**
- Supprimez le dossier `node_modules`
- Relancez `npm install`

### **Erreur d'email**
- Vérifiez les identifiants Gmail dans `.env`
- Activez l'authentification à 2 facteurs sur Gmail
- Générez un mot de passe d'application

## 📞 Support

Si vous rencontrez des problèmes :
1. Vérifiez que tous les prérequis sont installés
2. Relisez ce guide étape par étape
3. Vérifiez les logs d'erreur dans la console
4. Assurez-vous que la base de données est correctement configurée

## 🎉 Félicitations !

Votre application de chat est maintenant prête à être utilisée ! Vous pouvez commencer à discuter avec d'autres utilisateurs dans les différentes salles thématiques. 
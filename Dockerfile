FROM node:18

WORKDIR /app

# Installer les dépendances (copie seulement package.json pour le cache)
COPY package*.json ./
RUN npm install

# Copier le reste du projet
COPY . .

# Exposer le port de dev Vite
EXPOSE 5173

# CMD défini dans docker-compose (npm run dev -- --host 0.0.0.0)

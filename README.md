# Printflex — plateforme e-commerce Print-on-Demand

Starter full-stack : React/Vite + Express + MySQL. Interface en français, identité mixte (accueil sombre, boutique claire).

## Prérequis
- Node.js 20+
- MySQL 8+

## Installation
```bash
npm install
npm install --prefix client
npm install --prefix server
cp server/.env.example server/.env
```
Créer la base et importer le schéma :
```bash
mysql -u root -p < server/sql/schema.sql
```
Puis lancer :
```bash
npm run dev
```
Frontend : http://localhost:5173 — API : http://localhost:4000/api

## Ce qui est déjà présent
- Navigation Accueil / Custom T-Shirt / Popular Designs / Suivi / Panier
- Configurateur en 3 étapes : produit, design, aperçu + ajout au panier
- Upload local de visuel (aperçu navigateur), ajout de texte et choix de position
- Catalogue de designs de démonstration affichés sur des T-shirts
- Panier persistant dans le navigateur
- API Express, schéma MySQL, catalogue et suivi de commande
- Routes d'administration protégées par une clé API de démonstration

## À finaliser avant mise en production
1. Ajouter les vrais modèles 3D GLB des T-shirts et leurs textures UV pour une vraie rotation 3D.
2. Configurer Cloudinary (les uploads actuels sont des aperçus locaux, pas un stockage permanent).
3. Configurer l'envoi d'e-mails, les tarifs de livraison et le paiement (CMI/Payzone ou autre prestataire choisi).
4. Remplacer les produits, prix, coloris, designs et statuts de démonstration par les données validées par Printflex.
5. Ajouter HTTPS, sauvegardes, validation renforcée, journalisation, tests et audit de sécurité.

Les commandes et paiements ne sont pas encore activés en production. Les prix affichés sont des valeurs de démonstration à confirmer.

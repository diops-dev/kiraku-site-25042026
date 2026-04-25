#!/bin/bash

cd "$(dirname "$0")"

clear
echo ""
echo "=================================================="
echo "   DEPLOIEMENT KIRAKU sur GITHUB"
echo "=================================================="
echo ""
echo "Dossier detecte : $(pwd)"
echo ""
echo "--------------------------------------------------"
echo " Question 1 sur 3"
echo "--------------------------------------------------"
echo " Votre nom d'utilisateur GitHub"
echo " (visible sur github.com apres le @)"
echo ""
read -p " Tapez ici puis Entree : " GITHUB_USER

clear
echo ""
echo "=================================================="
echo "   DEPLOIEMENT KIRAKU sur GITHUB"
echo "=================================================="
echo ""
echo " Username : $GITHUB_USER  OK"
echo ""
echo "--------------------------------------------------"
echo " Question 2 sur 3"
echo "--------------------------------------------------"
echo " Nom du depot GitHub que vous avez cree"
echo " (exemple : kiraku-site)"
echo ""
read -p " Tapez ici puis Entree : " REPO_NAME

clear
echo ""
echo "=================================================="
echo "   DEPLOIEMENT KIRAKU sur GITHUB"
echo "=================================================="
echo ""
echo " Username : $GITHUB_USER  OK"
echo " Depot    : $REPO_NAME  OK"
echo ""
echo "--------------------------------------------------"
echo " Question 3 sur 3"
echo "--------------------------------------------------"
echo " Votre token GitHub (commence par ghp_...)"
echo ""
echo " IMPORTANT : quand vous collez, rien ne s'affiche"
echo " c'est normal ! Collez quand meme puis Entree."
echo ""
read -s -p " Collez le token ici puis Entree : " GITHUB_TOKEN
echo ""

clear
echo ""
echo "=================================================="
echo "   DEPLOIEMENT KIRAKU sur GITHUB"
echo "=================================================="
echo ""
echo " Username : $GITHUB_USER"
echo " Depot    : $REPO_NAME"
echo " Token    : OK (recu)"
echo ""
echo " Demarrage dans 3 secondes..."
sleep 3

echo ""
echo " [1/5] Nettoyage du precedent depot git..."
rm -rf .git

echo " [2/5] Initialisation Git..."
git init -q
git branch -M main
git config user.email "contact@assokiraku.fr"
git config user.name "KIRAKU"

echo " [3/5] Selection des fichiers du site..."
git add index.html 2>/dev/null && echo "       + index.html"
git add mentions-legales.html 2>/dev/null && echo "       + mentions-legales.html"
git add politique-confidentialite.html 2>/dev/null && echo "       + politique-confidentialite.html"
git add logo-kiraku-transparent.png 2>/dev/null && echo "       + logo-kiraku-transparent.png"
git add "Logo Kiraku.png" 2>/dev/null && echo "       + Logo Kiraku.png"
git add "golden-pavilion-kinkakuji-temple-autumn-kyoto-japan.jpg" 2>/dev/null && echo "       + image hero"
git add "beautiful-japanese-garden.jpg" 2>/dev/null && echo "       + image projet"
git add .gitignore 2>/dev/null && echo "       + .gitignore"

echo ""
echo " [4/5] Creation du commit..."
git commit -q -m "Lancement site KIRAKU v1.0"

echo ""
echo " [5/5] Envoi vers GitHub..."
git remote add origin "https://${GITHUB_USER}:${GITHUB_TOKEN}@github.com/${GITHUB_USER}/${REPO_NAME}.git"
git push -u origin main

echo ""
if [ $? -eq 0 ]; then
echo "=================================================="
echo ""
echo "   SUCCES ! Votre site est sur GitHub."
echo ""
echo "   Lien : https://github.com/${GITHUB_USER}/${REPO_NAME}"
echo ""
echo "   Prochaine etape : Hostinger hPanel"
echo "   Gestionnaire de fichiers > public_html"
echo "   Televersez les 7 fichiers du site."
echo ""
echo "=================================================="
else
echo "=================================================="
echo ""
echo "   ERREUR. Verifiez :"
echo "   - Nom d'utilisateur GitHub correct ?"
echo "   - Nom du depot identique a celui sur github.com ?"
echo "   - Le token a bien la permission 'repo' ?"
echo "   - Le depot est bien cree sur github.com ?"
echo ""
echo "=================================================="
fi

echo ""
read -p "Appuyez sur Entree pour fermer..."

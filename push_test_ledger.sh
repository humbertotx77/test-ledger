#!/bin/bash

# -----------------------------
# Script para subir test-ledger a GitHub
# Ignora la carpeta rocksdb y limpia historial de archivos grandes
# -----------------------------

# Proyecto actual
PROJECT_DIR=$(pwd)
echo "📂 Proyecto actual: $PROJECT_DIR"

# Asegura .gitignore existe y añade rocksdb
echo "rocksdb/" >> .gitignore
echo "ℹ️ .gitignore actualizado para ignorar rocksdb"

# Inicializa Git si no está
git init
echo "ℹ️ Git inicializado"

# Elimina rocksdb del índice si estaba trackeado antes
git rm -r --cached rocksdb 2>/dev/null
echo "ℹ️ rocksdb eliminado del índice (no se borra localmente)"

# Agrega todo y commit inicial limpio
git add .
git commit -m "Initial commit - test ledger (ignore local rocksdb data)" 2>/dev/null || echo "ℹ️ Commit ya existe"

# Reescribe historial para eliminar completamente rocksdb
git filter-branch --force --index-filter \
"git rm -r --cached --ignore-unmatch rocksdb" \
--prune-empty --tag-name-filter cat -- --all 2>/dev/null

# Limpieza interna de git
rm -rf .git/refs/original/
git reflog expire --expire=now --all
git gc --prune=now --aggressive
echo "🧹 Historial limpio, blobs grandes eliminados"

# Configura rama main
git branch -M main

# Configura remote (reemplaza si existe)
git remote remove origin 2>/dev/null
git remote add origin git@github.com:humbertotx77/test-ledger.git
git remote -v

# Push forzado
git push -u origin main --force
echo "✅ Proyecto test-ledger subido correctamente a GitHub"
echo "🔗 https://github.com/humbertotx77/test-ledger"


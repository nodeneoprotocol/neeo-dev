#!/bin/bash

# Script para verificar integridade dos arquivos HTML
# NEØ Protocol - neoprotocol.space

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🔍 NEØ Protocol - Verificação de Integridade HTML"
echo "=================================================="
echo ""

HTML_FILES=$(find "$SCRIPT_DIR" -name "*.html" \
    -not -path "*/_next/*" \
    -not -path "*/node_modules/*" \
    -not -path "*/.html-backup-*/*" \
    -not -path "*/html-unminified/*")

if [ -z "$HTML_FILES" ]; then
    echo "❌ Nenhum arquivo HTML encontrado"
    exit 1
fi

ERRORS=0
WARNINGS=0
TOTAL=0

for file in $HTML_FILES; do
    TOTAL=$((TOTAL + 1))
    rel_path="${file#$SCRIPT_DIR/}"
    
    # Verificar se arquivo existe e não está vazio
    if [ ! -f "$file" ]; then
        echo "❌ Arquivo não encontrado: $rel_path"
        ERRORS=$((ERRORS + 1))
        continue
    fi
    
    if [ ! -s "$file" ]; then
        echo "❌ Arquivo vazio: $rel_path"
        ERRORS=$((ERRORS + 1))
        continue
    fi
    
    # Verificar DOCTYPE
    if ! grep -q "<!DOCTYPE" "$file" 2>/dev/null; then
        echo "⚠️  Sem DOCTYPE: $rel_path"
        WARNINGS=$((WARNINGS + 1))
    fi
    
    # Verificar estrutura básica HTML
    if ! grep -q "<html" "$file" 2>/dev/null; then
        echo "⚠️  Sem tag <html>: $rel_path"
        WARNINGS=$((WARNINGS + 1))
    fi
    
    # Verificar se não está corrompido (tem pelo menos algumas tags)
    tag_count=$(grep -o "<[^>]*>" "$file" 2>/dev/null | wc -l | tr -d ' ')
    if [ "$tag_count" -lt 5 ]; then
        echo "⚠️  Poucas tags HTML encontradas: $rel_path ($tag_count tags)"
        WARNINGS=$((WARNINGS + 1))
    fi
    
    # Verificar tamanho (arquivos muito pequenos podem estar corrompidos)
    file_size=$(wc -c < "$file")
    if [ "$file_size" -lt 100 ]; then
        echo "⚠️  Arquivo muito pequeno: $rel_path ($file_size bytes)"
        WARNINGS=$((WARNINGS + 1))
    fi
done

echo ""
echo "📊 Resumo da Verificação"
echo "========================"
echo "Total de arquivos: $TOTAL"
echo "Erros: $ERRORS"
echo "Avisos: $WARNINGS"
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo "✅ Todos os arquivos estão íntegros!"
    exit 0
elif [ $ERRORS -eq 0 ]; then
    echo "⚠️  Arquivos verificados com avisos (não críticos)"
    exit 0
else
    echo "❌ Encontrados $ERRORS erro(s) que precisam ser corrigidos"
    exit 1
fi


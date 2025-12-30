#!/bin/bash

# Script para re-minificar arquivos HTML preservando estrutura Next.js
# NEØ Protocol - neoprotocol.space
# Mantém scripts inline e estrutura do Next.js intacta

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
UNMINIFIED_DIR="${SCRIPT_DIR}/html-unminified"
BACKUP_DIR="${SCRIPT_DIR}/.html-backup-$(date +%Y%m%d-%H%M%S)"

echo "🔧 NEØ Protocol - Re-minificador de HTML"
echo "========================================="
echo ""

# Verificar se há arquivos desminificados
if [ ! -d "$UNMINIFIED_DIR" ]; then
    echo "❌ Diretório de arquivos desminificados não encontrado: $UNMINIFIED_DIR"
    echo "   Execute primeiro: ./unminify-html.sh"
    exit 1
fi

# Criar backup antes de re-minificar
echo "📦 Criando backup antes de re-minificar..."
mkdir -p "$BACKUP_DIR"

HTML_FILES=$(find "$SCRIPT_DIR" -name "*.html" \
    -not -path "*/_next/*" \
    -not -path "*/node_modules/*" \
    -not -path "*/.html-backup-*/*" \
    -not -path "*/html-unminified/*")

for file in $HTML_FILES; do
    rel_path="${file#$SCRIPT_DIR/}"
    backup_path="$BACKUP_DIR/$rel_path"
    mkdir -p "$(dirname "$backup_path")"
    cp "$file" "$backup_path"
done

echo "✅ Backup criado em: $BACKUP_DIR"
echo ""

# Verificar prettier
if command -v prettier &> /dev/null; then
    PRETTIER_CMD="prettier"
elif [ -f "$SCRIPT_DIR/node_modules/.bin/prettier" ]; then
    PRETTIER_CMD="$SCRIPT_DIR/node_modules/.bin/prettier"
else
    echo "❌ Prettier não encontrado"
    exit 1
fi

echo "✨ Re-minificando arquivos HTML..."
echo ""

# Processar cada arquivo desminificado
UNMINIFIED_FILES=$(find "$UNMINIFIED_DIR" -name "*.html")

if [ -z "$UNMINIFIED_FILES" ]; then
    echo "❌ Nenhum arquivo desminificado encontrado"
    exit 1
fi

for unminified_file in $UNMINIFIED_FILES; do
    rel_path="${unminified_file#$UNMINIFIED_DIR/}"
    target_file="$SCRIPT_DIR/$rel_path"
    
    echo "  📄 Processando: $rel_path"
    
    # Criar diretório de destino se não existir
    mkdir -p "$(dirname "$target_file")"
    
    # Re-minificar usando prettier com configuração de minificação
    # Usamos print-width muito grande para manter em uma linha quando possível
    $PRETTIER_CMD \
        --write "$unminified_file" \
        --parser html \
        --print-width 9999 \
        --tab-width 1 \
        --use-tabs false \
        --single-quote false \
        --html-whitespace-sensitivity ignore \
        --end-of-line lf \
        2>&1 | grep -v "Warning" || true
    
    # Copiar arquivo re-minificado de volta
    cp "$unminified_file" "$target_file"
    
    # Verificar se o arquivo foi copiado corretamente
    if [ -f "$target_file" ]; then
        file_size=$(wc -c < "$target_file")
        if [ "$file_size" -gt 0 ]; then
            echo "    ✅ Re-minificado ($file_size bytes)"
        else
            echo "    ⚠️  Arquivo vazio! Restaurando do backup..."
            cp "$backup_path" "$target_file"
        fi
    else
        echo "    ❌ Erro ao copiar arquivo!"
    fi
done

echo ""
echo "✅ Re-minificação concluída!"
echo ""
echo "📁 Arquivos re-minificados em: $SCRIPT_DIR"
echo "💾 Backup: $BACKUP_DIR"
echo ""
echo "🔍 Verificando integridade..."

# Verificação básica de integridade
ERRORS=0
for file in $HTML_FILES; do
    if [ ! -f "$file" ]; then
        echo "  ❌ Arquivo não encontrado: $file"
        ERRORS=$((ERRORS + 1))
    elif [ ! -s "$file" ]; then
        echo "  ⚠️  Arquivo vazio: $file"
        ERRORS=$((ERRORS + 1))
    elif ! grep -q "<!DOCTYPE" "$file" 2>/dev/null; then
        echo "  ⚠️  Arquivo pode estar corrompido: $file"
        ERRORS=$((ERRORS + 1))
    fi
done

if [ $ERRORS -eq 0 ]; then
    echo "  ✅ Todos os arquivos estão íntegros"
    echo ""
    echo "🎉 Processo concluído com sucesso!"
    echo ""
    echo "💡 Dica: Teste o site localmente antes de fazer deploy"
else
    echo "  ⚠️  Encontrados $ERRORS problema(s)"
    echo ""
    echo "💡 Verifique os arquivos e restaure do backup se necessário:"
    echo "   Backup disponível em: $BACKUP_DIR"
fi


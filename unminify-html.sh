#!/bin/bash

# Script para desminificar arquivos HTML de forma segura
# NEØ Protocol - neoprotocol.space
# Preserva estrutura Next.js e scripts inline

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="${SCRIPT_DIR}/.html-backup-$(date +%Y%m%d-%H%M%S)"
UNMINIFIED_DIR="${SCRIPT_DIR}/html-unminified"

echo "🔧 NEØ Protocol - Desminificador de HTML"
echo "=========================================="
echo ""

# Criar backup
echo "📦 Criando backup dos arquivos originais..."
mkdir -p "$BACKUP_DIR"

# Encontrar todos os arquivos HTML (exceto _next e node_modules)
HTML_FILES=$(find "$SCRIPT_DIR" -name "*.html" \
    -not -path "*/_next/*" \
    -not -path "*/node_modules/*" \
    -not -path "*/.html-backup-*/*" \
    -not -path "*/html-unminified/*")

if [ -z "$HTML_FILES" ]; then
    echo "❌ Nenhum arquivo HTML encontrado"
    exit 1
fi

# Fazer backup
for file in $HTML_FILES; do
    rel_path="${file#$SCRIPT_DIR/}"
    backup_path="$BACKUP_DIR/$rel_path"
    mkdir -p "$(dirname "$backup_path")"
    cp "$file" "$backup_path"
done

echo "✅ Backup criado em: $BACKUP_DIR"
echo ""

# Criar diretório para arquivos desminificados
mkdir -p "$UNMINIFIED_DIR"

# Verificar se node está disponível (para usar prettier)
if command -v node &> /dev/null; then
    echo "📦 Verificando Prettier..."
    
    # Tentar usar prettier global ou local
    if command -v prettier &> /dev/null; then
        PRETTIER_CMD="prettier"
    elif [ -f "$SCRIPT_DIR/node_modules/.bin/prettier" ]; then
        PRETTIER_CMD="$SCRIPT_DIR/node_modules/.bin/prettier"
    else
        echo "⚠️  Prettier não encontrado. Instalando localmente..."
        cd "$SCRIPT_DIR"
        npm init -y > /dev/null 2>&1 || true
        npm install --save-dev prettier > /dev/null 2>&1 || {
            echo "❌ Erro ao instalar prettier"
            exit 1
        }
        PRETTIER_CMD="$SCRIPT_DIR/node_modules/.bin/prettier"
    fi
    
    echo "✨ Desminificando arquivos HTML..."
    echo ""
    
    # Processar cada arquivo
    for file in $HTML_FILES; do
        rel_path="${file#$SCRIPT_DIR/}"
        unminified_path="$UNMINIFIED_DIR/$rel_path"
        
        echo "  📄 Processando: $rel_path"
        
        # Criar diretório de destino
        mkdir -p "$(dirname "$unminified_path")"
        
        # Desminificar usando prettier com configuração específica para HTML
        $PRETTIER_CMD \
            --write "$file" \
            --parser html \
            --print-width 120 \
            --tab-width 2 \
            --use-tabs false \
            --single-quote false \
            --html-whitespace-sensitivity css \
            --end-of-line lf \
            --arrow-parens always \
            2>&1 | grep -v "Warning" || true
        
        # Copiar para diretório de desminificados
        cp "$file" "$unminified_path"
        
        echo "    ✅ Desminificado"
    done
    
    echo ""
    echo "✅ Desminificação concluída!"
    echo ""
    echo "📁 Arquivos originais: $SCRIPT_DIR"
    echo "📁 Arquivos desminificados: $UNMINIFIED_DIR"
    echo "💾 Backup: $BACKUP_DIR"
    echo ""
    echo "⚠️  IMPORTANTE:"
    echo "   - Os arquivos originais foram modificados (desminificados)"
    echo "   - Backup completo disponível em: $BACKUP_DIR"
    echo "   - Cópias desminificadas em: $UNMINIFIED_DIR"
    echo ""
    echo "💡 Próximo passo: Edite os arquivos HTML conforme necessário"
    echo "   Depois execute: ./reminify-html.sh"
    
else
    echo "❌ Node.js não encontrado. Instale Node.js para usar este script."
    echo "   Alternativa: Use um editor que suporte formatação HTML"
    exit 1
fi


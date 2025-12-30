#!/bin/bash

# Script para formatar e verificar arquivos HTML
# NEØ Protocol - neoprotocol.space

set -e

echo "🔍 Verificando arquivos HTML..."

# Verificar se prettier está instalado
if ! command -v prettier &> /dev/null; then
    echo "⚠️  Prettier não encontrado. Instalando..."
    npm install -g prettier || {
        echo "❌ Não foi possível instalar prettier"
        echo "💡 Instale manualmente: npm install -g prettier"
        exit 1
    }
fi

# Listar arquivos HTML
HTML_FILES=$(find . -name "*.html" -not -path "./_next/*" -not -path "./node_modules/*")

if [ -z "$HTML_FILES" ]; then
    echo "❌ Nenhum arquivo HTML encontrado"
    exit 1
fi

echo "📄 Arquivos encontrados:"
echo "$HTML_FILES" | while read -r file; do
    echo "  - $file"
done

echo ""
echo "✨ Formatando arquivos HTML..."

# Formatar cada arquivo
for file in $HTML_FILES; do
    echo "  Formatando: $file"
    prettier --write "$file" --parser html || {
        echo "  ⚠️  Erro ao formatar $file"
    }
done

echo ""
echo "✅ Formatação concluída!"
echo ""
echo "📋 Próximos passos:"
echo "  1. Revise os arquivos formatados"
echo "  2. Verifique se não há problemas introduzidos"
echo "  3. Teste os links e funcionalidades"
echo ""
echo "⚠️  NOTA: Estes são builds estáticos. Para alterações permanentes,"
echo "   edite o código fonte e rebuild o projeto."


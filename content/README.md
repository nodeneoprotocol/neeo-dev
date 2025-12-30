# 📝 Sistema de Gerenciamento de Conteúdo

Esta pasta contém todos os arquivos relacionados ao sistema de troca de conteúdo entre clientes.

## 📁 Arquivos

- **`content-template.json`** - Template vazio com todos os campos e limites de caracteres
- **`content-example.json`** - Exemplo preenchido para referência
- **`validate-content.js`** - Script de validação automática de limites
- **`CONTENT_GUIDE.md`** - Guia completo e detalhado
- **`CONTENT_QUICK_START.md`** - Guia rápido de uso

## 🚀 Início Rápido

### Usando Makefile (Recomendado)

1. **Crie um novo template:**
   ```bash
   make content-template NAME=cliente-xyz
   ```

2. **Preencha os campos** respeitando os limites de caracteres

3. **Valide o conteúdo:**
   ```bash
   make content-validate FILE=content/content-cliente-xyz.json
   ```

4. **Aplique ao site:**
   ```bash
   make content-apply FILE=content/content-cliente-xyz.json
   ```

   Isso substitui automaticamente todos os textos nos arquivos HTML!

5. **Verifique o resultado** abrindo os arquivos no navegador

### Manual

1. **Copie o template:**
   ```bash
   cd content
   cp content-template.json content-cliente-xyz.json
   ```

2. **Preencha os campos** respeitando os limites de caracteres

3. **Valide o conteúdo:**
   ```bash
   cd content
   node validate-content.js content-cliente-xyz.json
   ```

## 📚 Documentação

- **Comece aqui**: [`CONTENT_QUICK_START.md`](./CONTENT_QUICK_START.md) - Guia rápido
- **Detalhes completos**: [`CONTENT_GUIDE.md`](./CONTENT_GUIDE.md) - Guia completo
- **Exemplo prático**: [`content-example.json`](./content-example.json) - Ver exemplo preenchido

## ⚠️ Importante

**Respeite os limites de caracteres** para manter o design consistente. Headlines muito longas quebram o layout visual.

---

**Última atualização**: 2025-01-27


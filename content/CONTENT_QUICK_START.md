# 🚀 Guia Rápido - Troca de Conteúdo Entre Clientes

## Resumo

Para facilitar a troca de conteúdo entre clientes, criamos um sistema baseado em JSON com validação automática de limites de caracteres.

## 📁 Arquivos Criados

Todos os arquivos estão na pasta `content/`:

1. **`content/content-template.json`** - Template vazio com todos os campos e limites
2. **`content/content-example.json`** - Exemplo preenchido para referência
3. **`content/validate-content.js`** - Script de validação automática
4. **`content/CONTENT_GUIDE.md`** - Guia completo e detalhado

## ⚡ Uso Rápido

### Opção 1: Usando Makefile (Recomendado)

#### 1. Criar Novo Template

```bash
# Cria um novo arquivo a partir do template
make content-template NAME=cliente-xyz
```

#### 2. Validar o Conteúdo

```bash
# Valida o arquivo de conteúdo
make content-validate FILE=content/content-cliente-xyz.json
```

#### 3. Aplicar ao Site

```bash
# Aplica o conteúdo aos arquivos HTML automaticamente
make content-apply FILE=content/content-cliente-xyz.json
```

Isso substitui automaticamente todos os textos nos arquivos HTML (index.html, projects.html, blog.html) baseado no JSON.

### Opção 2: Manual

#### 1. Preencher o Template

```bash
# Entre na pasta content
cd content

# Copie o template para criar um novo cliente
cp content-template.json content-cliente-xyz.json

# Edite o arquivo com os textos do cliente
# Respeite os limites de caracteres indicados!
```

#### 2. Validar o Conteúdo

```bash
# Valide se os textos respeitam os limites
cd content
node validate-content.js content-cliente-xyz.json
```

### 3. Aplicar ao Site

```bash
# Aplica o conteúdo aos arquivos HTML
make content-apply FILE=content/content-cliente-xyz.json
```

Isso substitui automaticamente todos os textos nos arquivos HTML baseado no JSON.

### 4. Verificar Resultado

Abra os arquivos HTML no navegador ou use `make serve` para ver o resultado.

## ⚠️ Campos Críticos (Mais Importantes)

Estes campos **DEVEM** respeitar os limites para não quebrar o design:

| Campo | Limite | Por quê |
|-------|--------|---------|
| Nome (linha 1) | 12 caracteres | Headline principal - muito longo quebra layout |
| Nome (linha 2) | 12 caracteres | Headline principal - muito longo quebra layout |
| Título de seção | 25 caracteres | Títulos longos quebram hierarquia visual |
| Tags/Badges | 15-30 caracteres | Espaço limitado no design |

## 📝 Exemplo Prático

### ✅ BOM (Respeita limites)
```json
{
  "name": {
    "firstLine": "João",      // 4 caracteres ✅
    "secondLine": "Silva"     // 5 caracteres ✅
  },
  "title": {
    "text": "Meus Projetos"  // 13 caracteres ✅
  }
}
```

### ❌ RUIM (Ultrapassa limites)
```json
{
  "name": {
    "firstLine": "João da Silva Santos",  // 20 caracteres ❌ QUEBRA!
    "secondLine": "Desenvolvedor"         // 13 caracteres ❌ QUEBRA!
  },
  "title": {
    "text": "Meus Projetos Incríveis e Inovadores"  // 38 caracteres ❌ QUEBRA!
  }
}
```

## 🔧 Solução para Textos Longos

### Opção 1: Abreviar
```json
{
  "name": {
    "firstLine": "João S.",     // Abreviado ✅
    "secondLine": "Santos"      // ✅
  }
}
```

### Opção 2: Usar Duas Linhas
```json
{
  "title": {
    "firstLine": "Projetos",    // ✅
    "secondLine": "Inovadores"  // ✅
  }
}
```

## 📊 Validação Automática

O script `validate-content.js` verifica automaticamente:

- ✅ Limites de caracteres
- ⚠️ Recomendações de tamanho
- ❌ Erros que quebram o design

**Saída de exemplo:**
```
🔍 Validando conteúdo...

❌ ERRO: Hero Name (Primeira Linha)
   Limite: 12 caracteres | Atual: 20 caracteres
   Texto: "João da Silva Santos"

==================================================
❌ VALIDAÇÃO FALHOU: Corrija os erros acima
```

## 💡 Dicas Importantes

1. **Sempre valide** antes de enviar: `make content-validate FILE=content/seu-arquivo.json`
2. **Use o Makefile** para facilitar: `make content-template NAME=cliente` cria o template automaticamente
3. **Prefira textos curtos** - o design funciona melhor assim
4. **Use duas linhas** para títulos longos ao invés de uma linha muito longa
5. **Teste visualmente** se possível antes de finalizar

## 📚 Documentação Completa

Para mais detalhes, consulte:
- **`content/CONTENT_GUIDE.md`** - Guia completo com todos os detalhes
- **`content/content-example.json`** - Exemplo prático preenchido

## ❓ Dúvidas?

1. Consulte `content/CONTENT_GUIDE.md` primeiro
2. Veja o exemplo em `content/content-example.json`
3. Execute a validação: `cd content && node validate-content.js seu-arquivo.json`

---

**Criado em**: 2025-01-27  
**Versão**: 1.0.0


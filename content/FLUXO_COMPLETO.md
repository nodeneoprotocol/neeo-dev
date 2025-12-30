# 🔄 Fluxo Completo - Troca de Cliente

## Processo Completo em 4 Passos

### 1️⃣ Criar Template para Novo Cliente

```bash
make content-template NAME=cliente-xyz
```

Isso cria `content/content-cliente-xyz.json`

### 2️⃣ Preencher o Template

Edite o arquivo `content/content-cliente-xyz.json` com os textos do cliente, respeitando os limites de caracteres.

**Campos críticos:**
- Nome principal: máximo 12 caracteres por linha
- Títulos: máximo 25 caracteres (ou use duas linhas)
- Tags/Badges: respeitar limites indicados

### 3️⃣ Validar o Conteúdo

```bash
make content-validate FILE=content/content-cliente-xyz.json
```

Verifica se todos os textos respeitam os limites de caracteres.

### 4️⃣ Aplicar ao Site

```bash
make content-apply FILE=content/content-cliente-xyz.json
```

**✨ Isso substitui automaticamente todos os textos nos arquivos HTML!**

O script atualiza:
- ✅ `index.html` - Página principal
- ✅ `projects.html` - Página de projetos  
- ✅ `blog.html` - Página de blog

### 5️⃣ Verificar Resultado

```bash
make serve
```

Abre o servidor local em http://localhost:8000 para verificar o resultado.

## Exemplo Prático

```bash
# 1. Criar template
make content-template NAME=empresa-abc

# 2. Editar content/content-empresa-abc.json
# (preencher com textos do cliente)

# 3. Validar
make content-validate FILE=content/content-empresa-abc.json

# 4. Aplicar
make content-apply FILE=content/content-empresa-abc.json

# 5. Ver resultado
make serve
```

## O que é Substituído?

O script substitui automaticamente:

- **Header**: Logo, navegação, timezone, ano
- **Hero**: Nome, tag, descrição, CTAs, estatísticas
- **Seções**: Títulos, badges, descrições
- **Footer**: Copyright, links
- **Meta tags**: Títulos, descrições, autor

## ⚠️ Importante

- **Sempre valide** antes de aplicar
- **Faça backup** dos arquivos HTML antes da primeira aplicação
- **Teste visualmente** após aplicar para garantir que ficou bom

## 🔄 Reverter Alterações

Se precisar voltar ao conteúdo original:

```bash
# Restaurar do git (se versionado)
git checkout index.html projects.html blog.html

# Ou fazer backup antes de aplicar
cp index.html index.html.backup
```

---

**Última atualização**: 2025-01-27


# Guia de Conteúdo - Template para Troca de Clientes

## 📋 Visão Geral

Este guia explica como preencher o arquivo `content/content-template.json` para facilitar a troca de conteúdo entre diferentes clientes, mantendo o design consistente.

**Nota**: Todos os arquivos relacionados ao sistema de conteúdo estão na pasta `content/`.

## ⚠️ IMPORTANTE: Limites de Caracteres

**CRÍTICO**: O design do site foi otimizado para textos com tamanhos específicos. Respeitar os limites de caracteres (`maxLength`) é essencial para manter a qualidade visual.

### Por que isso importa?

- **Headlines muito longas** quebram o layout e ficam desagradáveis visualmente
- **Textos muito curtos** deixam espaços vazios
- **Parágrafos longos** podem quebrar a hierarquia visual

## 📝 Como Preencher o Template

### 1. Estrutura Básica

O arquivo `content/content-template.json` está organizado por seções do site:

- `header` - Cabeçalho e navegação
- `hero` - Seção principal (homepage)
- `techRadar` - Radar de tecnologias
- `archive` - Seção de projetos em destaque
- `projectsPage` - Página completa de projetos
- `blogPage` - Página de blog
- `contact` - Seção de contato
- `footer` - Rodapé

### 2. Campos Críticos (⚠️ Atenção Especial)

#### Headlines Principais

Estes campos têm limites rígidos porque afetam diretamente o layout:

```json
"hero": {
  "name": {
    "firstLine": "Muhammed",    // ⚠️ Máximo 12 caracteres
    "secondLine": "Bodruk"      // ⚠️ Máximo 12 caracteres
  }
}
```

**Exemplo de problema:**
- ✅ Bom: "Muhammed" (9 caracteres) + "Bodruk" (6 caracteres)
- ❌ Ruim: "João da Silva Santos" (20 caracteres) - quebra o layout

#### Títulos de Seção

```json
"archive": {
  "title": {
    "text": "Featured Projects",  // ⚠️ Máximo 25 caracteres
  }
}
```

**Dica**: Se precisar de mais espaço, considere usar duas linhas:
```json
"title": {
  "firstLine": "Meus",
  "secondLine": "Projetos"
}
```

### 3. Campos com Recomendações

Alguns campos têm `recommendedLength` além do `maxLength`:

```json
"description": {
  "text": "...",
  "maxLength": 200,        // Limite absoluto
  "recommendedLength": 150 // Tamanho ideal para melhor visual
}
```

**Use `recommendedLength` como meta**, mas pode ir até `maxLength` se necessário.

### 4. Campos Flexíveis

Alguns campos são mais flexíveis:

- Descrições longas podem variar mais
- Links e URLs não têm limite rígido
- Valores numéricos (stats) são flexíveis

## 🔄 Processo de Troca de Cliente

### Passo 1: Preparar o Conteúdo

1. Abra `content/content-template.json`
2. Preencha todos os campos respeitando os limites
3. Use um editor JSON para validar a sintaxe

### Passo 2: Validar Tamanhos

Verifique especialmente:

- ✅ Nome principal (hero.name) - máximo 12 caracteres por linha
- ✅ Títulos de seção - máximo 25 caracteres (ou use duas linhas)
- ✅ Tags e badges - respeitar limites
- ✅ Descrições - preferir `recommendedLength`

### Passo 3: Passar para Implementação

Quando o conteúdo estiver pronto:

1. Salve como `content/content-client-[NOME].json`
2. Envie o arquivo para implementação
3. Inclua observações especiais se houver

## 📊 Exemplos Práticos

### Exemplo 1: Nome Curto ✅

```json
{
  "name": {
    "firstLine": "João",
    "secondLine": "Silva"
  }
}
```

### Exemplo 2: Nome Médio ✅

```json
{
  "name": {
    "firstLine": "Maria",
    "secondLine": "Santos"
  }
}
```

### Exemplo 3: Nome Longo ⚠️ (Precisa Ajuste)

```json
{
  "name": {
    "firstLine": "Carlos",
    "secondLine": "Eduardo"  // Se passar de 12, considerar abreviação
  }
}
```

**Solução**: Abreviar ou usar apenas primeiro nome + sobrenome

### Exemplo 4: Título de Seção ✅

```json
{
  "title": {
    "text": "Meus Projetos"  // 13 caracteres - OK!
  }
}
```

### Exemplo 5: Título Muito Longo ❌

```json
{
  "title": {
    "text": "Meus Projetos Incríveis e Inovadores"  // 38 caracteres - QUEBRA!
  }
}
```

**Solução**: Usar duas linhas ou encurtar:
```json
{
  "title": {
    "firstLine": "Projetos",
    "secondLine": "Inovadores"
  }
}
```

## 🛠️ Ferramentas Úteis

### Validar JSON

Use um validador JSON online ou no terminal:

```bash
# Validar sintaxe
cat content/content-template.json | python -m json.tool

# Contar caracteres de um campo específico
echo -n "Seu texto aqui" | wc -c
```

### Contar Caracteres Online

- Use qualquer editor de texto com contador
- Google Docs mostra contagem em tempo real
- VS Code mostra no status bar

## 📋 Checklist Antes de Enviar

Antes de passar o conteúdo para implementação, verifique:

- [ ] Todos os campos obrigatórios preenchidos
- [ ] JSON válido (sem erros de sintaxe)
- [ ] Headlines respeitam limites de caracteres
- [ ] Nomes principais não ultrapassam 12 caracteres por linha
- [ ] Títulos de seção respeitam 25 caracteres (ou usam duas linhas)
- [ ] Descrições estão dentro dos limites recomendados
- [ ] Links e URLs estão corretos
- [ ] Valores numéricos (stats) estão corretos

## 💡 Dicas Finais

1. **Menos é mais**: Textos concisos funcionam melhor no design
2. **Teste visualmente**: Se possível, visualize como ficará antes de finalizar
3. **Consistência**: Mantenha o mesmo tom e estilo em todas as seções
4. **Abreviações**: Use quando necessário para respeitar limites
5. **Duas linhas**: Para títulos longos, divida em duas linhas

## ❓ Dúvidas?

Se tiver dúvidas sobre limites ou estrutura:

1. Consulte este guia primeiro
2. Verifique o exemplo em `content-template.json`
3. Quando em dúvida, prefira textos mais curtos

---

**Última atualização**: 2025-01-27


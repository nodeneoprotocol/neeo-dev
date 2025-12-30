# Correções Necessárias nos Arquivos HTML

## Status Atual

Os arquivos HTML são **builds estáticos minificados** do Next.js. Eles estão todos em uma única linha, o que dificulta edição manual.

## Arquivos Identificados

- `index.html` - Página principal
- `blog.html` - Lista de posts do blog
- `projects.html` - Lista de projetos
- `_downloads.html` - ✅ **CORRIGIDO** (estava com atributo `id` incorreto)
- `blog/*.html` - Posts individuais do blog
- `projects/*.html` - Páginas individuais de projetos

## Problemas Encontrados e Corrigidos

### ✅ `_downloads.html`
- **Problema**: Atributo `id` usado incorretamente no lugar de um link normal
- **Correção**: Removido atributo `id` incorreto, adicionado `lang="pt-BR"`, melhorada estrutura HTML

## Recomendações

### Para Editar os Arquivos HTML Minificados

Como os arquivos estão minificados (tudo em uma linha), há duas opções:

#### Opção 1: Usar Ferramentas de Formatação

```bash
# Instalar prettier (se não tiver)
npm install -g prettier

# Formatar um arquivo HTML
prettier --write index.html
```

#### Opção 2: Editar no Código Fonte (Recomendado)

Os arquivos HTML são gerados a partir do código fonte Next.js. Para fazer alterações permanentes:

1. **Localizar o código fonte** (provavelmente em outro repositório)
2. **Fazer alterações** nos componentes React/Next.js
3. **Rebuildar** o projeto:
   ```bash
   npm run build
   # ou
   next build
   ```
4. **Exportar estático** (se necessário):
   ```bash
   next export
   ```

### Checklist de Verificação

Para garantir que os HTMLs estão corretos:

- [ ] ✅ `_downloads.html` corrigido
- [ ] Verificar se todos os links estão funcionando
- [ ] Verificar se não há referências a domínios antigos
- [ ] Verificar estrutura HTML válida
- [ ] Verificar meta tags apropriadas
- [ ] Verificar acessibilidade (alt text, aria-labels)

## Estrutura Esperada

Cada arquivo HTML deve ter:

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Título - NEØ Protocol</title>
    <meta name="description" content="Descrição">
</head>
<body>
    <!-- Conteúdo -->
</body>
</html>
```

## Próximos Passos

1. **Se houver código fonte**: Fazer alterações lá e rebuildar
2. **Se não houver código fonte**: Considerar usar ferramentas de formatação para tornar os arquivos editáveis
3. **Verificar links**: Garantir que todos os links internos estão corretos
4. **Atualizar referências**: Verificar se há referências a domínios antigos que precisam ser atualizadas

---

**Protocol:** NEØ  
**Domain:** neoprotocol.space  
**Author:** MELLØ


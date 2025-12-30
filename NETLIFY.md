# Deploy no Netlify - NEØ Protocol

Este projeto está configurado para deploy automático no Netlify.

## Arquivos de Configuração

- **`netlify.toml`**: Configuração completa do Netlify (headers, cache, redirecionamentos)
- **`Makefile`**: Comandos para desenvolvimento e preparação de deploy

## Deploy Rápido

### Opção 1: Deploy via Netlify CLI

```bash
# Instalar Netlify CLI (se ainda não instalou)
npm install -g netlify-cli

# Login no Netlify
netlify login

# Deploy de produção
netlify deploy --prod

# Deploy de preview (teste antes)
netlify deploy
```

### Opção 2: Deploy via Git (Recomendado)

1. Conecte seu repositório no [Netlify Dashboard](https://app.netlify.com)
2. Configure o build:
   - **Build command**: `make verify || true` (ou deixe vazio)
   - **Publish directory**: `.` (raiz do projeto)
3. Deploy automático a cada push para a branch principal

## Comandos Úteis do Makefile

### Desenvolvimento

```bash
make help          # Lista todos os comandos disponíveis
make status        # Mostra status do projeto
make install       # Instala dependências npm
make format        # Formata arquivos HTML
make lint          # Verifica qualidade do código
make verify        # Verifica integridade dos HTML
make check         # Executa format + lint + verify
```

### Minificação

```bash
make unminify      # Desminifica HTML para edição
make reminify      # Re-minifica HTML para produção
```

### Build e Deploy

```bash
make build                    # Prepara para build (verifica integridade)
make build-production         # Build completo (re-minifica + verifica)
make deploy-check             # Verifica tudo antes de deploy
make deploy-netlify           # Prepara para deploy no Netlify
```

### Testes Locais

```bash
make serve        # Inicia servidor local na porta 8000
```

### Limpeza

```bash
make clean        # Remove arquivos temporários
make clean-all    # Remove tudo incluindo node_modules
```

### Segurança

```bash
make audit          # Verifica vulnerabilidades
make audit-fix      # Tenta corrigir vulnerabilidades
make audit-report   # Relatório detalhado de vulnerabilidades
```

**Nota sobre Vulnerabilidades**: Este projeto tem dependências transitivas com vulnerabilidades conhecidas (via `neeo-driver-osx-volume`). Essas vulnerabilidades **não afetam** o site em produção no Netlify, pois:
- O site é estático (HTML/CSS/JS)
- Não executa código Node.js vulnerável em runtime
- O Netlify serve apenas arquivos estáticos

Para detalhes, consulte: [VULNERABILITIES.md](VULNERABILITIES.md)

## Configuração do Netlify

O arquivo `netlify.toml` já está configurado com:

- ✅ Headers de segurança (X-Frame-Options, CSP, etc.)
- ✅ Cache otimizado (HTML sem cache, assets com cache longo)
- ✅ Redirecionamento HTTPS automático
- ✅ Configuração para diferentes ambientes (prod, preview, branch)

## Workflow Recomendado

1. **Desenvolvimento**:
   ```bash
   make unminify    # Desminifica HTML
   # Edite os arquivos
   make format      # Formata código
   make verify      # Verifica integridade
   ```

2. **Antes do Deploy**:
   ```bash
   make deploy-check    # Verifica tudo
   make build-production # Re-minifica e prepara
   ```

3. **Deploy**:
   ```bash
   git add .
   git commit -m "Atualização"
   git push           # Netlify faz deploy automático
   ```

## Variáveis de Ambiente

Se necessário, configure no Netlify Dashboard:
- `NODE_ENV`: `production` (já configurado no `netlify.toml`)

## Troubleshooting

### Build falha no Netlify

- Verifique se o comando `make verify` funciona localmente
- Se necessário, remova o comando de build do `netlify.toml` (deixe vazio)

### Assets não carregam

- Verifique os paths dos arquivos (relativos à raiz)
- Confirme que `publish = "."` está correto no `netlify.toml`

### Cache não atualiza

- Os headers de cache estão configurados corretamente
- HTML não usa cache, assets usam cache longo
- Limpe o cache no Netlify Dashboard se necessário

## Suporte

Para mais informações sobre o NEØ Protocol:
- **Domain**: neoprotocol.space
- **Author**: MELLØ


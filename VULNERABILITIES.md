# Vulnerabilidades de Segurança - NEØ Protocol

Este documento rastreia vulnerabilidades conhecidas e seu status de resolução.

**Última atualização**: 2025-12-30  
**Última correção**: 
- node-fetch atualizado para 2.6.7 via npm overrides ✅
- follow-redirects atualizado para ^1.15.11 via npm overrides ✅

## Resumo

- **Total de vulnerabilidades**: 8 (reduzido de 10)
- **Severidade**: Alta (High)
- **Status**: 2 corrigidas (node-fetch, follow-redirects), 8 restantes documentadas - Dependências transitivas não utilizadas

## Vulnerabilidades Conhecidas

### 1. axios <=0.30.1 (via neeo-sdk)

**Severidade**: Alta  
**Status**: Sem fix disponível

**Vulnerabilidades**:
- Server-Side Request Forgery (SSRF) - GHSA-4w2v-q235-vp99
- Cross-Site Request Forgery (CSRF) - GHSA-wf5p-g6vw-rhxx
- Inefficient Regular Expression Complexity - GHSA-cph5-m8f7-6c5x
- DoS attack through lack of data size check - GHSA-4hjh-wcwx-xvwj
- SSRF and Credential Leakage via Absolute URL - GHSA-jr5f-v2jv-69x6

**Dependência**: `neeo-driver-osx-volume` → `neeo-sdk` → `axios`

**Análise**: 
- Esta dependência não é utilizada no código do site estático
- É uma dependência de desenvolvimento local (driver para macOS)
- Não afeta o build ou deploy no Netlify

### 2. follow-redirects <=1.15.5 (via axios)

**Severidade**: Alta  
**Status**: ✅ **CORRIGIDA** (via npm overrides)

**Vulnerabilidades**:
- Exposure of Sensitive Information - GHSA-pw2r-vq6v-hr8c
- Proxy-Authorization header kept across hosts - GHSA-cxjh-pqwp-8mfp
- Exposure of sensitive information - GHSA-74fj-2j2h-c42q
- Improperly handles URLs in url.parse() - GHSA-jchw-25xp-jwwc

**Dependência**: `axios` → `follow-redirects`

**Solução Aplicada**: 
- Adicionado `"follow-redirects": "^1.15.11"` no `overrides` do `package.json`
- Versão atualizada de 1.5.10 → 1.15.11 (versão mais recente)
- Força a versão corrigida em toda a árvore de dependências
- Verificado: `npm list follow-redirects` mostra a versão atualizada

**Análise**: Dependência transitiva não utilizada no site estático, mas corrigida por precaução.

### 3. ip * (via bonjour → multicast-dns → dns-packet)

**Severidade**: Alta  
**Status**: Fix disponível via `npm audit fix`

**Vulnerabilidade**:
- SSRF improper categorization in isPublic - GHSA-2p57-rm9f-gvfp

**Dependência**: `neeo-driver-osx-volume` → `neeo-sdk` → `bonjour` → `multicast-dns` → `dns-packet` → `ip`

**Ação**: Pode ser corrigido, mas requer atualização da cadeia de dependências.

### 4. node-fetch <2.6.7 (via openpgp)

**Severidade**: Alta  
**Status**: ✅ **CORRIGIDA** (via npm overrides)

**Vulnerabilidade**:
- Forwards secure headers to untrusted sites - GHSA-r683-j2x4-v87g

**Dependência**: `neeo-sdk` → `openpgp` → `node-fetch`

**Solução Aplicada**: 
- Adicionado `"overrides": { "node-fetch": "2.6.7" }` no `package.json`

- Força a versão patchada 2.6.7 em toda a árvore de dependências
- Verificado: `npm list node-fetch` mostra `node-fetch@2.6.7 overridden`

**Análise**: Dependência transitiva não utilizada no site estático, mas corrigida por precaução.

## Impacto no Projeto

### Site Estático HTML

✅ **Nenhum impacto operacional**: O site é estático (HTML/CSS/JS) e não utiliza Node.js em runtime.

✅ **Build seguro**: As vulnerabilidades estão em dependências que não são executadas durante o build.

✅ **Deploy seguro**: O Netlify serve apenas arquivos estáticos, não executa código Node.js vulnerável.

### Desenvolvimento Local

⚠️ **Risco baixo**: As vulnerabilidades estão em dependências que podem não ser necessárias para o desenvolvimento do site.

## Recomendações

### Curto Prazo (Recomendado)

1. ✅ **Corrigir node-fetch** (JÁ FEITO):
   - Adicionado override no `package.json` para forçar versão 2.6.7
   - Vulnerabilidade corrigida

2. ✅ **Corrigir follow-redirects** (JÁ FEITO):
   - Adicionado override no `package.json` para forçar versão ^1.15.11
   - Vulnerabilidade corrigida

2. **Remover dependência não utilizada**:
   ```bash
   npm uninstall neeo-driver-osx-volume
   ```
   
   Isso removerá todas as vulnerabilidades relacionadas, pois `neeo-driver-osx-volume` não é utilizada no código do site.

3. **Verificar se a dependência é necessária**:
   - Se for apenas para desenvolvimento local, mover para `devDependencies`
   - Se não for necessária, removê-la completamente

### Médio Prazo

1. **Monitorar atualizações**: Verificar periodicamente se os mantenedores das dependências lançaram correções.

2. **Usar dependabot/renovate**: Configurar atualizações automáticas de dependências.

### Longo Prazo

1. **Auditoria de dependências**: Revisar regularmente todas as dependências e remover as não utilizadas.

2. **Usar ferramentas de análise**: Integrar ferramentas como Snyk ou WhiteSource para monitoramento contínuo.

## Verificação Atual

```bash
# Executar auditoria
make audit

# Tentar corrigir automaticamente
make audit-fix

# Ver status completo
make status
```

## Comandos Úteis

```bash
# Listar dependências diretas
npm ls --depth=0

# Verificar árvore de dependências vulneráveis
npm audit

# Remover dependências não utilizadas
npm uninstall <package-name>

# Atualizar dependências
npm update
```

## Referências

- [npm audit documentation](https://docs.npmjs.com/cli/v8/commands/npm-audit)
- [GitHub Security Advisories](https://github.com/advisories)
- [NEØ Security Policy](SECURITY.md)

## Notas Importantes

⚠️ **Para Deploy no Netlify**: Essas vulnerabilidades **não afetam** o site em produção, pois:
- O Netlify serve apenas arquivos estáticos
- Não executa código Node.js no servidor
- O comando de build (`make verify`) apenas valida HTML, não executa código vulnerável

✅ **Segurança do Site**: O site em si é seguro, as vulnerabilidades estão apenas em dependências de desenvolvimento que não são usadas em runtime.

---

**Mantido por**: MELLØ  
**Protocol**: NEØ  
**Domain**: neoprotocol.space


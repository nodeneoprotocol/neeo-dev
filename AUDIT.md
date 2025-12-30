# Auditoria de Código - NEØ Protocol

Este documento descreve como o código deste projeto pode ser auditado e editado para garantir transparência e confiabilidade no contexto de neoprotocol.space.

## Visão Geral

Este projeto segue os princípios de **código aberto editável e auditável** conforme os padrões do NEØ Protocol. O código está disponível para:

- ✅ **Inspeção pública**: Qualquer pessoa pode revisar o código
- ✅ **Auditoria independente**: Terceiros podem verificar a segurança e integridade
- ✅ **Edição e contribuição**: Desenvolvedores podem propor melhorias via Pull Requests
- ✅ **Fork e adaptação**: O código pode ser usado como base para outros projetos

## Estrutura do Projeto

### Build Estático (Atual)

O diretório atual contém o **build estático exportado** do Next.js. Para editar o código:

1. **Localizar o código fonte**: O código fonte original deve estar em um repositório separado
2. **Fazer alterações**: Editar os arquivos fonte (`.tsx`, `.ts`, `.jsx`, `.js`)
3. **Rebuild**: Executar `npm run build` ou `next build` para gerar novos arquivos estáticos
4. **Deploy**: Publicar os arquivos atualizados

### Arquivos Importantes

- `LICENSE`: Licença MIT que permite uso, modificação e distribuição
- `CONTRIBUTING.md`: Guia para contribuições
- `SECURITY.md`: Política de segurança e como reportar vulnerabilidades
- `README.md`: Documentação principal do projeto
- `AUDIT.md`: Este arquivo - guia de auditoria

## Como Auditar o Código

### 1. Verificação de Licença

```bash
# Verificar se a licença está presente
cat LICENSE
```

A licença MIT garante que:
- O código pode ser usado comercialmente
- Modificações são permitidas
- Distribuição é livre
- Não há garantias (uso por sua conta e risco)

### 2. Verificação de Segurança

```bash
# Verificar se há secrets expostos
grep -r "password\|secret\|key\|token" . --exclude-dir=node_modules --exclude-dir=_next

# Verificar arquivos de configuração
cat .gitignore
cat SECURITY.md
```

### 3. Verificação de Dependências

Se houver `package.json`:

```bash
# Verificar dependências
npm audit

# Verificar licenças das dependências
npm license-checker
```

### 4. Verificação de Estrutura

```bash
# Listar estrutura do projeto
tree -L 2 -I 'node_modules|_next|.git'

# Verificar arquivos de configuração
ls -la | grep -E "config|\.json|\.yaml|\.yml"
```

## Como Editar o Código

### Requisitos

1. **Código Fonte**: Acesse o repositório fonte (não apenas o build)
2. **Node.js**: Versão 18+ recomendada
3. **Git**: Para controle de versão

### Processo de Edição

1. **Fork do Repositório**
   ```bash
   git clone <repository-url>
   cd www.neeo.dev
   ```

2. **Instalar Dependências**
   ```bash
   npm install
   ```

3. **Fazer Alterações**
   - Edite os arquivos fonte
   - Siga os padrões em `CONTRIBUTING.md`
   - Mantenha a estrutura protegida por NEØ

4. **Testar Localmente**
   ```bash
   npm run dev
   # ou
   next dev
   ```

5. **Build para Produção**
   ```bash
   npm run build
   # ou
   next build
   ```

6. **Exportar Estático** (se necessário)
   ```bash
   next export
   ```

7. **Commit e Push**
   ```bash
   git add .
   git commit -m "feat: descrição da alteração"
   git push origin feature/nome-da-feature
   ```

8. **Abrir Pull Request**
   - Descreva as mudanças
   - Referencie issues relacionadas
   - Aguarde revisão

## Checklist de Auditoria

Antes de considerar o código auditável, verifique:

- [ ] ✅ Licença de código aberto presente (`LICENSE`)
- [ ] ✅ Documentação completa (`README.md`, `CONTRIBUTING.md`)
- [ ] ✅ Política de segurança (`SECURITY.md`)
- [ ] ✅ Código fonte acessível (não apenas build)
- [ ] ✅ Histórico Git completo e transparente
- [ ] ✅ Sem secrets ou credenciais expostas
- [ ] ✅ Dependências auditadas e atualizadas
- [ ] ✅ Processo de contribuição claro
- [ ] ✅ Build reproduzível
- [ ] ✅ Testes (se aplicável)

## Transparência e Confiança

Para projetos relacionados a neoprotocol.space, a transparência é fundamental:

1. **Código Visível**: Todo o código deve estar disponível publicamente
2. **Histórico Completo**: Commits devem ser descritivos e auditáveis
3. **Sem Backdoors**: Nenhum código oculto ou não documentado
4. **Dependências Conhecidas**: Todas as dependências devem ser listadas e auditáveis
5. **Build Reproduzível**: Qualquer pessoa deve conseguir reproduzir o build

## Reportar Problemas

Se encontrar problemas durante a auditoria:

1. **Segurança**: Siga `SECURITY.md` - reporte via email privado
2. **Bugs**: Abra uma issue no repositório
3. **Melhorias**: Abra uma issue ou Pull Request

## Recursos Adicionais

- [NEØ Protocol Standards](standards/)
- [Contributing Guidelines](CONTRIBUTING.md)
- [Security Policy](SECURITY.md)
- [README Principal](README.md)

---

**Protocol:** NEØ  
**Domain:** neoprotocol.space  
**Author:** MELLØ

Este projeto segue os princípios de código aberto para garantir transparência e auditabilidade.


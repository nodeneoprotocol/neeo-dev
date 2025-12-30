# Guia Rápido - Editar HTMLs Minificados

## 🚀 Início Rápido

### 1. Instalar Dependências

```bash
npm install
```

### 2. Desminificar Arquivos HTML

```bash
./unminify-html.sh
# ou
npm run unminify
```

Isso vai:
- ✅ Criar backup automático
- ✅ Desminificar todos os HTMLs
- ✅ Deixar arquivos editáveis

### 3. Editar Arquivos

Agora você pode editar normalmente:

```bash
cursor index.html
cursor blog.html
# etc...
```

### 4. Re-minificar Após Edições

```bash
./reminify-html.sh
# ou
npm run reminify
```

### 5. Verificar Integridade

```bash
./verify-html.sh
# ou
npm run verify
```

## 📋 Comandos Disponíveis

| Comando | Descrição |
|---------|-----------|
| `npm run unminify` | Desminifica todos os HTMLs |
| `npm run reminify` | Re-minifica após edições |
| `npm run verify` | Verifica integridade dos arquivos |
| `npm run format` | Formata HTMLs usando Prettier |

## ⚠️ Importante

- **Sempre** faça backup antes de editar (o script faz isso automaticamente)
- **Teste** localmente antes de fazer deploy
- **Mantenha** scripts do Next.js intactos (não edite tags `<script>` com `self.__next_f`)

## 📚 Documentação Completa

Veja `HTML_WORKFLOW.md` para documentação detalhada.

---

**Protocol:** NEØ  
**Domain:** neoprotocol.space


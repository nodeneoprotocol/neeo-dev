# Workflow para Editar HTMLs Minificados

## Visão Geral

Este projeto contém arquivos HTML minificados (builds estáticos do Next.js) que foram perdidos do código fonte original. Este workflow permite editar esses arquivos de forma segura.

## Processo Completo

### 1. Desminificar Arquivos HTML

```bash
./unminify-html.sh
```

**O que faz:**
- ✅ Cria backup automático dos arquivos originais
- ✅ Desminifica todos os arquivos HTML
- ✅ Preserva estrutura Next.js e scripts inline
- ✅ Cria cópias em `html-unminified/` para referência

**Resultado:**
- Arquivos originais ficam desminificados (editáveis)
- Backup completo em `.html-backup-YYYYMMDD-HHMMSS/`
- Cópias em `html-unminified/` para referência

### 2. Editar Arquivos HTML

Agora você pode editar os arquivos HTML normalmente:

```bash
# Editar qualquer arquivo HTML
cursor index.html
cursor blog.html
cursor projects.html
# etc...
```

**Arquivos disponíveis para edição:**
- `index.html` - Página principal
- `blog.html` - Lista de posts
- `projects.html` - Lista de projetos
- `blog/*.html` - Posts individuais
- `projects/*.html` - Páginas de projetos

### 3. Re-minificar Arquivos HTML

Após fazer as edições:

```bash
./reminify-html.sh
```

**O que faz:**
- ✅ Cria backup antes de re-minificar
- ✅ Re-minifica preservando estrutura Next.js
- ✅ Verifica integridade dos arquivos
- ✅ Mantém scripts inline funcionando

**Resultado:**
- Arquivos re-minificados prontos para deploy
- Backup disponível em caso de problemas

## Estrutura de Diretórios

```
www.neeo.dev/
├── index.html              # Arquivos HTML principais
├── blog.html
├── projects.html
├── blog/
│   └── *.html
├── projects/
│   └── *.html
├── html-unminified/        # Cópias desminificadas (referência)
├── .html-backup-*/         # Backups automáticos
├── unminify-html.sh        # Script de desminificação
├── reminify-html.sh        # Script de re-minificação
└── .prettierrc.json        # Configuração do Prettier
```

## Exemplo de Uso Completo

```bash
# 1. Desminificar
./unminify-html.sh

# 2. Editar arquivos
cursor index.html
# Faça suas alterações...

# 3. Re-minificar
./reminify-html.sh

# 4. Testar localmente
python3 -m http.server 8000
# Abra http://localhost:8000 no navegador

# 5. Se tudo estiver OK, fazer deploy
```

## Verificações de Segurança

### Antes de Editar

- ✅ Backup automático é criado
- ✅ Arquivos originais são preservados
- ✅ Cópias de referência são mantidas

### Após Re-minificar

- ✅ Verificação de integridade automática
- ✅ Validação de estrutura HTML
- ✅ Verificação de tamanho dos arquivos
- ✅ Backup disponível para restauração

## Restaurar do Backup

Se algo der errado:

```bash
# Listar backups disponíveis
ls -la .html-backup-*

# Restaurar um backup específico
BACKUP_DIR=".html-backup-20241228-120000"
cp -r "$BACKUP_DIR"/* .
```

## Dicas Importantes

### ⚠️ Preservar Estrutura Next.js

Ao editar, mantenha:
- Scripts inline do Next.js (`<script>` tags)
- Estrutura de dados do React (`self.__next_f`)
- Links para `_next/static/`
- Meta tags e configurações

### ✅ Seguro para Editar

Você pode editar com segurança:
- Textos e conteúdo
- Links internos
- Meta tags (title, description)
- Estrutura HTML básica
- Classes CSS

### ❌ Evite Modificar

Não modifique diretamente:
- Scripts do Next.js (`<script>` com `self.__next_f`)
- Caminhos para `_next/static/`
- Estrutura de dados serializados do React

## Troubleshooting

### Erro: "Prettier não encontrado"

```bash
# Instalar Prettier localmente
npm install
```

### Arquivo corrompido após re-minificar

```bash
# Restaurar do backup mais recente
ls -lt .html-backup-* | head -1
# Copiar arquivos do backup
```

### Arquivos muito grandes

Se os arquivos HTML forem muito grandes (>10MB), considere:
- Editar apenas seções específicas
- Usar ferramentas de busca e substituição
- Processar arquivos individualmente

## Próximos Passos

1. **Desminificar**: Execute `./unminify-html.sh`
2. **Editar**: Faça suas alterações nos arquivos HTML
3. **Re-minificar**: Execute `./reminify-html.sh`
4. **Testar**: Verifique localmente antes de fazer deploy
5. **Deploy**: Publique os arquivos atualizados

---

**Protocol:** NEØ  
**Domain:** neoprotocol.space  
**Author:** MELLØ

Este workflow garante que você possa editar os arquivos HTML de forma segura, mesmo sem o código fonte original.


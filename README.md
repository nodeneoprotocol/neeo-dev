# NEØ — Dev Workspace

**A template-based continuity system for development.**

Work must survive failure.

This repository is not a personal setup. It is a **replicable template** designed to be forked, adapted and maintained as a long-living development workspace.

[![Sponsor neomello](https://img.shields.io/badge/Sponsor-neomello-ff008e?style=for-the-badge\&logo=githubsponsors\&logoColor=white)](https://github.com/sponsors/neomello)

---

## Why this exists

Most development environments are fragile, implicit and impossible to rebuild.

NEØ Dev Workspace exists to enforce one idea:
**your environment must be recoverable, deterministic and portable**.

If a machine disappears, context does not.

---

## What you get

* Codified standards for shell, markdown and AI behavior
* Automated installation and recovery
* A clean structure for active projects
* A reproducible environment that can be rebuilt from zero

This repository does not document the environment.
It **recreates** it.

---

## Quick Start

```bash
cd ~/CODIGOS
git clone https://github.com/neomello/neo-template neo-dev
cd neo-dev
chmod +x scripts/install.sh
./scripts/install.sh
```

Secrets are externalized by design:

```bash
cursor ~/.zshrc.secrets
source ~/.zshrc
```

New machine. Same context.

---

## Why sponsor this

This work is public, but it is not free.

Sponsoring means supporting:

* Reproducible development environments
* Failure-resistant workflows
* Infrastructure that outlives hardware

You are not sponsoring a person.
You are sponsoring a **pattern**.

If this template saved you time, prevented loss, or clarified your workflow, sponsorship is simply returning value to the system.

[![Sponsor neomello](https://img.shields.io/badge/Sponsor-neomello-ff008e?style=for-the-badge\&logo=githubsponsors\&logoColor=white)](https://github.com/sponsors/neomello)

---

## Repository

[https://github.com/neomello/neo-template](https://github.com/neomello/neo-template)

---

## Código Editável e Auditável

Este projeto segue os princípios de **código aberto editável e auditável** para neoprotocol.space:

- ✅ **Licença MIT**: Código livre para uso, modificação e distribuição
- ✅ **Transparência Total**: Todo o código está disponível para inspeção pública
- ✅ **Auditoria Independente**: Terceiros podem verificar segurança e integridade
- ✅ **Contribuições Abertas**: Pull Requests são bem-vindos e revisados

### Documentação de Auditoria

- **[AUDIT.md](AUDIT.md)**: Guia completo sobre como auditar e editar o código
- **[LICENSE](LICENSE)**: Licença MIT de código aberto
- **[CONTRIBUTING.md](CONTRIBUTING.md)**: Guia para contribuições
- **[SECURITY.md](SECURITY.md)**: Política de segurança

### Para Desenvolvedores

Este repositório contém o **build estático exportado**. Para editar o código:

1. Acesse o repositório fonte (se disponível)
2. Siga o guia em [AUDIT.md](AUDIT.md)
3. Faça suas alterações seguindo [CONTRIBUTING.md](CONTRIBUTING.md)
4. Abra um Pull Request para revisão

### Transparência e Confiança

Para garantir confiança no contexto de neoprotocol.space:

- 🔍 **Código Visível**: Todo o código está disponível publicamente
- 📝 **Histórico Completo**: Commits descritivos e auditáveis
- 🔒 **Sem Backdoors**: Nenhum código oculto ou não documentado
- 📦 **Dependências Conhecidas**: Todas listadas e auditáveis
- 🔨 **Build Reproduzível**: Qualquer pessoa pode reproduzir o build

---

> Expand until silence becomes structure.

**Author:** MELLØ  
**Protocol:** NEØ  
**Domain:** neoprotocol.space

This template evolves.
Inconsistency does not.

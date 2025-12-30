.PHONY: help install clean format lint verify unminify reminify build test serve deploy audit check dev content-validate content-template content-apply

# Variáveis
NODE = node
NPM = npm
SHELL = /bin/bash

# Cores para output
BLUE = \033[0;34m
GREEN = \033[0;32m
YELLOW = \033[1;33m
RED = \033[0;31m
NC = \033[0m # No Color

##@ Geral

help: ## Mostra esta mensagem de ajuda
	@echo "$(BLUE)NEØ Protocol - Makefile$(NC)"
	@echo "$(BLUE)================================$(NC)"
	@echo ""
	@echo "Comandos disponíveis:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(GREEN)%-15s$(NC) %s\n", $$1, $$2}'
	@echo ""

##@ Instalação e Dependências

install: ## Instala dependências npm
	@echo "$(BLUE)📦 Instalando dependências...$(NC)"
	@$(NPM) install
	@echo "$(GREEN)✅ Dependências instaladas$(NC)"

install-ci: ## Instala dependências para CI (sem opcionais)
	@echo "$(BLUE)📦 Instalando dependências (CI)...$(NC)"
	@$(NPM) ci
	@echo "$(GREEN)✅ Dependências instaladas$(NC)"

##@ Qualidade de Código

format: ## Formata arquivos HTML usando Prettier
	@echo "$(BLUE)✨ Formatando arquivos HTML...$(NC)"
	@$(NPM) run format
	@echo "$(GREEN)✅ Formatação concluída$(NC)"

lint: ## Executa linting HTML usando Hint
	@echo "$(BLUE)🔍 Executando linting...$(NC)"
	@$(NPM) run lint
	@echo "$(GREEN)✅ Linting concluído$(NC)"

hint: lint ## Alias para lint

verify: ## Verifica integridade dos arquivos HTML
	@echo "$(BLUE)🔍 Verificando integridade HTML...$(NC)"
	@./verify-html.sh
	@echo "$(GREEN)✅ Verificação concluída$(NC)"

check: format lint verify ## Executa formatação, linting e verificação (completo)

##@ Minificação HTML

unminify: ## Desminifica arquivos HTML para edição
	@echo "$(BLUE)🔧 Desminificando HTML...$(NC)"
	@./unminify-html.sh

reminify: ## Re-minifica arquivos HTML para produção
	@echo "$(BLUE)🔧 Re-minificando HTML...$(NC)"
	@./reminify-html.sh

##@ Build e Deploy

build: verify ## Prepara projeto para build/deploy (verifica integridade)
	@echo "$(BLUE)🏗️  Preparando build...$(NC)"
	@echo "$(GREEN)✅ Build preparado$(NC)"
	@echo "$(YELLOW)ℹ️  Este é um site estático - não há processo de build$(NC)"

build-production: reminify verify ## Build para produção (re-minifica e verifica)
	@echo "$(BLUE)🏗️  Build de produção...$(NC)"
	@$(MAKE) reminify
	@$(MAKE) verify
	@echo "$(GREEN)✅ Build de produção concluído$(NC)"

##@ Limpeza

clean: ## Remove arquivos temporários e backups
	@echo "$(BLUE)🧹 Limpando arquivos temporários...$(NC)"
	@rm -rf .html-backup-*
	@rm -rf html-unminified
	@rm -rf node_modules/.cache
	@rm -rf hint-report
	@find . -name "*.log" -not -path "./node_modules/*" -delete
	@find . -name ".DS_Store" -delete
	@echo "$(GREEN)✅ Limpeza concluída$(NC)"

clean-all: clean ## Remove tudo incluindo node_modules (use com cuidado)
	@echo "$(YELLOW)⚠️  Removendo node_modules...$(NC)"
	@rm -rf node_modules
	@rm -f package-lock.json
	@echo "$(GREEN)✅ Limpeza completa concluída$(NC)"

##@ Servidor Local

serve: ## Inicia servidor HTTP local para testes (porta 8000)
	@echo "$(BLUE)🚀 Iniciando servidor local em http://localhost:8000$(NC)"
	@if command -v python3 &> /dev/null; then \
		python3 -m http.server 8000; \
	elif command -v python &> /dev/null; then \
		python -m SimpleHTTPServer 8000; \
	elif command -v php &> /dev/null; then \
		php -S localhost:8000; \
	else \
		echo "$(RED)❌ Nenhum servidor HTTP encontrado (python3/python/php)$(NC)"; \
		echo "$(YELLOW)💡 Instale python3, python ou php para usar este comando$(NC)"; \
		exit 1; \
	fi

##@ Desenvolvimento

dev: ## Ambiente de desenvolvimento (prepara HTML e inicia servidor local)
	@echo "$(BLUE)🛠️  Preparando ambiente de desenvolvimento...$(NC)"
	@echo ""
	@if [ ! -d "node_modules" ]; then \
		echo "$(YELLOW)📦 Instalando dependências...$(NC)"; \
		$(MAKE) install; \
	fi
	@if [ ! -d "html-unminified" ]; then \
		echo "$(YELLOW)🔧 Desminificando HTML para edição...$(NC)"; \
		$(MAKE) unminify > /dev/null 2>&1 || true; \
		echo "$(GREEN)✅ HTML desminificado$(NC)"; \
	else \
		echo "$(GREEN)✅ HTML já está desminificado$(NC)"; \
	fi
	@echo ""
	@echo "$(GREEN)✅ Ambiente de desenvolvimento pronto!$(NC)"
	@echo ""
	@echo "$(YELLOW)📝 Arquivos editáveis em: html-unminified/$(NC)"
	@echo "$(YELLOW)🌐 Iniciando servidor local...$(NC)"
	@echo "$(YELLOW)💡 Para parar o servidor, pressione Ctrl+C$(NC)"
	@echo ""
	@$(MAKE) serve

##@ Segurança

audit: ## Verifica vulnerabilidades nas dependências
	@echo "$(BLUE)🔒 Verificando vulnerabilidades...$(NC)"
	@$(NPM) audit
	@echo "$(GREEN)✅ Auditoria concluída$(NC)"

audit-fix: ## Tenta corrigir vulnerabilidades automaticamente
	@echo "$(BLUE)🔒 Corrigindo vulnerabilidades...$(NC)"
	@$(NPM) audit fix
	@echo "$(GREEN)✅ Correção concluída$(NC)"

audit-report: ## Gera relatório detalhado de vulnerabilidades
	@echo "$(BLUE)🔒 Relatório de Vulnerabilidades$(NC)"
	@echo "$(BLUE)===================================$(NC)"
	@echo ""
	@$(NPM) audit --json 2>/dev/null | $(NODE) -e "const data = JSON.parse(require('fs').readFileSync(0, 'utf-8')); console.log('Vulnerabilidades:', data.metadata.vulnerabilities.total); console.log('  Críticas:', data.metadata.vulnerabilities.critical || 0); console.log('  Altas:', data.metadata.vulnerabilities.high || 0); console.log('  Médias:', data.metadata.vulnerabilities.moderate || 0); console.log('  Baixas:', data.metadata.vulnerabilities.low || 0);" || $(NPM) audit
	@echo ""
	@echo "$(YELLOW)ℹ️  Para detalhes completos, veja: VULNERABILITIES.md$(NC)"

##@ Deploy

deploy-check: check build-production ## Verifica tudo antes de fazer deploy
	@echo "$(BLUE)🚀 Preparando para deploy...$(NC)"
	@$(MAKE) check
	@$(MAKE) build-production
	@echo "$(GREEN)✅ Projeto pronto para deploy$(NC)"

deploy-netlify: deploy-check ## Prepara projeto para deploy no Netlify
	@echo "$(BLUE)🚀 Preparando para deploy no Netlify...$(NC)"
	@if [ ! -f netlify.toml ]; then \
		echo "$(RED)❌ Arquivo netlify.toml não encontrado$(NC)"; \
		exit 1; \
	fi
	@$(MAKE) deploy-check
	@echo "$(GREEN)✅ Pronto para deploy no Netlify$(NC)"
	@echo "$(YELLOW)ℹ️  Execute: netlify deploy ou configure CI/CD$(NC)"

##@ Conteúdo

content-validate: ## Valida arquivo de conteúdo JSON (use: make content-validate FILE=content/cliente.json)
	@if [ -z "$(FILE)" ]; then \
		echo "$(RED)❌ Especifique o arquivo: make content-validate FILE=content/cliente.json$(NC)"; \
		exit 1; \
	fi
	@if [ ! -f "$(FILE)" ]; then \
		echo "$(RED)❌ Arquivo não encontrado: $(FILE)$(NC)"; \
		exit 1; \
	fi
	@echo "$(BLUE)🔍 Validando conteúdo: $(FILE)$(NC)"
	@cd content && $(NODE) validate-content.js ../$(FILE)

content-template: ## Cria novo arquivo de conteúdo a partir do template (use: make content-template NAME=cliente)
	@if [ -z "$(NAME)" ]; then \
		echo "$(RED)❌ Especifique o nome: make content-template NAME=cliente$(NC)"; \
		exit 1; \
	fi
	@if [ -f "content/content-$(NAME).json" ]; then \
		echo "$(YELLOW)⚠️  Arquivo já existe: content/content-$(NAME).json$(NC)"; \
		echo "$(YELLOW)💡 Use outro nome ou remova o arquivo existente$(NC)"; \
		exit 1; \
	fi
	@cp content/content-template.json content/content-$(NAME).json
	@echo "$(GREEN)✅ Template criado: content/content-$(NAME).json$(NC)"
	@echo "$(YELLOW)💡 Edite o arquivo e valide com: make content-validate FILE=content/content-$(NAME).json$(NC)"

content-apply: ## Aplica conteúdo JSON aos arquivos HTML (use: make content-apply FILE=content/cliente.json)
	@if [ -z "$(FILE)" ]; then \
		echo "$(RED)❌ Especifique o arquivo: make content-apply FILE=content/cliente.json$(NC)"; \
		exit 1; \
	fi
	@if [ ! -f "$(FILE)" ]; then \
		echo "$(RED)❌ Arquivo não encontrado: $(FILE)$(NC)"; \
		exit 1; \
	fi
	@echo "$(BLUE)🔄 Aplicando conteúdo: $(FILE)$(NC)"
	@cd content && $(NODE) apply-content.js ../$(FILE)

##@ Utilitários

test: verify ## Alias para verify (para compatibilidade)
	@$(MAKE) verify

status: ## Mostra status do projeto
	@echo "$(BLUE)📊 Status do Projeto NEØ Protocol$(NC)"
	@echo "$(BLUE)==================================$(NC)"
	@echo ""
	@echo "$(GREEN)Arquivos HTML:$(NC)"
	@find . -name "*.html" -not -path "*/_next/*" -not -path "*/node_modules/*" -not -path "*/.html-backup-*/*" -not -path "*/html-unminified/*" | wc -l | xargs echo "  Total:"
	@echo ""
	@echo "$(GREEN)Diretórios:$(NC)"
	@echo "  html-unminified: $$([ -d html-unminified ] && echo 'existe' || echo 'não existe')"
	@echo "  _next: $$([ -d _next ] && echo 'existe' || echo 'não existe')"
	@echo ""
	@echo "$(GREEN)Node.js:$(NC)"
	@$(NODE) --version 2>/dev/null || echo "  não instalado"
	@echo ""
	@echo "$(GREEN)npm:$(NC)"
	@$(NPM) --version 2>/dev/null || echo "  não instalado"
	@echo ""
	@if [ -d node_modules ]; then \
		echo "$(GREEN)✅ Dependências instaladas$(NC)"; \
	else \
		echo "$(YELLOW)⚠️  Dependências não instaladas (execute: make install)$(NC)"; \
	fi

.DEFAULT_GOAL := help


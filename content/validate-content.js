#!/usr/bin/env node

/**
 * Script de validação de conteúdo
 * Verifica se os textos respeitam os limites de caracteres definidos
 * 
 * Uso: node validate-content.js content-template.json
 */

const fs = require('fs');
const path = require('path');

// Limites de caracteres definidos no template
const LIMITS = {
  header: {
    logo: { text: 5 },
    navigation: { items: { label: 20 } }
  },
  hero: {
    name: { firstLine: 12, secondLine: 12 },
    tag: { text: 30 },
    description: { text: 200, recommended: 150 },
    cta: { primary: { text: 25 }, secondary: { text: 25 } },
    stats: { value: 10, label: 20 },
    scrollIndicator: { text: 10 }
  },
  archive: {
    badge: { text: 40 },
    title: { text: 25 },
    description: { text: 120, recommended: 100 },
    cta: { text: 30 }
  },
  projectsPage: {
    badge: { text: 35 },
    title: { firstLine: 15, secondLine: 15 },
    description: { text: 200, recommended: 180 }
  },
  blogPage: {
    badge: { text: 35 },
    title: { firstLine: 15, secondLine: 15 },
    description: { text: 200, recommended: 180 }
  },
  contact: {
    badge: { text: 40 },
    title: { text: 30 },
    description: { text: 150, recommended: 120 }
  }
};

function countCharacters(str) {
  if (!str) return 0;
  return str.length;
}

function validateField(value, limit, fieldName, isRecommended = false) {
  const count = countCharacters(value);
  const prefix = isRecommended ? '⚠️  RECOMENDAÇÃO' : '❌ ERRO';
  
  if (count > limit) {
    console.log(`${prefix}: ${fieldName}`);
    console.log(`   Limite: ${limit} caracteres | Atual: ${count} caracteres`);
    console.log(`   Texto: "${value}"`);
    console.log('');
    return false;
  }
  
  if (isRecommended && count > limit) {
    console.log(`✅ ${fieldName}: ${count}/${limit} caracteres`);
  }
  
  return true;
}

function validateContent(content) {
  let hasErrors = false;
  let hasWarnings = false;

  console.log('🔍 Validando conteúdo...\n');

  // Header
  if (content.header) {
    if (content.header.logo?.text) {
      if (!validateField(content.header.logo.text, LIMITS.header.logo.text, 'Header Logo')) {
        hasErrors = true;
      }
    }
    
    if (content.header.navigation?.items) {
      content.header.navigation.items.forEach((item, index) => {
        if (!validateField(item.label, LIMITS.header.navigation.items.label, `Navigation Item ${item.id || index + 1}`)) {
          hasErrors = true;
        }
      });
    }
  }

  // Hero Section
  if (content.hero?.section) {
    const hero = content.hero.section;
    
    if (hero.name) {
      if (hero.name.firstLine && !validateField(hero.name.firstLine, LIMITS.hero.name.firstLine, 'Hero Name (Primeira Linha)')) {
        hasErrors = true;
      }
      if (hero.name.secondLine && !validateField(hero.name.secondLine, LIMITS.hero.name.secondLine, 'Hero Name (Segunda Linha)')) {
        hasErrors = true;
      }
    }
    
    if (hero.tag?.text) {
      if (!validateField(hero.tag.text, LIMITS.hero.tag.text, 'Hero Tag')) {
        hasErrors = true;
      }
    }
    
    if (hero.description?.text) {
      const count = countCharacters(hero.description.text);
      if (count > LIMITS.hero.description.text) {
        if (!validateField(hero.description.text, LIMITS.hero.description.text, 'Hero Description')) {
          hasErrors = true;
        }
      } else if (count > LIMITS.hero.description.recommended) {
        console.log(`⚠️  RECOMENDAÇÃO: Hero Description`);
        console.log(`   Recomendado: ${LIMITS.hero.description.recommended} caracteres | Atual: ${count} caracteres`);
        console.log('');
        hasWarnings = true;
      }
    }
    
    if (hero.cta?.primary?.text) {
      if (!validateField(hero.cta.primary.text, LIMITS.hero.cta.primary.text, 'Hero CTA Primary')) {
        hasErrors = true;
      }
    }
    
    if (hero.cta?.secondary?.text) {
      if (!validateField(hero.cta.secondary.text, LIMITS.hero.cta.secondary.text, 'Hero CTA Secondary')) {
        hasErrors = true;
      }
    }
  }

  // Archive Section
  if (content.archive?.section) {
    const archive = content.archive.section;
    
    if (archive.title?.text) {
      if (!validateField(archive.title.text, LIMITS.archive.title.text, 'Archive Title')) {
        hasErrors = true;
      }
    }
    
    if (archive.description?.text) {
      const count = countCharacters(archive.description.text);
      if (count > LIMITS.archive.description.text) {
        if (!validateField(archive.description.text, LIMITS.archive.description.text, 'Archive Description')) {
          hasErrors = true;
        }
      } else if (count > LIMITS.archive.description.recommended) {
        console.log(`⚠️  RECOMENDAÇÃO: Archive Description`);
        console.log(`   Recomendado: ${LIMITS.archive.description.recommended} caracteres | Atual: ${count} caracteres`);
        console.log('');
        hasWarnings = true;
      }
    }
  }

  // Projects Page
  if (content.projectsPage) {
    if (content.projectsPage.title?.firstLine) {
      if (!validateField(content.projectsPage.title.firstLine, LIMITS.projectsPage.title.firstLine, 'Projects Page Title (Primeira Linha)')) {
        hasErrors = true;
      }
    }
    if (content.projectsPage.title?.secondLine) {
      if (!validateField(content.projectsPage.title.secondLine, LIMITS.projectsPage.title.secondLine, 'Projects Page Title (Segunda Linha)')) {
        hasErrors = true;
      }
    }
  }

  // Blog Page
  if (content.blogPage) {
    if (content.blogPage.title?.firstLine) {
      if (!validateField(content.blogPage.title.firstLine, LIMITS.blogPage.title.firstLine, 'Blog Page Title (Primeira Linha)')) {
        hasErrors = true;
      }
    }
    if (content.blogPage.title?.secondLine) {
      if (!validateField(content.blogPage.title.secondLine, LIMITS.blogPage.title.secondLine, 'Blog Page Title (Segunda Linha)')) {
        hasErrors = true;
      }
    }
  }

  // Contact Section
  if (content.contact?.section) {
    if (content.contact.section.title?.text) {
      if (!validateField(content.contact.section.title.text, LIMITS.contact.title.text, 'Contact Title')) {
        hasErrors = true;
      }
    }
  }

  // Resultado final
  console.log('\n' + '='.repeat(50));
  if (hasErrors) {
    console.log('❌ VALIDAÇÃO FALHOU: Corrija os erros acima');
    process.exit(1);
  } else if (hasWarnings) {
    console.log('⚠️  VALIDAÇÃO COM AVISOS: Revise as recomendações acima');
    process.exit(0);
  } else {
    console.log('✅ VALIDAÇÃO PASSOU: Todos os campos estão dentro dos limites!');
    process.exit(0);
  }
}

// Main
const args = process.argv.slice(2);

if (args.length === 0) {
  console.log('Uso: node validate-content.js <arquivo-json>');
  console.log('Exemplo: node validate-content.js content-template.json');
  process.exit(1);
}

const filePath = args[0];

if (!fs.existsSync(filePath)) {
  console.error(`❌ Arquivo não encontrado: ${filePath}`);
  process.exit(1);
}

try {
  const fileContent = fs.readFileSync(filePath, 'utf8');
  const content = JSON.parse(fileContent);
  validateContent(content);
} catch (error) {
  if (error instanceof SyntaxError) {
    console.error('❌ Erro ao parsear JSON:', error.message);
  } else {
    console.error('❌ Erro:', error.message);
  }
  process.exit(1);
}


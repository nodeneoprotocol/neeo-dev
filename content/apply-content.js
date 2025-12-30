#!/usr/bin/env node

/**
 * Script para aplicar conteúdo do JSON nos arquivos HTML
 * Substitui todos os textos do site baseado no arquivo de conteúdo
 * 
 * Uso: node apply-content.js content/cliente.json
 */

const fs = require('fs');
const path = require('path');

// Mapeamento de substituições baseado na estrutura do JSON
function buildReplacements(content) {
  const replacements = [];

  // Header - Logo
  if (content.header?.logo?.text) {
    const logoText = content.header.logo.text;
    const highlightedLetter = content.header.logo.highlightedLetter || logoText[logoText.length - 1];
    const beforeHighlight = logoText.slice(0, logoText.indexOf(highlightedLetter));
    const afterHighlight = logoText.slice(logoText.indexOf(highlightedLetter) + 1);
    
    // Padrão: MH<span class="text-signal">B</span>D
    replacements.push({
      pattern: /MH<span class="text-signal">B<\/span>D/g,
      replacement: `${beforeHighlight}<span class="text-signal">${highlightedLetter}</span>${afterHighlight}`
    });
    
    // Também substituir apenas o texto sem span (caso exista)
    replacements.push({
      pattern: /MHBD/g,
      replacement: logoText
    });
  }

  // Header - Navigation
  if (content.header?.navigation?.items) {
    content.header.navigation.items.forEach((item, index) => {
      const id = String(index + 1).padStart(2, '0');
      if (item.label) {
        replacements.push({
          pattern: new RegExp(`\\[${id}\\]\\s*${getCurrentNavLabel(id)}`, 'gi'),
          replacement: `[${id}] ${item.label}`
        });
      }
    });
  }

  // Header - Timezone e Year
  if (content.client?.timezone) {
    replacements.push({
      pattern: /UTC\+03:00/g,
      replacement: content.client.timezone
    });
  }
  if (content.client?.year) {
    replacements.push({
      pattern: /<span class="text-signal">2025<\/span>/g,
      replacement: `<span class="text-signal">${content.client.year}</span>`
    });
  }

  // Hero - Operator ID
  if (content.hero?.section?.operatorId?.text) {
    replacements.push({
      pattern: /OPERATOR_ID: MB-001/g,
      replacement: content.hero.section.operatorId.text
    });
  }

  // Hero - Nome (primeira e segunda linha)
  if (content.hero?.section?.name) {
    if (content.hero.section.name.firstLine) {
      // Padrão: <span class="text-ink">Muhammed</span><br /><span class="text-muted">Bodruk</span>
      replacements.push({
        pattern: /<span class="text-ink">Muhammed<\/span>/g,
        replacement: `<span class="text-ink">${content.hero.section.name.firstLine}</span>`
      });
      // Também no formato minificado
      replacements.push({
        pattern: /"text-ink","children":"Muhammed"/g,
        replacement: `"text-ink","children":"${content.hero.section.name.firstLine}"`
      });
    }
    if (content.hero.section.name.secondLine) {
      replacements.push({
        pattern: /<span class="text-muted">Bodruk<\/span>/g,
        replacement: `<span class="text-muted">${content.hero.section.name.secondLine}</span>`
      });
      // Também no formato minificado
      replacements.push({
        pattern: /"text-muted","children":"Bodruk"/g,
        replacement: `"text-muted","children":"${content.hero.section.name.secondLine}"`
      });
    }
  }

  // Hero - Tag
  if (content.hero?.section?.tag?.text) {
    replacements.push({
      pattern: />Fullstack AI Developer</g,
      replacement: `>${content.hero.section.tag.text}<`
    });
  }

  // Hero - Description
  if (content.hero?.section?.description?.text) {
    // Padrão com quebra de linha possível
    replacements.push({
      pattern: /NODE MELLØ is a fullstack AI developer focused on secure, scalable systems\. He builds data-driven\s+products with strong architecture and pragmatic tooling\./g,
      replacement: content.hero.section.description.text
    });
    // Padrão em uma linha
    replacements.push({
      pattern: /NODE MELLØ is a fullstack AI developer focused on secure, scalable systems\. He builds data-driven products with strong architecture and pragmatic tooling\./g,
      replacement: content.hero.section.description.text
    });
  }

  // Hero - CTA Primary
  if (content.hero?.section?.cta?.primary?.text) {
    replacements.push({
      pattern: />Initiate Contact</g,
      replacement: `>${content.hero.section.cta.primary.text}<`
    });
  }

  // Hero - CTA Secondary
  if (content.hero?.section?.cta?.secondary?.text) {
    replacements.push({
      pattern: />View Archive</g,
      replacement: `>${content.hero.section.cta.secondary.text}<`
    });
  }

  // Hero - Stats
  if (content.hero?.section?.stats) {
    content.hero.section.stats.forEach((stat, index) => {
      const statLabels = ['YEARS ACTIVE', 'PROJECTS DEPLOYED', 'CURIOSITY INDEX'];
      if (statLabels[index] && stat.label) {
        replacements.push({
          pattern: new RegExp(statLabels[index], 'g'),
          replacement: stat.label
        });
      }
      if (stat.value) {
        // Substituir valores nas stats (precisa ser mais específico)
        const valuePatterns = [
          { pattern: /<div class="font-mono text-3xl md:text-4xl font-bold text-ink">5\+<\/div>\s*<div class="font-mono text-\[10px\] text-muted tracking-\[0\.15em\] mt-2 uppercase">YEARS ACTIVE<\/div>/, index: 0 },
          { pattern: /<div class="font-mono text-3xl md:text-4xl font-bold text-ink">3<\/div>\s*<div class="font-mono text-\[10px\] text-muted tracking-\[0\.15em\] mt-2 uppercase">\s*PROJECTS DEPLOYED/, index: 1 },
          { pattern: /<div class="font-mono text-3xl md:text-4xl font-bold text-ink">∞<\/div>\s*<div class="font-mono text-\[10px\] text-muted tracking-\[0\.15em\] mt-2 uppercase">CURIOSITY INDEX<\/div>/, index: 2 }
        ];
        if (valuePatterns[index]) {
          replacements.push({
            pattern: valuePatterns[index].pattern,
            replacement: `<div class="font-mono text-3xl md:text-4xl font-bold text-ink">${stat.value}</div>\n                    <div class="font-mono text-[10px] text-muted tracking-[0.15em] mt-2 uppercase">${stat.label}</div>`
          });
        }
      }
    });
  }

  // Archive Section - Badge
  if (content.archive?.section?.badge?.text) {
    replacements.push({
      pattern: /SECTION_02 \/\/ BLUEPRINT_ARCHIVE/g,
      replacement: content.archive.section.badge.text
    });
  }

  // Archive Section - Title
  if (content.archive?.section?.title?.text) {
    replacements.push({
      pattern: /Featured Projects/g,
      replacement: content.archive.section.title.text
    });
  } else if (content.archive?.section?.title?.firstLine && content.archive?.section?.title?.secondLine) {
    replacements.push({
      pattern: /Featured Projects/g,
      replacement: `${content.archive.section.title.firstLine}<br /><span class="text-muted">${content.archive.section.title.secondLine}</span>`
    });
  }

  // Archive Section - Description
  if (content.archive?.section?.description?.text) {
    replacements.push({
      pattern: /High-impact systems designed for scale, security, and intelligence\./g,
      replacement: content.archive.section.description.text
    });
  }

  // Archive Section - CTA
  if (content.archive?.section?.cta?.text) {
    replacements.push({
      pattern: />View Full Archive →</g,
      replacement: `>${content.archive.section.cta.text}<`
    });
  }

  // Projects Page - Badge
  if (content.projectsPage?.badge?.text) {
    replacements.push({
      pattern: /ARCHIVE \/\/ ALL_BLUEPRINTS/g,
      replacement: content.projectsPage.badge.text
    });
  }

  // Projects Page - Title
  if (content.projectsPage?.title) {
    if (content.projectsPage.title.firstLine && content.projectsPage.title.secondLine) {
      replacements.push({
        pattern: /Blueprint<br \/><span class="text-muted">Archive<\/span>/g,
        replacement: `${content.projectsPage.title.firstLine}<br /><span class="text-muted">${content.projectsPage.title.secondLine}</span>`
      });
    }
  }

  // Projects Page - Description
  if (content.projectsPage?.description?.text) {
    replacements.push({
      pattern: /Complete index of deployed systems, experimental architectures, and classified prototypes\. Each\s+project includes technical blueprints and implementation details\./g,
      replacement: content.projectsPage.description.text
    });
  }

  // Blog Page - Badge
  if (content.blogPage?.badge?.text) {
    replacements.push({
      pattern: /INTEL \/\/ ALL_TRANSMISSIONS/g,
      replacement: content.blogPage.badge.text
    });
  }

  // Blog Page - Title
  if (content.blogPage?.title) {
    if (content.blogPage.title.firstLine && content.blogPage.title.secondLine) {
      replacements.push({
        pattern: /Intel<br \/><span class="text-muted">Feed<\/span>/g,
        replacement: `${content.blogPage.title.firstLine}<br /><span class="text-muted">${content.blogPage.title.secondLine}</span>`
      });
    }
  }

  // Blog Page - Description
  if (content.blogPage?.description?.text) {
    replacements.push({
      pattern: /Technical analysis, security research, AI developments, and field reports from ongoing operations\. Raw\s+signal, processed intelligence\./g,
      replacement: content.blogPage.description.text
    });
  }

  // Intel Section - Badge
  if (content.intelSection?.badge?.text) {
    replacements.push({
      pattern: /SECTION_03 \/\/ INTEL_FEED/g,
      replacement: content.intelSection.badge.text
    });
  }

  // Intel Section - Title
  if (content.intelSection?.title?.text) {
    replacements.push({
      pattern: /Recent Transmissions/g,
      replacement: content.intelSection.title.text
    });
  }

  // Intel Section - Subtitle/Description
  if (content.intelSection?.subtitle?.text) {
    replacements.push({
      pattern: /Technical analysis, field reports, and research notes from the lab\./g,
      replacement: content.intelSection.subtitle.text
    });
  }

  // Contact Section - Badge
  if (content.contact?.section?.badge?.text) {
    replacements.push({
      pattern: /SECTION_04 \/\/ ENCRYPTED_CHANNEL/g,
      replacement: content.contact.section.badge.text
    });
  }

  // Contact Section - Title
  if (content.contact?.section?.title?.text) {
    replacements.push({
      pattern: /Initiate Contact/g,
      replacement: content.contact.section.title.text
    });
  }

  // Contact Section - Description
  if (content.contact?.section?.description?.text) {
    replacements.push({
      pattern: /Secure transmission channel for consulting, collaboration, and complex problem solving\./g,
      replacement: content.contact.section.description.text
    });
  }

  // Footer - Copyright
  if (content.footer?.copyright?.text) {
    replacements.push({
      pattern: /©\s+2025\s+NODE MELLØ\.\s+ALL SYSTEMS RESERVED\./g,
      replacement: content.footer.copyright.text
    });
    replacements.push({
      pattern: /© 2025 NODE MELLØ\. ALL SYSTEMS RESERVED\./g,
      replacement: content.footer.copyright.text
    });
    // Padrão no formato minificado
    replacements.push({
      pattern: /2025," NODE MELLØ\. ALL SYSTEMS RESERVED\."/g,
      replacement: `2025," ${content.footer.copyright.text.replace('© ', '').replace('2025 ', '')}"`
    });
  }
  
  // Substituir "NODE MELLØ" em outros lugares (meta tags, etc)
  if (content.client?.name) {
    const clientName = content.client.name;
    replacements.push({
      pattern: /NODE MELLØ/g,
      replacement: clientName
    });
  }

  return replacements;
}

// Mapeamento de labels de navegação atuais
function getCurrentNavLabel(id) {
  const labels = {
    '01': 'COMMAND',
    '02': 'ARCHIVE',
    '03': 'INTEL',
    '04': 'CHANNEL'
  };
  return labels[id] || '';
}

// Gerar HTML da tabela Intel Section
function generateIntelTableHTML(content) {
  if (!content.intelSection?.tableRows || !content.intelSection?.tableHeader) {
    return null;
  }

  const rows = content.intelSection.tableRows.map(row => {
    return `                <tr class="border-b border-structure">
                  <td class="py-4 pr-8 font-serif text-sm text-ink/85">${row.left}</td>
                  <td class="py-4 pl-8 font-mono text-xs text-muted border-l border-structure">${row.right}</td>
                </tr>`;
  }).join('\n');

  return `            <div class="border border-structure bg-surface/60 p-8 md:p-12">
              <div class="mt-8">
                <div class="flex items-center gap-4 mb-6 pb-4 border-b border-structure">
                  <span class="font-mono text-xs uppercase tracking-[0.2em] text-signal">${content.intelSection.tableHeader.left}</span>
                  <span class="text-structure">·</span>
                  <span class="font-mono text-xs uppercase tracking-[0.2em] text-muted">${content.intelSection.tableHeader.right}</span>
                </div>
                <table class="w-full">
                  <tbody>
${rows}
                  </tbody>
                </table>
              </div>
            </div>`;
}

// Aplicar substituições em um arquivo
function applyToFile(filePath, replacements, content) {
  if (!fs.existsSync(filePath)) {
    console.log(`⚠️  Arquivo não encontrado: ${filePath}`);
    return false;
  }

  let htmlContent = fs.readFileSync(filePath, 'utf8');
  let changed = false;

  // Aplicar substituições simples
  replacements.forEach(({ pattern, replacement }) => {
    if (pattern.test(htmlContent)) {
      htmlContent = htmlContent.replace(pattern, replacement);
      changed = true;
    }
  });

  // Substituir seção INTEL completa se tiver tabela
  if (content.intelSection?.tableRows) {
    // Encontrar e substituir o conteúdo dos artigos pela tabela
    // Padrão: desde </div> (fechamento do header) até </section>
    // Mas mantendo o header (título e badge)
    const articlePattern = /(<\/div>\s*<\/div>\s*)(<article[\s\S]*?<\/article>\s*<div class="grid grid-cols-1 md:grid-cols-2 gap-6">[\s\S]*?<\/div>)/;
    
    if (articlePattern.test(htmlContent)) {
      const tableHTML = generateIntelTableHTML(content);
      if (tableHTML) {
        htmlContent = htmlContent.replace(articlePattern, `$1${tableHTML}`);
        changed = true;
      }
    }
    
    // Também remover o link "Access All Intel" se existir
    const linkPattern = /<a[\s\S]*?href="blog\.html"[\s\S]*?>Access All Intel →<\/a>/;
    if (linkPattern.test(htmlContent)) {
      htmlContent = htmlContent.replace(linkPattern, '');
      changed = true;
    }
  }

  if (changed) {
    fs.writeFileSync(filePath, htmlContent, 'utf8');
    return true;
  }

  return false;
}

// Main
const args = process.argv.slice(2);

if (args.length === 0) {
  console.log('Uso: node apply-content.js <arquivo-json>');
  console.log('Exemplo: node apply-content.js content/cliente.json');
  process.exit(1);
}

const jsonPath = args[0];

if (!fs.existsSync(jsonPath)) {
  console.error(`❌ Arquivo JSON não encontrado: ${jsonPath}`);
  process.exit(1);
}

try {
  const jsonContent = fs.readFileSync(jsonPath, 'utf8');
  const content = JSON.parse(jsonContent);

  console.log('🔄 Aplicando conteúdo aos arquivos HTML...\n');

  const replacements = buildReplacements(content);
  const htmlFiles = [
    'index.html',
    'projects.html',
    'blog.html'
  ];

  let filesChanged = 0;

  htmlFiles.forEach(file => {
    const filePath = path.join(__dirname, '..', file);
    if (applyToFile(filePath, replacements, content)) {
      console.log(`✅ ${file} - Atualizado`);
      filesChanged++;
    } else {
      console.log(`⏭️  ${file} - Nenhuma alteração necessária`);
    }
  });

  console.log(`\n✨ Concluído! ${filesChanged} arquivo(s) atualizado(s).`);

} catch (error) {
  if (error instanceof SyntaxError) {
    console.error('❌ Erro ao parsear JSON:', error.message);
  } else {
    console.error('❌ Erro:', error.message);
  }
  process.exit(1);
}


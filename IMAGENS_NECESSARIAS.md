# Imagens Necessárias - NEØ Protocol

Lista de imagens que precisam ser adicionadas ao projeto.

## Status Atual

✅ **Existe**: 
- `favicon.ico` (na raiz)
- `apple-touch-icon.png` (link para `images/ios/180.png`)
- `site.webmanifest` (criado)

✅ **Existe**: 
- `icon.svg` (1.1MB - na raiz)

⏳ **Providenciando**: 
- `og-image.png` (será adicionado na raiz)

✅ **Disponíveis em `images/`**:
- `images/ios/180.png` - Apple Touch Icon (180x180)
- `images/android/android-launchericon-192-192.png` - PWA Icon 192x192
- `images/android/android-launchericon-512-512.png` - PWA Icon 512x512

---

## Arquivos Necessários

### 1. `icon.svg` ✅ **EXISTE**

**Uso**: Ícone SVG moderno do site  
**Referenciado em**: Todos os arquivos HTML no `<head>`  
**Localização**: Raiz do projeto (`/icon.svg`)  
**Exemplo de referência**:
```html
<link rel="icon" href="https://neoprotocol.space/icon.svg" type="image/svg+xml" />
```

**Status**: 
- ✅ Arquivo existe na raiz (1.1MB)
- ✅ Formatado como SVG

---

### 2. `apple-touch-icon.png` ✅ **CONFIGURADO**

**Uso**: Ícone para dispositivos iOS/Apple  
**Referenciado em**: Todos os arquivos HTML no `<head>`  
**Localização**: Raiz do projeto (`/apple-touch-icon.png`) - Link simbólico para `images/ios/180.png`  
**Exemplo de referência**:
```html
<link rel="apple-touch-icon" href="https://neoprotocol.space/apple-touch-icon.png" />
```

**Status**: 
- ✅ Link simbólico criado: `apple-touch-icon.png` → `images/ios/180.png`
- ✅ Arquivo fonte existe: `images/ios/180.png` (180x180px PNG)

---

### 3. `og-image.png` ⚠️ **FALTANDO**

**Uso**: Imagem para Open Graph (compartilhamento em redes sociais)  
**Referenciado em**: Meta tags Open Graph e Twitter Cards  
**Localização**: Raiz do projeto (`/og-image.png`)  
**Exemplo de referência**:
```html
<meta property="og:image" content="https://neoprotocol.space/og-image.png" />
<meta property="og:image:width" content="1200" />
<meta property="og:image:height" content="630" />
<meta name="twitter:image" content="https://neoprotocol.space/og-image.png" />
```

**Especificações Recomendadas**:
- Formato: PNG ou JPG
- Dimensões: **1200x630px** (proporção 1.91:1)
- Peso: < 300KB (recomendado para SEO)
- Deve representar bem o site/protocolo NEØ
- Texto legível (caso tenha texto)
- Seguir as especificações do [Open Graph](https://ogp.me/)

---

### 4. `site.webmanifest` ✅ **CRIADO**

**Uso**: Manifest para Progressive Web App (PWA)  
**Referenciado em**: Todos os arquivos HTML no `<head>`  
**Localização**: Raiz do projeto (`/site.webmanifest`)  
**Exemplo de referência**:
```html
<link rel="manifest" href="https://neoprotocol.space/site.webmanifest" />
```

**Status**: 
- ✅ Arquivo criado na raiz
- ✅ Aponta para ícones em `images/android/`:
  - `images/android/android-launchericon-192-192.png` (192x192)
  - `images/android/android-launchericon-512-512.png` (512x512)
- ✅ Configurado com tema escuro (#050505)
- ✅ Modo standalone para PWA

---

## Checklist de Entrega

Para completar todos os assets visuais, você precisa fornecer:

- [x] ✅ `favicon.ico` (já existe)
- [ ] ⏳ `icon.svg` - Ícone SVG moderno (providenciando)
- [x] ✅ `apple-touch-icon.png` - Ícone iOS (link criado para `images/ios/180.png`)
- [ ] ⏳ `og-image.png` - Imagem Open Graph 1200x630px (providenciando)
- [x] ✅ `site.webmanifest` - Manifest PWA (criado)

### ✅ PWA Icons (já existem):

- [x] ✅ `images/android/android-launchericon-192-192.png` - Ícone PWA 192x192px
- [x] ✅ `images/android/android-launchericon-512-512.png` - Ícone PWA 512x512px

---

## Onde Colocar os Arquivos

Todos os arquivos devem ser colocados na **raiz do projeto** (mesmo nível do `index.html`):

```
neeo-dev/
├── favicon.ico          ✅ (existe)
├── icon.svg             ⏳ (providenciando)
├── apple-touch-icon.png ✅ (link para images/ios/180.png)
├── og-image.png         ⏳ (providenciando)
├── site.webmanifest     ✅ (criado)
├── images/
│   ├── ios/
│   │   └── 180.png      ✅ (usado via link)
│   └── android/
│       ├── android-launchericon-192-192.png  ✅ (usado no manifest)
│       └── android-launchericon-512-512.png  ✅ (usado no manifest)
├── index.html
├── blog.html
└── ...
```

---

## Ferramentas Úteis

### Para criar/gerar ícones:

1. **Favicon Generator**: https://realfavicongenerator.net/
2. **Open Graph Image Generator**: https://www.opengraph.xyz/
3. **SVG Optimizer**: https://jakearchibald.github.io/svgomg/
4. **PWA Manifest Generator**: https://www.pwabuilder.com/imageGenerator

### Para validar:

- **Open Graph Debugger**: https://www.opengraph.xyz/debugger
- **Twitter Card Validator**: https://cards-dev.twitter.com/validator
- **Manifest Validator**: Verifica o JSON do webmanifest

---

## Prioridade

**Alta Prioridade** (afeta SEO e compartilhamento):
1. `og-image.png` - Essencial para compartilhamento social
2. `icon.svg` - Melhora experiência visual

**Média Prioridade**:
3. `apple-touch-icon.png` - Melhora experiência em iOS
4. `site.webmanifest` - PWA (opcional, mas recomendado)

---

**Mantido por**: MELLØ  
**Protocol**: NEØ  
**Domain**: neoprotocol.space


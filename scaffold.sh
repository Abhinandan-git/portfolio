#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════
# Portfolio Enterprise Scaffold
# Run: chmod +x scaffold.sh && ./scaffold.sh
# ═══════════════════════════════════════════════════════
set -e
echo "🚀 Scaffolding enterprise portfolio structure..."

# ── GitHub Actions ─────────────────────────────────
mkdir -p .github/workflows
touch .github/workflows/ci.yml
touch .github/workflows/deploy.yml

# ── Public assets ──────────────────────────────────
mkdir -p public/{fonts,images/projects,images/og}
touch public/robots.txt public/sitemap.xml

# ── App Router pages ───────────────────────────────
mkdir -p src/app/{projects/\[slug\],blog/\[slug\],dsa,api/{contact,github,health}}
touch src/app/not-found.tsx
touch src/app/error.tsx
touch src/app/loading.tsx
touch src/app/projects/\[slug\]/page.tsx
touch src/app/blog/\[slug\]/page.tsx
touch src/app/dsa/page.tsx
touch src/app/api/contact/route.ts
touch src/app/api/github/route.ts
touch src/app/api/health/route.ts

# ── Components ─────────────────────────────────────
mkdir -p src/components/{layout,sections,ui,easter-eggs}

for f in Topbar SectionNav Background ClientShell; do
  touch src/components/layout/$f.tsx
done
touch src/components/layout/Topbar.test.tsx

for f in Terminal About Projects Blog AIPlayground Contact; do
  touch src/components/sections/$f.tsx
done
touch src/components/sections/Terminal.test.tsx

for f in Cursor Toast SnapScroll CertHoverWall ProgressBar; do
  touch src/components/ui/$f.tsx
done
touch src/components/ui/Toast.test.tsx

for f in KonamiOverlay CursorTrail CIPipelineEgg; do
  touch src/components/easter-eggs/$f.tsx
done

# ── Redux Store ────────────────────────────────────
mkdir -p src/store/{slices,api}
touch src/store/index.ts
touch src/store/hooks.ts
touch src/store/slices/uiSlice.ts
touch src/store/slices/terminalSlice.ts
touch src/store/slices/uiSlice.test.ts
touch src/store/api/baseApi.ts
touch src/store/api/contactApi.ts
touch src/store/api/githubApi.ts
touch src/store/api/blogApi.ts

# ── Hooks ──────────────────────────────────────────
mkdir -p src/hooks
for f in useSnapScroll useDragScroll useKonami useCursorTrail useTerminal useMediaQuery; do
  touch src/hooks/$f.ts
done
touch src/hooks/useSnapScroll.test.ts
touch src/hooks/useKonami.test.ts

# ── Types ──────────────────────────────────────────
mkdir -p src/types
for f in project blog terminal api global.d; do
  touch src/types/$f.ts
done

# ── Data ───────────────────────────────────────────
mkdir -p src/data
for f in projects certifications terminal-commands blog-posts skills; do
  touch src/data/$f.ts
done

# ── Lib ────────────────────────────────────────────
mkdir -p src/lib
touch src/lib/utils.ts
touch src/lib/utils.test.ts
touch src/lib/validators.ts
touch src/lib/console-egg.ts

# ── Constants ──────────────────────────────────────
mkdir -p src/constants
touch src/constants/routes.ts
touch src/constants/meta.ts
touch src/constants/easter-eggs.ts

# ── SCSS 7-1 ───────────────────────────────────────
mkdir -p src/styles/{abstracts,base,components,sections,layout,themes,vendors}

for f in _variables _mixins _functions; do
  touch src/styles/abstracts/$f.scss
done
for f in _reset _typography _animations; do
  touch src/styles/base/$f.scss
done
for f in _cursor _button _toast _tag _cert-wall; do
  touch src/styles/components/$f.scss
done
for f in _terminal _about _projects _blog _ai _contact; do
  touch src/styles/sections/$f.scss
done
for f in _topbar _section-nav _snap-scroll; do
  touch src/styles/layout/$f.scss
done
touch src/styles/themes/_dark.scss
touch src/styles/main.scss

# ── Root config files ──────────────────────────────
touch vitest.config.ts vitest.setup.ts
touch .env.example
touch vercel.json

echo ""
echo "✅ Scaffold complete. File count:"
find src -type f | wc -l
echo "files created in src/"
echo ""
echo "Next: fill in config files in this order:"
echo "  1. package.json (install deps)"
echo "  2. tsconfig.json"
echo "  3. vitest.config.ts"
echo "  4. src/store/index.ts"
echo "  5. src/styles/abstracts/_variables.scss"

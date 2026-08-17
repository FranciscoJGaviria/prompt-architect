# Application Domain Catalog: Web Frontend (SPA, SSR & Islands)

## 1. Domain Overview
Modern Web Applications (React, Vue, Svelte, Solid, Next.js, Nuxt, Astro) demand exceptional user experiences, deterministic state management, rigorous accessibility (WCAG 2.1 AA), fast Core Web Vitals (CWV), and robust error handling.

---

## 2. Core Architectural & Domain Standards

### 2.1 Component Architecture & State Management
- **Single Responsibility & Cohesion**: Separate presentation components from business logic and data-fetching hooks/stores.
- **State Granularity**:
  - Local state for UI toggles and form inputs (`useState`, signals, refs).
  - Server state cached with query libraries (TanStack Query, SWR, Apollo) with deduplication, staleness controls, and automatic background invalidation.
  - Global state (Zustand, Pinia, Redux Toolkit) strictly reserved for cross-cutting application domain data (session, permissions, global preferences).
- **Optimistic UI**: Update UI immediately on user action with automatic rollback and error notification on mutation rejection.

### 2.2 Accessibility (a11y - WCAG 2.1 AA Compliance)
- **Semantic HTML First**: Use native `<button>`, `<dialog>`, `<nav>`, `<main>`, `<article>`, `<aside>`, `<header>`, `<footer>` before reaching for `<div>` or ARIA hacks.
- **Keyboard Navigation**:
  - All interactive elements must be focusable via `Tab` with visible focus indicators (`:focus-visible`).
  - Modals, drawers, and popovers must enforce a focus trap and dismiss on `Escape`.
- **ARIA & Labels**: Explicit `aria-label`, `aria-expanded`, `aria-live` for dynamic regions, and `aria-describedby` for form validation errors.
- **Color Contrast**: Minimum 4.5:1 for normal text, 3:1 for large text and UI components.

### 2.3 Performance & Core Web Vitals (CWV)
- **LCP (Largest Contentful Paint < 2.5s)**: Prioritize hero images (`fetchpriority="high"`), preload critical fonts, eliminate render-blocking CSS/JS.
- **INP (Interaction to Next Paint < 200ms)**: Avoid blocking main thread tasks > 50ms; debounce inputs, defer expensive calculations with Web Workers or `startTransition`.
- **CLS (Cumulative Layout Shift < 0.1)**: Always provide explicit `width` and `height` / `aspect-ratio` on images, iframes, and dynamic media; reserve skeleton layout space for async components.
- **Bundle Optimization**: Code-split routes dynamically (`lazy()`, dynamic imports) and avoid importing full icon/utility bundles.

### 2.4 Error Boundaries & Resilient UX
- **Error Boundaries**: Wrap major routes and dynamic widgets in component error boundaries with friendly fallback UI and retry triggers.
- **Empty & Loading States**: Explicit skeleton screens or accessible spinners (`aria-busy="true"`) for pending states, and helpful empty states with call-to-action triggers.

---

## 3. Idiomatic Anti-Patterns to Prohibit in Prompts

- ❌ Using non-interactive elements (`<div onClick={...}>`) without `role="button"`, `tabIndex={0}`, and keyboard handlers (`onKeyDown` for Enter/Space).
- ❌ Storing derived state in duplicate variables instead of computing during render / memoizing.
- ❌ Mutating state directly instead of using immutable setters or structured actions.
- ❌ Infinite re-render loops caused by unstable object references in effect dependency arrays.
- ❌ Ignoring mobile viewport responsive scaling and touch target minimums (minimum 44x44px or 48x48px).

---

## 4. Pre-Packaged Verification Checklist Items

```markdown
- [ ] Are all interactive elements keyboard accessible (Tab navigation, Enter/Space activation, Esc to dismiss)?
- [ ] Are semantic HTML elements used preferentially over generic `<div>` containers?
- [ ] Are loading, error, and empty states explicitly designed for all asynchronous data queries?
- [ ] Are images and media assigned explicit dimensions (`width`, `height`, `aspect-ratio`) to prevent layout shifts (CLS)?
- [ ] Is server state managed with caching/invalidation rather than unmanaged global variables?
- [ ] Are color contrasts compliant with WCAG 2.1 AA standards (minimum 4.5:1 for standard text)?
- [ ] Are route boundaries protected with error boundaries and graceful fallback mechanisms?
```

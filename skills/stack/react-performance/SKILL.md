---
name: react-performance
description: Practical React and Next.js performance rules for writing, reviewing or refactoring components - server-first rendering, no memoization by default, no state mirrored from props, data-fetching waterfalls, Suspense boundaries, bundle size, images, lists. Use when writing or reviewing React/Next.js code, when something "feels slow", or when someone asks about useMemo, useCallback, re-renders or Core Web Vitals.
---

# React performance

Most React performance problems are not solved by `useMemo`. They're solved by not doing the slow thing in the first place. Rules in rough order of impact.

> Inspired by Vercel's React best-practices skill. Rewritten, opinionated, shorter.

## 1. Kill waterfalls first

- Fetch in parallel: start independent requests together (`Promise.all`), don't `await` them one by one.
- Fetch on the server when you can (Server Components, loaders). The client shouldn't discover it needs data after rendering.
- Don't fetch in a child what the parent already knows. Pass it down or lift the fetch.
- Stream: put slow parts behind `<Suspense>` so the fast parts show first.

## 2. Ship less JavaScript

- Server Components by default. `'use client'` only where interaction actually happens, as low in the tree as possible.
- Lazy-load heavy, below-the-fold or rarely used parts (`dynamic()` / `lazy()`): editors, charts, PDF viewers, modals.
- Import what you use: `lodash/get`, not `lodash`. Check what a new dependency weighs before adding it.
- No barrel files re-exporting a whole library into a client bundle.

## 3. Don't create state you don't need

- **No state mirrored from props or derived data.** Compute it during render. `useState` + `useEffect(() => setX(f(props)))` is a bug factory and a double render.
- **Refs for values read in handlers but never rendered** (request IDs, abort controllers, timers).
- **Keep state local.** State high in the tree re-renders everything under it. Move it down to the component that uses it.
- **Split contexts** that change at different rates, or a frequently changing value re-renders every consumer.

## 4. Memoize on purpose, not by reflex

- No `useMemo` / `useCallback` by default. Plain values and functions first.
- Memoize when the identity is actually consumed: a `useEffect` dependency, a prop of a `memo()` component, a third-party prop that compares references, or a computation you measured as expensive.
- Before memoizing a callback for a dependency array, ask whether it belongs there at all: setters and refs are stable.
- If the React Compiler is enabled in the project, let it do this job and remove manual memoization.

## 5. Suspense boundaries that don't jump

- One boundary per independently loading region, with a fallback the same size as the content (skeleton), so the layout doesn't shift.
- `loading.tsx` / `error.tsx` per route segment in the App Router.
- Errors caught at the right level: a broken widget shouldn't blank the page.

## 6. Lists, images, fonts

- Stable `key`s from data, never the array index for lists that reorder.
- Virtualize long lists (hundreds of rows and more).
- `next/image` (or equivalent) with width/height or `fill` + sized parent: no layout shift, right format, lazy by default. `priority` only for the LCP image.
- Fonts through the framework's font loader, with `display: swap` and subsetting.

## 7. Measure before and after

- Core Web Vitals (LCP, INP, CLS) from real users beat a local Lighthouse run.
- React DevTools Profiler to find the component that actually re-renders too much.
- A perf change without a measurement is a guess. Say which one it is.

## When reviewing

Flag in this order: waterfalls, oversized client bundles, mirrored state, unnecessary client components, then memoization (missing *or* useless). Don't flag micro-optimizations nobody will notice.

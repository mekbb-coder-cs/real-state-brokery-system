# Phase 6: Project Setup & CI/CD

**Project:** Addis Marketplace & Delivery Platform _(working title)_  
**Phase:** Phase 6 — Project Setup & CI/CD  
**Date:** 2026-12-22

---

## 1. Monorepo Structure

- `apps/api`: Modular Monolith backend (`@addis/api`), TypeScript strict mode, `/healthz` & `/readyz` endpoints.
- `apps/web`: Mobile-first PWA frontend (`@addis/web`), TypeScript strict mode.
- `packages/shared`: Shared domain types and integer-santim money utilities (`@addis/shared`).
- `db/`: PostgreSQL migrations, seeds, and automated migration/rollback verifier.
- `prototype/`: Lightweight mobile-first clickable prototype.

## 2. One-Command Local Development

A new developer can start the full stack (PostgreSQL + auto-loaded schema/seed + Redis + API) with a single command:

```bash
docker compose up --build
```

Or using the npm wrapper:

```bash
npm run dev
```

To run quality checks locally without Docker:

```bash
npm install
npm run build && npm run typecheck && npm run lint && npm run format:check && npm test && npm run db:verify
```

## 3. Pre-Commit Secret Scanning

Activate the repository's pre-commit hook once after cloning:

```bash
npm run hooks:install
```

The hook ([.githooks/pre-commit](file:///f:/addis%20real%20state/.githooks/pre-commit)) blocks commits containing `.env`/`.pem`/`.key` files or common secret patterns (AWS keys, private keys, tokens, hardcoded passwords).

## 4. Git Branch Protection & Code Review Rules

Apply the following settings on the `main` branch in your Git host (GitHub/GitLab):

1. **Require a pull request before merging** (no direct pushes to `main`).
2. **Require approvals:** Minimum **1** approval, plus **Require review from Code Owners** ([.github/CODEOWNERS](file:///f:/addis%20real%20state/.github/CODEOWNERS)).
3. **Require status checks to pass before merging:**
   - `Lint, Typecheck, Build & Test`
   - `Build & Scan Docker Image`
4. **Dismiss stale pull request approvals when new commits are pushed.**
5. **Restrict force pushes and branch deletions.**

## 5. CI Pipeline

Defined in [.github/workflows/ci.yml](file:///f:/addis%20real%20state/.github/workflows/ci.yml), running on every push and pull request:

- **Lint & Format:** `npm run lint` (ESLint strict TypeScript) and `npm run format:check` (Prettier)
- **Typecheck & Build:** `npm run build && npm run typecheck` (`strict: true`)
- **Tests:** `npm test` (unit & HTTP health tests) + `npm run db:verify` (schema + seed + rollback)
- **Dependency Audit:** `npm audit --audit-level=high`
- **Container Image Scan:** Builds `Dockerfile` and scans with **Trivy** (`CRITICAL,HIGH`)

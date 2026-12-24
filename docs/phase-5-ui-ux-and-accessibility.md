# Phase 5: UI/UX and Accessibility

**Project:** Addis Marketplace & Delivery Platform _(working title)_  
**Phase:** Phase 5 — UI/UX & Accessibility  
**Status:** Clickable Prototype Ready — Pending 5-User Usability Test  
**Date:** 2026-12-22

---

## 1. Mobile-First & 3G-Light Principles

- **Tap Targets:** Every interactive control (buttons, nav tabs, category chips, language switcher, address selectors) has a minimum hit area of **48 × 48 px** with at least **8 px** gap between adjacent targets.
- **Light Pages:** Semantic HTML + vanilla CSS/JS with zero heavy runtime bundles, targeting **≤ 150 KB** initial payload and **≤ 2.5s FCP** on throttled 3G.
- **Thumb-Zone Navigation:** Primary navigation is anchored at the bottom on mobile (`min-width: 768px` adapts cleanly to top/side layout).

---

## 2. Multilingual & Ge'ez Script Support (`am`, `en`, `om`, `ti`)

| Language             | Code | Script        | Key UI Considerations                                                                               |
| -------------------- | ---- | ------------- | --------------------------------------------------------------------------------------------------- |
| **Amharic** (`አማርኛ`) | `am` | Ge'ez (Fidel) | Line height `1.7`, `Noto Sans Ethiopic` / `Abyssinica SIL` fallback, `lang="am"` on `<html>`        |
| **English**          | `en` | Latin         | Baseline concise copy, `lang="en"`                                                                  |
| **Afaan Oromo**      | `om` | Qubee (Latin) | 20–40% longer words/phrases (`Qubee` digraphs); flexible button wrapping, no fixed-width truncation |
| **Tigrinya**         | `ti` | Ge'ez (Fidel) | Line height `1.7`, Ge'ez font stack, `lang="ti"`                                                    |

- **Locale-Aware Sorting:** All category and listing name sorting uses `new Intl.Collator(locale, { sensitivity: 'base' })` so Ge'ez and Latin/Qubee strings sort consistently for the active language.
- **Dynamic `<html lang>`:** Switching language updates `document.documentElement.lang` immediately so screen readers switch pronunciation rules.

---

## 3. Ethiopian Address Entry Pattern

Street numbers alone are unreliable across Addis Ababa. The address form is structured around:

1. **Sub-city** (dropdown of Addis Ababa sub-cities, e.g., Bole, Yeka, Kirkos, Arada, Lideta, Nifas Silk-Lafto, Kolfe Keranio, Akaky Kaliti, Gullele, Addis Ketema, Lemi Kura)
2. **Woreda** (numeric/short text input)
3. **Landmark Note** _(required)_ — e.g., _"Near Edna Mall, blue gate, 2nd floor"_
4. **Optional Map Pin** — lightweight, self-contained interactive pin pad (captures relative coordinates without sending user addresses to foreign map APIs in MVP)

---

## 4. WCAG 2.1 AA Accessibility Standards

- **Contrast:** Primary text `#111827` on `#FFFFFF` (17.4:1), muted text `#4B5563` on `#FFFFFF` (7.5:1), primary action `#0F5132` (deep Ethiopian green) with `#FFFFFF` text (9.4:1) — all well above 4.5:1.
- **Keyboard Navigation:** Skip-to-main-content link, logical `Tab` order, `:focus-visible` 3 px high-contrast focus rings, `Enter`/`Space` activation, and `Escape` to close modals/drawers.
- **Screen Reader Support:** Proper landmarks (`<header>`, `<nav>`, `<main>`), explicit `<label for>`, `aria-live="polite"` announcements for language switches, search result counts, and order/cart updates, plus `aria-current="page"` on active navigation.

---

## 5. Clickable Prototype & 5-User Test Plan

- **Clickable Prototype:** [prototype/index.html](file:///f:/addis%20real%20state/prototype/index.html) (and [prototype/app.js](file:///f:/addis%20real%20state/prototype/app.js), [prototype/styles.css](file:///f:/addis%20real%20state/prototype/styles.css))

### 5-User Usability Test Protocol (Done Criteria)

Recruit **at least 5 real users** representing target buyers, sellers, and delivery agents (testing on mobile devices with throttled 3G or low-bandwidth simulation):

| Task                                  | What We Observe                                                        | Pass Threshold                                 |
| ------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------- |
| **1. Switch Language**                | Switch to Amharic / Afaan Oromo / Tigrinya / English                   | 5/5 users locate and switch language in < 10s  |
| **2. Search & Filter**                | Find a listing by keyword, category, and sort order                    | ≥ 4/5 users complete unassisted                |
| **3. Address Entry**                  | Enter Sub-city, Woreda, Landmark, and drop a Map Pin                   | 5/5 users complete without asking what to type |
| **4. Place Order & Track**            | Submit order (COD or Mobile Money) and read delivery milestones        | ≥ 4/5 users understand order status            |
| **5. Keyboard / Screen Reader Check** | Navigate main flow via keyboard (`Tab`/`Enter`) + screen reader labels | 0 critical WCAG blockers                       |

**Sign-Off Log (Complete After Testing):**

| Tester # | Role / Language | Device | Tasks Passed | Key Feedback |
| -------- | --------------- | ------ | ------------ | ------------ |
| 1        | _Pending_       |        |              |              |
| 2        | _Pending_       |        |              |              |
| 3        | _Pending_       |        |              |              |
| 4        | _Pending_       |        |              |              |
| 5        | _Pending_       |        |              |              |

---
name: sdlc-reverse-fsd
description: Use when you have HTML UI/UX files but no FSD definition. Reverse engineers FSD structure (entities, features, widgets) from HTML DOM analysis. Outputs fsd.md with assumptions that need PM confirmation.
---

# Reverse Engineer FSD (Track C)

When you have HTML UI/UX but no FSD, this skill analyzes HTML structure
to generate `fsd.md` (entities, features, widgets) as input for Track A.

## When to Use

- Receiving HTML export from Figma to HTML, Webflow, or designer sends static mockup
- HTML only has structure and style, no business logic yet
- Need to create FSD to run `/sdlc-ingest` (Track A)

## Input

```
docs/sdlc/modules/<module>/_inputs/design/
  *.html    # static HTML files
```

## Output

```
docs/sdlc/modules/<module>/_inputs/
  fsd.md    # reverse engineered FSD
            # has [ASSUMPTIONS] section needing PM confirmation
```

## Analysis Steps

### 1. Detect Components (from HTML structure)

Scan DOM tree, group repeated patterns:

- **Repeated elements** → Features
  - Example: 4 identical cards → feature `stat-card`
  - Example: Multiple badges with class `status-*` → feature `status-badge`

- **Independent sections** → Widgets
  - Header/Footer → `AppHeader`, `AppFooter`
  - Sidebar → `NavigationSidebar`
  - Main content area → `<Module>Overview`

- **Forms and inputs** → Features or Widgets depending on complexity
  - Simple form (1-3 fields) → feature `<entity>-form`
  - Complex form (wizard, multi-step) → widget `<Entity>Form`

### 2. Infer Entities (from data placeholders)

Read text content, `data-*` attributes, class names:

```html
<div class="order-card">
  <span class="order-id">ORD-001</span>
  <span class="customer-name">Nguyen A</span>
  <span class="order-total">$150</span>
  <span class="order-status">pending</span>
</div>
```

→ Entity `Order: { id, customer, total, status }`

Rules:
- Field name from class or data attribute
- Type inferred from format (currency → number, date string → Date, enum → string literal union)
- Nullable when not every instance has that field

### 3. Detect Interactions (from buttons, links, event hints)

```html
<button id="refresh-stats">Refresh</button>
<a href="#" class="download-pdf">Download Statement</a>
<input type="text" placeholder="Search orders..." />
```

→ Assumptions:
- `refresh-stats` → "Stats have separate refresh, don't wait for screen re-entry"
- `download-pdf` → "PDF download feature, need to define API endpoint"
- Search input → "Client-side or server-side filtering?"

### 4. Detect Charts/Tables (from external libraries)

```html
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<canvas id="revenue-chart"></canvas>
```

→ Assumption: "Chart uses Chart.js, can switch to Recharts if stack uses React"

```html
<table class="data-table">
  <thead>...</thead>
  <tbody>
    <tr>...</tr> <!-- 10 rows -->
  </tbody>
</table>
<div class="pagination">1 2 3</div>
```

→ Assumptions:
- "Table has 10 dummy rows, static pagination"
- "Need spec to define: server-side or client-side pagination"

### 5. Detect States (from CSS classes or HTML variants)

```html
<!-- State: loading -->
<div class="skeleton"></div>

<!-- State: empty -->
<div class="empty-state">No data available</div>

<!-- State: error -->
<div class="error-message">Failed to load</div>

<!-- State: with-data -->
<div class="content">...</div>
```

→ Record states in FSD: `loading, empty, error, with-data`

## fsd.md Output Template

```markdown
# FSD: <Module> Module
**Source:** Reverse engineered from HTML files
**Generated:** <date>

## Entities

### <EntityName>
Fields inferred from HTML:
- field1: type (from `.class-name` or `data-attr`)
- field2: type | null (not every instance has it)

## Features

### <feature-name>
Component: <ComponentName>
Props inferred: { prop1, prop2 }
Instances found: <number of appearances in HTML>

## Widgets

### <WidgetName>
Sections: <description of sub-parts>
Contains features: <list of features used inside>

## States
- loading: <description when skeleton/spinner detected>
- empty: <description when empty state detected>
- error: <description when error message detected>
- with-data: <description of main state>

## [ASSUMPTIONS — NEEDS PM CONFIRMATION]

### A-001: <Assumption title>
**Context:** <what was found in HTML>
**Assumption:** <what is being assumed>
**Options:**
- [ ] Option 1
- [ ] Option 2
**Decision:** _Pending PM_

### A-002: ...
```

## Rules for Generating Assumptions

Everything **not clear from static HTML** is an assumption:

| Not Clear in HTML | Assumption to Record |
|-------------------|---------------------|
| Button without handler | "What does clicking button X do? (Call API / Navigate / Toggle state)" |
| Static pagination | "Pagination: server-side or client-side?" |
| Chart without data | "Chart data format? API endpoint?" |
| Form without validation | "Validation rules? Where do error messages come from?" |
| Hard-coded dropdown options | "Options static or load from API?" |
| Real-time indicators (badge with count) | "Data updates real-time or only on screen entry?" |
| External library (Chart.js, DataTables) | "Keep as-is or switch to library matching stack?" |

## After Generating fsd.md

1. State clearly: **"[G0-mini] PM review fsd.md and resolve assumptions"**
2. Do not run `/sdlc-ingest` immediately, must wait for PM confirmation
3. PM can:
   - Run `/sdlc-clarify <module>` to address each assumption
   - Or edit fsd.md directly then call `/sdlc-ingest`

## Example Output

```markdown
# FSD: Dashboard Module
**Source:** Reverse engineered from design/DSH-01-overview.html
**Generated:** 2026-11-04

## Entities

### DashboardStats
- totalOrders: number (from `.stat-card[data-metric="orders"] .value`)
- revenue: number (from `.stat-card[data-metric="revenue"] .value`)
- users: number
- avgOrderValue: number

### RecentOrder
- id: string (from `.order-row .order-id`)
- customer: string (from `.order-row .customer-name`)
- amount: number (from `.order-row .amount`)
- status: 'pending' | 'completed' | 'failed' (from `.badge.status-*`)
- date: Date (from `.order-row .date`)

## Features

### stat-card
Component: StatCard
Props: { label: string, value: number, trend?: number, icon: string }
Instances: 4 (Total Orders, Revenue, Users, Avg Order Value)

### status-badge
Component: StatusBadge
Props: { status: 'pending' | 'completed' | 'failed' }
Styles: pending=yellow, completed=green, failed=red

### revenue-chart
Component: RevenueChart
Chart type: column chart (detected `<canvas id="revenue-chart">`)
Library: Chart.js (detected script tag)

## Widgets

### DashboardHeader
Sections: Logo, Navigation, User profile dropdown
Interactions: dropdown click (dummy handler)

### DashboardSidebar
Sections: 5 menu items (Dashboard, Orders, Customers, Reports, Settings)
Active state: `.menu-item.active` on "Dashboard"

### DashboardOverview
Layout: 4 stat cards (2x2 grid) + revenue chart + recent orders table
Contains features: stat-card (4x), revenue-chart (1x), status-badge (5x in table)

### RecentOrdersTable
Columns: 5 (ID, Customer, Amount, Status, Date)
Rows: 5 (dummy data)
Pagination: static `<div class="pagination">1 2 3</div>`

## States
- loading: Detected `.skeleton` placeholders for stats and table
- error: Detected `.error-banner` (hidden by CSS)
- with-data: Main state in HTML

## [ASSUMPTIONS — NEEDS PM CONFIRMATION]

### A-001: Chart library choice
**Context:** HTML uses Chart.js via CDN script
**Assumption:** Can keep Chart.js or switch to Recharts (fits React/Next.js stack better)
**Options:**
- [ ] Keep Chart.js
- [ ] Switch to Recharts
- [ ] Switch to other library: _______
**Decision:** _Pending PM_

### A-002: Stats refresh behavior
**Context:** HTML has button `<button id="refresh-stats">Refresh</button>` but no handler
**Assumption:** Stats can refresh separately, no need to reload screen
**Options:**
- [ ] Have separate refresh button, call API on click
- [ ] No refresh, only load on screen entry
- [ ] Auto-refresh every X seconds
**Decision:** _Pending PM_

### A-003: Chart data timeframe
**Context:** Chart has 12 dummy labels (Jan, Feb, ..., Dec)
**Assumption:** Chart displays revenue by month
**Options:**
- [ ] Last 12 months
- [ ] Last 6 months
- [ ] Last 3 months
- [ ] User selects range
**Decision:** _Pending PM_

### A-004: Pagination type
**Context:** HTML has static pagination `1 2 3`
**Assumption:** Recent orders table needs pagination
**Options:**
- [ ] Server-side: API returns { data[], page, totalPages }
- [ ] Client-side: Load all, paginate in browser
- [ ] Infinite scroll instead of pagination
**Decision:** _Pending PM_

### A-005: Recent orders count
**Context:** HTML displays 5 dummy rows
**Assumption:** "Recent orders" is top N most recent orders
**Options:**
- [ ] Top 5
- [ ] Top 10
- [ ] User selects limit (5/10/20)
**Decision:** _Pending PM_
```

## After PM Resolves Assumptions

```
PM edits fsd.md:
- A-001: Switch to Recharts
- A-002: Have separate refresh button
- A-003: Last 6 months
- A-004: Server-side pagination
- A-005: Top 5

Delete [ASSUMPTIONS] section, record decision in corresponding parts.

→ Run /sdlc-ingest <module> to connect to Track A
```

## Notes

- Reverse engineered FSD is **not 100% accurate**, just a starting point
- Discrepancies from `/sdlc-ingest` will catch remaining errors
- If HTML is too simple (only 1-2 screens, no repeated patterns), can skip this skill
  and write fsd.md manually

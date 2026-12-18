# Demo Project: Orders Management Module

Sample project demonstrating complete SDLC workflow for an orders management module.

## Structure

```
demo-orders/
├── README.md                    # this file
├── track-a-example/             # Track A example (has FSD + Design)
├── track-b-example/             # Track B example (only requirements)
├── track-c-example/             # Track C example (only HTML)
└── output/                      # output after running skills
```

## Track A Example: Has FSD + Design Ready

### Input

```
track-a-example/
├── _inputs/
│   ├── fsd.md                   # defines entities, features, widgets
│   └── design/
│       ├── ORD-01-listing.html  # order list screen
│       └── ORD-02-detail.html   # order detail screen
└── README.md
```

### Workflow

```bash
# 1. Install AI-SDLC kit to project
cd /path/to/demo-orders/track-a-example
/path/to/AI-SDLC-v/kit/install.sh .

# 2. Open Claude Code
claude

# 3. Run workflow
/sdlc-page-spec ORD-01
# → output: docs/specs/ORD/SPEC-ORD-01-order-listing.md

/sdlc-break-tasks ORD-01
# → output: task list in spec or separate file

/sdlc-implement ORD-01
# → output: code in src/

/sdlc-verify ORD-01
# → output: verify report

/sdlc-ship ORD-01
# → output: ship checklist, rollout plan
```

### Sample Output

See `output/track-a/` directory for:
- `SPEC-ORD-01-order-listing.md` — complete spec with 11 sections
- `tasks.md` — 6 tasks split by layer (Shared, BE, FE, Mobile)
- `src/widgets/OrderTable.tsx` — widget code
- `verify.md` — 5-layer verification report

---

## Track B Example: Only Business Requirements

### Input

```
track-b-example/
└── requirement.txt              # business requirements
```

**requirement.txt content:**
```
Payment module for fintech app.
Users view transaction history, filter by type (deposit/withdraw/transfer), 
view individual transaction details, and download statement PDF.
```

### Workflow

```bash
cd /path/to/demo-orders/track-b-example
claude

# 1. Design draft
/sdlc-design-draft payments "$(cat requirement.txt)"
# → output: brief.md with [NEEDS CLARIFICATION]

# 2. Answer clarifications (in chat)
# Claude asks: Whose transactions? Real-time? PDF format?
# You answer each question

# 3. Generate prototype
/sdlc-design-draft payments --prototype
# → output: _inputs/design/*.html + _inputs/fsd.md

# 4. Connect to Track A
/sdlc-page-spec PAY-01
# (continue as Track A)
```

### Sample Output

See `output/track-b/`:
- `brief.md` — initial brief with clarifications
- `_inputs/design/PAY-01-list.html` — HTML prototype
- `_inputs/fsd.md` — FSD generated from brief
- `SPEC-PAY-01.md` — spec after clarifications resolved

---

## Track C Example: Only HTML UI/UX

### Input

```
track-c-example/
└── _inputs/
    └── design/
        └── DSH-01-overview.html     # static HTML from designer
```

**This HTML contains:**
- Header with user dropdown
- Sidebar menu
- 4 stat cards
- 1 revenue chart (Chart.js)
- 1 recent orders table

### Workflow

```bash
cd /path/to/demo-orders/track-c-example
claude

# 1. Reverse engineer FSD
/sdlc-reverse-fsd dashboard
# → output: _inputs/fsd.md with [ASSUMPTIONS]

# 2. PM resolves assumptions (edit file manually)
vim _inputs/fsd.md
# Delete [ASSUMPTIONS] section, record decisions in respective parts

# 3. Connect to Track A
/sdlc-page-spec DSH-01
# (continue as Track A)
```

### Sample Output

See `output/track-c/`:
- `fsd.md` — reverse engineered FSD with 5 assumptions
- `fsd-resolved.md` — FSD after PM resolution
- `SPEC-DSH-01.md` — complete spec

---

## Compare Output Across 3 Tracks

| File | Track A | Track B | Track C |
|------|---------|---------|---------|
| `brief.md` | ❌ | ✅ (with clarifications) | ❌ |
| `_inputs/fsd.md` | ✅ (ready) | ✅ (from brief) | ✅ (reverse engineered) |
| `_inputs/design/*.html` | ✅ (ready) | ✅ (prototype) | ✅ (ready) |
| `SPEC-*.md` | ✅ | ✅ | ✅ |
| Assumptions | Few | Many | Many |
| Time | Fastest | Medium | Medium |

---

## Running This Demo

### Option 1: Create Input and Run

```bash
# Clone or copy demo-orders
cd /path/to/demo-orders/track-a-example

# Create fsd.md and design HTML yourself (or use provided samples)
# Then run workflow as instructed above
```

### Option 2: View Pre-generated Output

If you don't want to run it, view the `output/` directory directly to see:
- Sample spec
- Task list
- Sample code (widget, API endpoint)
- Verify report

---

## Extending the Demo

After understanding the workflow, you can:

1. **Add new screens:** ORD-03 Filters, ORD-04 Export
2. **Try hotfix flow:** Simulate a bug, run verify --classify, implement --hotfix
3. **Try change management:** Change to design v2, run impact analysis
4. **Integrate CI:** Add GitHub Actions to run verify automatically

---

## Questions & Support

- Read [USAGE_GUIDE.md](../../USAGE_GUIDE.md) for detailed skill documentation
- Read [README.md](../../README.md) for kit overview
- See individual skills in `kit/.claude/skills/sdlc-*/SKILL.md`

---
name: sdlc-ship
description: Use when releasing a verified build, planning a rollout with feature flags, monitoring after release, or cleaning up flags. Covers web and mobile rollout.
---

# Ship (Phase 6)

Ship with feature flag and gradual rollout, always have a tested rollback path.

## Pre-release

- [ ] All tasks in release are in Verified status
- [ ] Release notes list related tasks and specs
- [ ] Feature flag created, default off
- [ ] Dashboard and alerts ready: error rate, transaction failure rate,
      crash rate (mobile)
- [ ] Rollback plan documented: disable flag, revert deploy, or force app update

## Rollout

- **Web (Next.js):** staging → production with flag off → internal →
  5% → 25% → 100%, monitor metrics at each step.
- **Mobile (React Native):** account for store review time; use
  phased release (App Store) and staged rollout (Google Play); JS-only changes
  can go via OTA if team uses it; breaking changes require min version
  to force update.

## Post-ship

1. Monitor metrics first 24–48 hours at each rollout level.
2. Update spec to `Status: Shipped`, close task, record release version
   in spec changelog.
3. Clean up flag once stable at 100%.
4. Brief retro: which bugs slipped through which gate, update that gate's checklist.

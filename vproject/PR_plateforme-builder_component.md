Title: Optimize platform and pillar creation in `plateforme-builder_component`

Summary:
- Precompute transform vectors/rotations to avoid repeated construction per-entity.
- Add a guard for non-positive `PlatformCount` and a safety cap (`MaxPlatforms := 1000`).
- Remove unnecessary intermediate float (`IndexFloat`) and consolidate position calculation.

Motivation:
- Reduce short-lived allocations and repeated calls inside tight loops to lower CPU overhead at startup.
- Prevent accidental creation of extremely large numbers of platforms due to misconfiguration.

Files modified:
- `vproject/plateforme-builder_component.verse` (applied changes)
- Added patch: `vproject/plateforme-builder_component.change.patch`

Testing performed:
- Static checks: no new compile errors introduced in edited file.
- Smoke test suggestion: run the map and verify 50 platforms + central pillar are spawned and correctly positioned.

How to apply:
- If your project uses git: create a branch, copy the patched content into `vproject/plateforme-builder_component.verse` and commit; or apply the patch file manually.
- If no git: replace the file with the updated version or copy the necessary sections.

Potential follow-ups:
- Use entity pooling or batch creation API (if available) to further reduce runtime allocations.
- Expose `MaxPlatforms` as a configurable property or add editor validation.
- Add unit/integration tests to validate platform positions and counts.

If you want, I can:
- Prepare a proper git patch/commit if you can point me to the repository root (with .git).
- Implement pooling/batching changes as a follow-up PR.

# ProVerif v2 — nine core variants (generated)

Machine-readable operational mapping → applied-pi models for the FMSA-DT paper
(Sect. semantics / properties / pvmap).

## Layout

| Path | Role |
|------|------|
| `model/semantics_map.yaml` | Source of truth: rules→roles, events, queries, variation points, nine variant specs |
| `generate.py` | Reads the YAML and emits `generated/*.pv` |
| `generated/` | Nine ProVerif models (LF line endings) |
| `run_v2.sh` | Regenerate + run ProVerif; write `logs/` |
| `logs/` | Reference transcripts and `SUMMARY.txt` |

This is **not** a UML/XMI parser. The YAML is the documented operational
mapping; metamodel→ProVerif remains future work.

## Reproduce

```bash
# from this directory (WSL/Linux; needs opam ProVerif + PyYAML)
bash run_v2.sh
```

Requires ProVerif on `PATH` (e.g. `eval "$(opam env)"`) and `python3` with PyYAML.

Kitchen two-id / abstract HE companions remain under `../proverif/` and are
not produced by this generator.

## Expected verdicts (ProVerif 2.05)

Matches Table `tab:pvresults` in the paper:

- As-built / hardened × {∅, sensors, fog}: P1, P2a, P3*, N1, N2 as in the table.
- P2b is `false` whenever the honest Fog process runs (no atomic store).
  Under `Corrupt(f)` the Fog process is omitted, so P2a/P2b hold vacuously
  (paper marks P2a as ok*).
- Replay-race probe: P2b `false`.
- Long-lived key leak: P1 true in phase 0, false in phase 1.
- One-way key update: `mBefore` secret, `mAfter` not.

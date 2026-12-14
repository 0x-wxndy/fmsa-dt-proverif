# ProVerif models (`formal/proverif/`)

This directory contains the applied-pi ProVerif models cited in the FMSA-DT paper.

**Start here:** see the [repository root README](../../README.md) for install instructions and reproduction commands.

Quick run from repository root:

```bash
bash scripts/run_proverif.sh
make -C formal/proverif verify
```

Models:

| File | Role |
|------|------|
| `examples/minimal_secrecy.pv` | Sanity: `not attacker(s)` is `true`. |
| `sdt_abstract.pv` | Abstract P1–P3 shell on one payload bitstring. |
| `sdt_signed_pipeline.pv` | Signed tuple + phase-1 key leak (intentional P1 failure). |
| `sdt_signed_pipeline_two_sensor.pv` | Signed pipeline with kitchen two-id gate before actuate (all queries `true`). |
| `sdt_signed_pipeline_one_sensor_fails.pv` | Negative: actuates after one publish; corroboration query `false`. |
| `sdt_signed_pipeline_he_sum.pv` | Two-id + abstract HE sum (`padd`/`pdec`); actuate iff sum is two alarms. |
| `sdt_signed_pipeline_he_sum_fails.pv` | Negative: decrypts one ciphertext; two-id and `he_sum(b2)` are `false`. |
| `two_sensor_corroboration.pv` | Minimal two-id query (kept for a quick check). |
| `two_sensor_single_fails.pv` | Minimal negative companion. |

All `.pv` files must use **LF** line endings (`*.pv text eol=lf` in `.gitattributes`).

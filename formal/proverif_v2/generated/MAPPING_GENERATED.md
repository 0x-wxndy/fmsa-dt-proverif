# Generated mapping (from `model/semantics_map.yaml`)

## Rules → roles → events

| Rule | Role | Event |
|------|------|-------|
| `Sense` | `Sensor` | `None` |
| `Enc` | `Sensor` | `None` |
| `Sign` | `Sensor` | `None` |
| `Pub` | `Sensor` | `Publish` |
| `Fwd` | `EdgeNode` | `None` |
| `Vrfy` | `Fog` | `Accept` |
| `Infer` | `Fog` | `MlPass` |
| `Commit` | `PolicyCommit` | `Committed` |
| `Exec` | `PolicyExec` | `PermitExec` |
| `Act` | `Actuator` | `Actuate` |

## Variants

| id | design | compromise | replay | key_evol | phase_leak |
|----|--------|------------|--------|----------|------------|
| `asbuilt_none` | as_built | none | none | long_lived | False |
| `asbuilt_sensors` | as_built | sensors | none | long_lived | False |
| `asbuilt_fog` | as_built | fog | none | long_lived | False |
| `hardened_none` | hardened | none | none | long_lived | False |
| `hardened_sensors` | hardened | sensors | none | long_lived | False |
| `hardened_fog` | hardened | fog | none | long_lived | False |
| `asbuilt_replay_race` | as_built | none | lookup_then_insert | long_lived | False |
| `asbuilt_keyleak` | as_built | none | none | long_lived | True |
| `asbuilt_fs` | as_built | none | none | one_way_update | True |

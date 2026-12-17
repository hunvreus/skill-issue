# {{project}} architecture

## How {{critical operation}} works

`{{entry point}}` accepts {{input}}. `{{module}}` checks {{invariant}} before writing to {{store}}. {{Consumer}} reads the result through {{contract}}.

## Boundaries

| Owner | Owns | Other components use |
| --- | --- | --- |
| `{{path}}` | {{responsibility or data}} | {{public interface}} |

## Why {{decision}} matters

{{Constraint}} led us to {{decision}}. Changing it affects {{consumers or persisted data}}. Preserve {{invariant}} during migration. See `{{test or decision record}}`.

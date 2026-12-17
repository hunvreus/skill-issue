# Releasing {{project}}

## What goes live

| Target | Trigger | How to identify the live revision |
| --- | --- | --- |
| {{package or service}} | {{tag, merge or manual workflow}} | {{registry or version check}} |

## Release order

1. Run `{{project-specific check}}` against {{candidate or artifact}}. Verify {{expected result}}.
2. Release {{dependency}} before {{consumer}} because {{compatibility constraint}}.
3. Promote {{verified artifact}} through {{workflow path}} using {{revision input}}. Confirm {{critical user flow}} on {{target}}.

## Recovery

If {{failure signal}} occurs, stop before {{next step}}. Use {{retry or rollback procedure}}. {{Data compatibility constraint}} limits recovery to {{safe revision or action}}. Verify recovery with {{check}}.

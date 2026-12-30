# Verdika for Claude Code

Verdika checks what Claude is about to run **before it runs**. Your fixed rules decide whether to allow it, ask you or block it, and the decisions go into an audit log you can export. No AI model takes part in that check.

## Install

```
/plugin marketplace add verdika-pro/verdika-plugin
/plugin install verdika@verdika
```

Claude Code asks for your API key. Create it at [verdika.pro](https://verdika.pro/app.html?lang=en#cuenta), in Account. The trial is free for 14 days, no card needed.

## What happens next

Until you save your own rules, a starter set applies: in a terminal, Claude Code asks you before:

- deletes with `rm -r` or `rm -f`, `find -delete`, `Remove-Item -Recurse`, `git reset --hard` and `git clean -f`
- forced or deleting `git push`, and publishing with npm, pnpm, Yarn, Cargo, Poetry, uv, Twine, RubyGems or `gh release create`
- `drop table`, `drop database`, `drop schema` and `truncate` (also through MCP tools), `terraform` or `tofu` `apply` and `destroy`, `kubectl delete` and `helm uninstall`

A command that only mentions one of these texts also asks. Everything else follows your normal Claude Code permissions.

To change it, open Account, then Fixed rules. A rule can match a tool, a text or an amount. For example: allow `npm test`, ask before `git push`, block refunds from 1,000. If two rules match, the stricter one wins. The API key cannot change the rules; only you can, signed in.

## What it adds

| Part | What it does |
| --- | --- |
| Hook | Before `Bash`, `PowerShell`, `Monitor`, `Write`, `Edit`, `NotebookEdit` and MCP tools, `scripts/gate.sh` sends the tool call to Verdika and applies the answer. |
| MCP server `verdika` | Optional. Tools to analyze a business decision against its alternatives and to read the audit log. You sign in with your Verdika account. |
| Skill `verify-before-acting` | Tells Claude when and how to use that analysis. |

## What is sent and stored

- **The hook sends** the tool call to `https://verdika.pro` over HTTPS exactly as Claude Code hands it to hooks: tool name and input (which can include file contents), session and call ids, working folder, the path of the local transcript file (the path often contains your user name; the transcript itself is not sent), and session details such as permission mode, model, effort and context size. Verdika discards everything it does not list below.
- **Verdika stores**, only when it asks, allows or blocks, the tool name, the command or input with the keys and passwords it recognizes masked, the rule, and the session and call ids. For what the file tools write it stores the path and the size, not the content. A secret in an unusual format may remain in a stored command.
- **The hook does not use an AI model.** The optional `verify_decision` tool does: it sends what you pass to it to Google Gemini.
- Your API key is kept in Claude Code's credential store.

See the [privacy policy](https://verdika.pro/privacidad.html?lang=en).

## Limits

- Rules compare text. A command written on purpose to dodge a pattern may not match. Keep your system permissions and sandbox.
- If Verdika does not answer, the action is not allowed. Disable the plugin to work without it.
- In non-interactive mode (`claude -p`) nobody can confirm, so anything that needs confirmation does not run.
- Recorded rule decisions: 1,000 a day on Pro, 200 a day on the trial. Past that, blocks still block and everything else a rule covers asks you. The same happens when the trial ends.
- It needs Claude Code 2.1.295 or later, `sh` and `curl`. On Windows, install Git for Windows.

## Support

Write to hola@verdika.pro.

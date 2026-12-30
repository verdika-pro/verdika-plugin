# Verdika

Verdika checks a costly or hard-to-undo action **before you take it**. Claude sends the action, its alternatives and your evidence. You get one of three answers, **approve**, **review** or **block**, with the reasons and an entry in an audit log.

## Try it

After you add the plugin and sign in to Verdika, ask Claude:

> Use Verdika to verify this action before doing it: raise prices 15% this quarter. Alternatives: raise 5%, or raise only for new customers. Sample evidence: 3 of 40 customers left after the last increase (sales records).

Later, ask: "Which Verdika verdicts are still open?"

The trial includes 20 verifications over 14 days, no card needed. Pro costs US$59 a month.

## What it includes

| Part | What it does |
| --- | --- |
| MCP server `verdika` | Connects to verdika.pro with your Verdika account. Its tools verify an action, check evidence signatures, read the audit log, record a final decision and show your remaining verifications. |
| Skill `verify-before-acting` | Tells Claude when to ask for a verification, what to send and how to follow the verdict. |
| Skill `review-verdicts` | Finds past verdicts, explains them and records what was finally done. |

The plugin contains only text files and an icon. It runs no commands or scripts on your computer.

## What is sent and stored

- **Sent:** when Claude calls a Verdika tool, what it passes to that tool goes to `https://verdika.pro` over HTTPS. For a verification, the action, the alternatives, the context and the evidence are then sent to Google Gemini, an AI model run by Google, which ranks the options and writes the analysis. Verdika's fixed rules turn that ranking into the verdict.
- **Stored:** the audit log keeps the action, the alternatives, the verdict, the reasons, the recommended option, the policy, any labels sent and any decision you record. For evidence it keeps the source and a SHA-256 fingerprint, not the text. The log is deleted when you delete your account. A hash of your email and your trial usage are kept so the trial cannot restart.
- Do not send personal or confidential data. Verdika currently uses Gemini's unpaid tier: Google may use the text to improve its products, and human reviewers may read it.

See the [privacy policy](https://verdika.pro/privacidad.html?lang=en) and the [terms](https://verdika.pro/terminos.html?lang=en).

## Limits

- Verdika advises. It does not carry out or stop an action by itself: Claude and you apply the verdict.
- An AI model writes the analysis and it can be wrong. Without evidence, an approval is unlikely.
- A verification can take a minute or more. Pro allows 100 a day. Trials share a daily capacity, so one can be refused until the next day.

## Support

Write to hola@verdika.pro.

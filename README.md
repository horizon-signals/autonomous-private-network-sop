# Autonomous Private Network (APN) — Open Source SOP

A free, open SOP for building an **Autonomous Private Network**: one private network of the computers, phones, tablets, and servers you own, that your AI agent can know, run, and keep improving — with your rules, and with your say before anything structural, external, or destructive.

This repository is the SOP plus simple starter templates you can copy and fill in. The same document also lives as a website:

**https://apn.heirloom.run/**

The SOP is provided **as is**, with no warranty. Use it at your own risk, and only on devices you own or have permission to control. This is not security, legal, or financial advice.

## Give this to your AI agent

If you use an AI agent that can run commands and reach your devices, start here:

1. Point it at [`llms.txt`](llms.txt) (a short index) and [`SOP.md`](SOP.md) (the full SOP).
2. Say something like: **Set this up for me.**
3. It should discover your devices first, explain each step, and ask before changing anything.

A chat-only assistant can still read the SOP and guide you; it cannot operate devices.

New in v1.1.11 (Dec 13, 2026): token-saving server gates that keep alerts quiet and wake the AI only when something is due, recurring dates from a public almanac added to the to-do note by plain code (adds only), and a backup publisher guard that checks the live status file first so it never posts twice. See sections 2.21 to 2.23 of [`SOP.md`](SOP.md).

Copy the files in [`templates/`](templates/) into your own **private** working copy. Fill in the placeholders there. Never put live maps, keys, tokens, hostnames, or personal details in a public fork.

### Templates

| File | What it is |
|---|---|
| [`templates/device-map.example.yaml`](templates/device-map.example.yaml) | Example inventory: a computer, a phone, a tablet, and a server |
| [`templates/status-check.sh`](templates/status-check.sh) | Read-only status check (POSIX shell) |
| [`templates/status-check.ps1`](templates/status-check.ps1) | The same check as a `.ps1` script |
| [`templates/policy.example.yaml`](templates/policy.example.yaml) | Discretion dial and allow / ask / deny rules |
| [`templates/rule-table.example.yaml`](templates/rule-table.example.yaml) | Deterministic first-match rule table |
| [`templates/approval-notification.example.sh`](templates/approval-notification.example.sh) | Self-hosted push approval prompt (for example [ntfy](https://ntfy.sh)) |
| [`templates/voice-button.example.yaml`](templates/voice-button.example.yaml) | Generic hold / scroll / double-press button map |
| [`templates/voice-button.example.sh`](templates/voice-button.example.sh) | Tiny helper that maps a button event to an action |

## License

Documentation (including `SOP.md`, `llms.txt`, `README.md`, and `CHANGELOG.md`) is licensed under [CC BY 4.0](LICENSE). Example code and templates under `templates/` are licensed under the [MIT License](LICENSE).

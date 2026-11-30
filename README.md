# SwarmClaw

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Node](https://img.shields.io/badge/Node-%3E%3D22.6-green)](https://nodejs.org)
[![npm](https://img.shields.io/badge/npm-11-blue)](https://www.npmjs.com)
[![Docker](https://img.shields.io/badge/Docker-supported-blue)](https://www.docker.com)

Build and run autonomous AI agents with OpenClaw, Hermes, multiple model providers, orchestration, delegation, memory, skills, schedules, and chat connectors.

![SwarmClaw logo](assets/logo.svg)

> **SwarmClaw** is a local-first agent platform. Run it on your machine, connect any LLM provider (OpenAI, Anthropic, Gemini, Ollama, OpenRouter, and 20+ more), and orchestrate teams of agents through a browser dashboard at `http://localhost:3456`.

---

## Screenshot

![SwarmClaw dashboard](assets/home.png)

## App Screenshots

<table>
  <tr>
    <td><b>Login</b></td>
    <td><b>Setup Wizard</b></td>
  </tr>
  <tr>
    <td><img src="assets/login.png" width="300"/></td>
    <td><img src="assets/setup.png" width="300"/></td>
  </tr>
  <tr>
    <td><b>Agents</b></td>
    <td><b>Chatrooms</b></td>
  </tr>
  <tr>
    <td><img src="assets/agents.png" width="300"/></td>
    <td><img src="assets/chatrooms.png" width="300"/></td>
  </tr>
  <tr>
    <td><b>Providers</b></td>
    <td><b>Settings</b></td>
  </tr>
  <tr>
    <td><img src="assets/providers.png" width="300"/></td>
    <td><img src="assets/settings.png" width="300"/></td>
  </tr>
</table>

---

## Architecture

![Architecture](assets/architecture.svg)

Everything runs locally. The Next.js server serves the dashboard, agents talk to your configured model providers, and all data lives in the isolated `./data` directory — nothing is uploaded unless you configure a connector to do so.

---

## Quick Start

![Setup flow](assets/setup.png)

### Prerequisites

| Tool | Minimum Version | Purpose |
|------|-----------------|---------|
| Node.js | `>=22.6.0` | Runtime |
| npm | bundled with Node | Dependency management |
| Docker | optional | Sandbox browser image |

### 1. Clone the repository

```bash
git clone https://github.com/tbwcheatwood-hue/swarmclaw.git
cd swarmclaw
```

### 2. Install dependencies

Dependencies are installed **locally** into `./node_modules` — nothing touches global system packages.

```bash
npm install
```

### 3. Bootstrap local configuration

```bash
npm run setup:easy
```

This creates the `data/` directory and a `.env.local` file:

```ini
# SwarmClaw local environment variables
# ACCESS_KEY and CREDENTIAL_SECRET are auto-generated on first app run.
```

### 4. Build

```bash
npm run build
```

### 5. Run

```bash
npm run dev
```

Open **http://localhost:3456** in your browser. On first run the terminal prints an **access key** — copy it and paste it into the setup wizard to authenticate.

---

## Configuration

### Environment variables

There is no `.env.example` in the repository. Configuration lives in `.env.local` (created automatically by `npm run setup:easy`).

| Variable | Source | Required? | Notes |
|----------|--------|-----------|-------|
| `ACCESS_KEY` | Auto-generated | No | Printed in terminal on first run; used for dashboard auth |
| `CREDENTIAL_SECRET` | Auto-generated | No | Encrypts stored credentials |
| `OPENAI_API_KEY` | You provide | No* | For OpenAI provider |
| `ANTHROPIC_API_KEY` | You provide | No* | For Anthropic (Claude) |
| `GEMINI_API_KEY` | You provide | No* | For Google Gemini |
| `OLLAMA_HOST` | You provide | No* | For local Ollama |
| `OPENROUTER_API_KEY` | You provide | No* | For OpenRouter |

\* Not required to start the app, but required to run agents against that provider.

Add provider API keys to `.env.local` or configure them through the dashboard UI at **Settings → Providers**.

### Docker

```bash
git clone https://github.com/tbwcheatwood-hue/swarmclaw.git
cd swarmclaw
mkdir -p data
touch .env.local
docker compose up -d --build
```

Then open `http://localhost:3456`.

---

## Available Scripts

| Script | Description |
|--------|-------------|
| `npm run dev` | Start dev server (port 3456) |
| `npm run build` | Production Next.js build |
| `npm run start` | Start production standalone server |
| `npm run setup:easy` | Bootstrap local config and data dir |
| `npm run update:easy` | Check for and apply updates |
| `npm test` | Run the full test suite |
| `npm run lint` | Run ESLint |
| `npm run type-check` | TypeScript type checking |

---

## Project Structure

```
swarmclaw/
├── assets/            # README images (logo, screenshot, diagrams)
├── data/              # Local runtime data (created on setup, gitignored)
├── src/               # Application source
├── skills/            # Agent skills/extensions
├── scripts/           # Setup and build scripts
├── electron/          # Desktop app wrapper
├── public/            # Static assets
├── tests/             # Test files
├── package.json       # Node project manifest
├── Dockerfile         # Container build
├── docker-compose.yml # Docker Compose
├── .env.local         # Local environment (gitignored)
└── .gitignore         # Git ignore rules
```

---

## Data & Privacy

SwarmClaw is designed to run entirely on your machine:

* Agent memory, chat history, and credentials are stored in `./data` (or your Electron `userData` directory for the desktop app).
* API keys are never sent to SwarmClaw's servers — they go directly from your machine to the model provider you select.
* No telemetry is collected by default.

---

## Desktop App

SwarmClaw also ships as a desktop application via Electron. Build it with:

```bash
npm run electron:build
```

The wrapper runs the Next.js standalone server as a child process and binds to `127.0.0.1` only.

---

## Contributing

1. Fork the repo
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Commit your changes (`git commit -m "Add your feature"`)
4. Push to the branch (`git push origin feature/your-feature`)
5. Open a Pull Request

Please run `npm run lint` and `npm run type-check` before submitting.

---

## License

MIT License. See [LICENSE](LICENSE) for details.

---

## Support

* Issues: https://github.com/tbwcheatwood-hue/swarmclaw/issues
* Docs: https://swarmclaw.ai

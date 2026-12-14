# AuraGen AI — Self-Healing Generative User Interface

AuraGen AI is a research and demonstration prototype of an **adaptive interface**. It monitors interaction difficulty in a financial application and can offer a safer, simpler conversational experience while keeping previously entered form answers intact.

**Project type:** full-stack React/Next.js + Node.js prototype. **Default runtime:** deterministic mock generation; live OpenAI/LangChain integration requires a configured API key and separate verification.

## The problem

Conventional forms remain static even when a person repeatedly clicks, hesitates, makes validation errors, or struggles with complex questions. AuraGen uses behavioral *friction heuristics* to propose an alternate task flow. Its score measures interaction signals, **not** a person's emotions or clinically established cognitive load.

## Four core modules

1. **Friction Engine** — client-side telemetry for rage clicks, cursor behavior, hesitation, and form errors; backend weighted friction score, context analysis, temporal smoothing, cooldowns, and adaptation policy.
2. **Code-Gen Agent** — intent-aware prompts, approved design-system contracts, few-shot examples, a LangChain/OpenAI adapter, deterministic mock mode, and bounded generation/repair attempts.
3. **AST Injector / Security Pipeline** — Babel JSX parsing, allowlisted imports/components/properties, validation, structured repair diagnostics, and compilation into a restricted declarative tree (not arbitrary browser execution).
4. **Dynamic Renderer** — trusted React components, Suspense/error boundaries, adaptation consent, and a personalized conversational wizard sharing financial form state with the original interface.

## Main capabilities

- Unified Next.js application with sidebar navigation and **light, dark, and system** theme preferences.
- Five-section, 18-field demonstration financial application.
- Real-time, sanitized telemetry over WebSockets with connection status and diagnostics.
- Friction score, contextual section analysis, and adaptation proposal/accept/decline/restore actions.
- Safe generated UI preview, AST validation/repair, AI playground, reusable component registry, and API console.
- State-preserving conversational wizard and reduced-motion-aware transitions.
- Independent Vite developer/review workbench and automated tests.

## Architecture

```mermaid
flowchart LR
  U[User interaction] --> C[Telemetry collector]
  C --> W[WebSocket gateway]
  W --> F[Friction score + context]
  F --> G[LangChain or mock generator]
  G --> A[Babel AST validator + repair]
  A --> S[Safe declarative compiler]
  S --> P[User adaptation proposal]
  P --> R[React dynamic renderer]
  R --> Z[Shared-state guided wizard]
```

The application sends interaction metrics and approved section identifiers for the monitored workflow, **not names, passwords, or financial field values**.

## Technology stack

| Layer | Technologies |
|---|---|
| Main frontend | Next.js 16, React 19, Tailwind CSS 4, Lucide React, Framer Motion |
| Review workbench | Vite 6, React |
| Backend | Node.js 20+, JavaScript ES modules |
| Realtime | WebSockets via `ws` |
| AI integration | LangChain, configurable OpenAI provider, local deterministic mock adapter |
| Security | `@babel/parser`, AST allowlists and a restricted component compiler |
| Testing | Node.js test runner, Playwright browser E2E |

## Project structure

```text
backend/           HTTP/WebSocket server, friction analysis, AI prompts, AST safety, tests
adaptive-client/   Main Next.js UI, monitoring, wizard, renderer, unit and E2E tests
review-frontend/   Vite developer/review workbench
docs/              Architecture, requirements matrix, test report, review guide
Setup.ps1          Windows dependency install, unit tests, and production builds
Start-AuraGen.ps1  Starts the three local services
```

## Run locally on Windows

**Requirements:** Node.js 20+ and npm available as `npm.cmd`; PowerShell; Git (for cloning). Clone the repository and run commands from the project root:

```powershell
git clone https://github.com/Uttej-0613/AuraGen-AI.git
cd AuraGen-AI

powershell -ExecutionPolicy Bypass -File .\Setup.ps1
powershell -ExecutionPolicy Bypass -File .\Start-AuraGen.ps1
```

The startup script checks ports **8000**, **3000**, and **5173**, starts the three services in mock mode, checks their HTTP endpoints, and keeps them running until you press Enter in its terminal.

| Interface | URL |
|---|---|
| Unified app | http://localhost:3000 |
| Financial form | http://localhost:3000/financial |
| Review workbench | http://localhost:5173 |
| Backend health | http://127.0.0.1:8000/api/health |
| Telemetry WebSocket | ws://127.0.0.1:8000/ws/telemetry |

**Manual service startup** (use separate terminals from repository root):

```powershell
$env:AURAGEN_MOCK = "1"
npm.cmd --prefix backend run start:integrated
```

```powershell
npm.cmd --prefix adaptive-client run dev -- --port 3000
```

```powershell
npm.cmd --prefix review-frontend run dev -- --port 5173
```

## Live model mode

Mock generation exercises the application workflow without real LLM inference. To request the configured OpenAI provider, set the key **only in your local backend environment**, then start with `-Live`:

```powershell
$env:OPENAI_API_KEY = "<your-key>"
powershell -ExecutionPolicy Bypass -File .\Start-AuraGen.ps1 -Live
```

Never commit a real key or `.env` file. Live generation and real-provider reliability were **not verified** in the source release report.

## Run tests

```powershell
npm.cmd --prefix backend test
npm.cmd --prefix adaptive-client test
npm.cmd --prefix adaptive-client run test:e2e
npm.cmd --prefix adaptive-client run build
npm.cmd --prefix review-frontend run build
```

Playwright may require installation of a supported browser: `npx.cmd --prefix adaptive-client playwright install chromium` (run from the client directory if needed).

The **original team branch's** `FINAL_RELEASE_REPORT.md` and `docs/TEST_REPORT.md` record 107 backend, 264 frontend unit, and 23 browser E2E tests passing, plus successful production builds. These are reported results from that release, **not freshly rerun checks for this publication**.

## Example walkthrough

1. Open `/financial`, enter fictional sample details, and enable monitoring.
2. Observe WebSocket connectivity and friction diagnostics.
3. Generate sustained interaction friction, or use the explicitly labeled synthetic demo control if available.
4. Inspect the proposal and accept a guided adaptation.
5. Move through the conversational wizard; confirm previously entered answers remain.
6. Restore the original form, then inspect the AST/repair demonstrations in the workbench.

## Security and limitations

- Generated model output is **untrusted**. The AST validator rejects disallowed code and the renderer uses approved components.
- This is a security-conscious prototype, **not a full sandbox**, audited banking product, production loan service, or clinical cognitive-load detector.
- Friction scores may be inaccurate or produce false positives. User consent is needed before an offered interface change.
- Mock mode is not live AI inference. Live provider quality, operating costs, production authentication, TLS, deployment, and performance require further validation.
- Example financial data is fictional; do not use actual confidential financial information during demos.

See [System Architecture](docs/ARCHITECTURE.md), [Requirements Matrix](docs/REQUIREMENTS_MATRIX.md), [Test Report](docs/TEST_REPORT.md), and [Final Review Guide](docs/FINAL_REVIEW.md).

## Provenance, contributors, and licensing

AuraGen began as a **collaborative internship team project**, not an exclusively authored personal project. This repository is an independently versioned **file snapshot** of the `Uttej` branch of [Uttam123-git/Aura-Gen](https://github.com/Uttam123-git/Aura-Gen), based on source commit [`a57522d`](https://github.com/Uttam123-git/Aura-Gen/commit/a57522d0cd04ca58d7796c796a1838c3165943cf). The original repository and its Git history remain unchanged. Bhasuru Uttej contributed design-system, prompt-engineering, integration, and later full-system work; other team contributions should be credited through the source repository's history and project records.

**Licensing:** The source branch did not contain a top-level `LICENSE` file at the time of this snapshot. A package-specific license field does **not** establish a license for the entire repository. Copyright and redistribution rights remain with their respective owners; obtain any required collaborator permissions before reuse or redistribution.

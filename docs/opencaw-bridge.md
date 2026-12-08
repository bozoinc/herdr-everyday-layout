# OpenClaw Bridge Setup (Optional)

The Everyday Layout includes a Catalog sidebar section that can connect to the OpenClaw bridge for AI agent orchestration. This is completely optional.

## What It Does

The OpenClaw Bridge exposes two MCP tools to Herdr (and other MCP clients):
- `call_openclaw(task, timeout)` → Routes to Kratos (full OpenClaw agent with browser, code exec, etc.)
- `delegate_to_servant(task, timeout)` → Routes to task-servant (minimal execution unit)

## Quick Setup

### 1. Install Bridge Server

```bash
# From the openclaw-bridge directory (separate repo)
cd /home/bozo/openclaw-bridge
python -m venv .venv
source .venv/bin/activate
pip install mcp fastapi uvicorn
python bridge_server.py
# Runs on http://127.0.0.1:8765/mcp
```

### 2. Configure Herdr

Add to `~/.hermes/config.yaml`:
```yaml
mcp_servers:
  openclaw-bridge:
    url: "http://127.0.0.1:8765/mcp"
    timeout: 360
    connect_timeout: 30
```

### 3. Start Bridge Worker

```bash
cd /home/bozo/openclaw-bridge
node bridge_worker.js
# Polls queue every 30s, executes via OpenClaw agents
```

### 4. Create OpenClaw Agents

```bash
openclaw agents add hermes-servant --non-interactive --workspace ~/.openclaw/workspace --model openrouter/auto
openclaw agents add task-servant --non-interactive --workspace ~/.openclaw/workspace --model openrouter/auto
```

## Usage from Herdr

Once configured, in any Herdr session:
```python
# Delegate to full OpenClaw agent (Kratos)
await call_openclaw("Research X and write a report", timeout=300)

# Delegate to task-servant (execution unit)
await delegate_to_servant("Process these files and extract data", timeout=300)
```

## Security Notes

- **Never** commit API keys, tokens, or credentials to this repo
- All credentials via environment variables:
  - `OPENROUTER_API_KEY` - for LLM access
  - `OPENCLAW_GATEWAY_TOKEN` - for OpenClaw gateway auth
- Bridge uses local queue/results directories: `~/.openclaw/workspace/bridge/{queue,results}`
- No network exposure beyond localhost (127.0.0.1)

## Environment Variables Template

See `.env.example` for required variables.

## Troubleshooting

- Bridge not responding: Check `http://127.0.0.1:8765/mcp` returns JSON-RPC
- Worker not processing: Check `bridge_worker.js` logs, verify OpenClaw agents exist
- Timeout errors: Increase timeout in tool calls or bridge config
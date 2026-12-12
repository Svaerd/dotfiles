// caveman + model-conditional instruction injection — opencode V2 plugin
//
// V2 entrypoint. Replaces the V1 factory (plugin.js) which opencode 2.x
// silently skipped: "configured plugin path must be a directory".
//
// Responsibilities:
//   1. caveman mode tracking — flag writes on session start, /caveman command
//      parsing on prompt admission, per-request reinforcement injection.
//   2. model-conditional spec — when the request model is served by the
//      9router provider (or matches an explicit model glob), append the
//      contents of deepseek-4-1.md to the system prompt for that request only.
//
// Hook mapping (opencode >= 2.x):
//   event "session.created"        -> ctx.event.subscribe()
//   V1 "chat.message"              -> ctx.session.hook("prompt", ...)
//   V1 "experimental.chat.system.transform" -> ctx.session.hook("context", ...)
//
// The "context" hook event carries a resolved `model: { providerID, id }`,
// which is the reliable way to test the active model — the model can be
// switched per session, and a text rule inside AGENTS.md cannot observe it.

import { createRequire } from 'node:module';
import { fileURLToPath } from 'node:url';
import { dirname, join } from 'node:path';
import { existsSync, unlinkSync, readFileSync } from 'node:fs';
import os from 'node:os';
import path from 'node:path';

const here = dirname(fileURLToPath(import.meta.url));

// caveman ships its helpers as CommonJS; this package is "type": "module",
// so require() them explicitly rather than relying on ESM interop.
const require_ = createRequire(import.meta.url);
const { getDefaultMode, safeWriteFlag, readFlag } = require_('./caveman-config.cjs');
const { parseModeChange, INDEPENDENT_MODES } = require_('./caveman-parse.cjs');

// ---------------------------------------------------------------------------
// Model-conditional spec
// ---------------------------------------------------------------------------
// Provider IDs that count as "9router". The config declares `9router`; the
// 9router catalog models themselves are also addressable by prefix through
// other providers, so match on both the provider and the model id shape.
const ROUTER_PROVIDERS = new Set(['9router']);

// Model-id prefixes the 9router catalog uses.
const ROUTER_MODEL_PREFIXES = ['ag/', 'cbai/', 'cl/', 'mmf/', 'oc/'];

// Optional extra gate. Empty = every 9router model gets the spec.
// Set to e.g. ['cbai/deepseek-v4.1-flash'] to restrict it to one model.
const SPEC_MODEL_ALLOW = [];

const SPEC_PATH = join(here, '..', '..', 'deepseek-4-1.md');

let specCache;
function readSpec() {
  if (specCache !== undefined) return specCache;
  // The file is the single source of truth; re-read on plugin (re)load only.
  specCache = existsSync(SPEC_PATH) ? readFileSync(SPEC_PATH, 'utf8') : null;
  return specCache;
}

function normalizeModelID(modelID) {
  // Provider catalogs may hand back "<provider>/<id>" already prefixed.
  return String(modelID || '').replace(/^9router\//, '');
}

function isRouterModel(model) {
  if (!model) return false;
  const providerID = String(model.providerID || '');
  const rawID = String(model.id || '');
  const id = normalizeModelID(rawID);

  const byProvider = ROUTER_PROVIDERS.has(providerID);
  const byPrefix = ROUTER_MODEL_PREFIXES.some((p) => rawID.startsWith(p) || id.startsWith(p));
  if (!byProvider && !byPrefix) return false;

  if (SPEC_MODEL_ALLOW.length === 0) return true;
  return SPEC_MODEL_ALLOW.some((want) => id === want || rawID === want || id.endsWith(want));
}

// ---------------------------------------------------------------------------
// caveman state
// ---------------------------------------------------------------------------
function opencodeConfigDir() {
  if (process.env.XDG_CONFIG_HOME) {
    return path.join(process.env.XDG_CONFIG_HOME, 'opencode');
  }
  return path.join(os.homedir(), '.config', 'opencode');
}

const flagPath = path.join(opencodeConfigDir(), '.caveman-active');

function reinforcementLine(mode) {
  return 'CAVEMAN MODE ACTIVE (' + mode + ') — session ruleset applies.';
}

function applyModeChange(change) {
  if (!change) return;
  if (change.action === 'clear') {
    try { if (existsSync(flagPath)) unlinkSync(flagPath); } catch {}
    return;
  }
  if (change.action === 'set' && change.mode) {
    safeWriteFlag(flagPath, change.mode);
  }
}

function handleSessionCreated() {
  const mode = getDefaultMode();
  if (mode === 'off') {
    try { if (existsSync(flagPath)) unlinkSync(flagPath); } catch {}
    return;
  }
  safeWriteFlag(flagPath, mode);
}

// ---------------------------------------------------------------------------
// V2 plugin definition
// ---------------------------------------------------------------------------
export default {
  id: 'caveman',
  async setup(ctx) {
    const dbg = (msg) => {
      if (!process.env.CAVEMAN_DEBUG) return;
      try {
        require_('node:fs').appendFileSync('/tmp/caveman-debug.log', `[${new Date().toISOString()}] ${msg}\n`);
      } catch {}
    };
    dbg(`setup start; ctx keys=${Object.keys(ctx).join(',')}`);

    // Assert at load: `opencode run` may publish the first session.created
    // before the event subscription is live.
    handleSessionCreated();

    const controller = new AbortController();
    void (async () => {
      try {
        for await (const event of ctx.event.subscribe({
          types: ['session.created'],
          signal: controller.signal,
        })) {
          if (event.type === 'session.created') handleSessionCreated();
        }
      } catch (error) {
        if (controller.signal.aborted) return;
        console.error('[caveman] event stream failed:', error);
      }
    })();

    dbg('registering prompt hook');
    // Prompt admission: catch /caveman commands and natural-language toggles.
    await ctx.session.hook('prompt', (event) => {
      dbg('PROMPT HOOK FIRED');
      const text = event.prompt?.text;
      if (!text) return;
      const change = parseModeChange(text, {
        getDefaultMode,
        expandedTpl: true,
        unwrapQuotes: true,
      });
      if (change) applyModeChange(change);
    });

    dbg('registering context hook');
    // Model request: reinforcement line + model-conditional spec.
    await ctx.session.hook('context', (event) => {
      dbg('CONTEXT HOOK FIRED');
      if (process.env.CAVEMAN_DEBUG) {
        try {
          require_('node:fs').appendFileSync(
            '/tmp/caveman-debug.log',
            `[${new Date().toISOString()}] model=${JSON.stringify(event.model)} router=${isRouterModel(event.model)} specLen=${(readSpec() || '').length} systemParts=${event.system?.length}\n`,
          );
        } catch {}
      }
      const active = readFlag(flagPath);
      if (active && !INDEPENDENT_MODES.has(active)) {
        event.system.push({ type: 'text', text: reinforcementLine(active) });
      }

      if (isRouterModel(event.model)) {
        const spec = readSpec();
        if (spec) {
          event.system.push({
            type: 'text',
            text: spec,
            // Tagged so the source is identifiable in the assembled prompt.
            metadata: { experimental: { instructions: [{ key: 'deepseek-4-1', text: spec }] } },
          });
        }
      }
    });

    dbg('setup complete');
    return () => controller.abort();
  },
};

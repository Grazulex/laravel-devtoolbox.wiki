# 🤖 MCP Server

Laravel Devtoolbox can run as a local [MCP](https://modelcontextprotocol.io) server, exposing every scanner as a typed tool that AI coding agents (Claude Code, Cursor, and other MCP-compatible clients) can call directly — without shelling out to Artisan and parsing text output.

## 🌟 What is it?

The MCP server is built on `laravel/mcp`, an **optional** dependency. The package works exactly as before if it isn't installed — no MCP-related code runs, and no commands are affected. When `laravel/mcp` is present, DevToolbox registers a `devtoolbox` server that exposes each scanner as an MCP tool with a typed argument schema, so an agent can call it directly instead of parsing `dev:*` command output.

## 📋 Requirements

- `laravel/mcp` `^1.0` (dev dependency)
- `laravel/framework` `12.41.1` or later, or `13.x`

Installing `laravel/mcp` requires the framework minimum above; on an older 12.x release, update the framework first.

## 📦 Installation

```bash
composer require laravel/mcp --dev
```

That's it — no service provider registration needed, no config publishing required (though you can publish `config/devtoolbox.php` to tune it, see [Configuration](Configuration)).

## 🔌 Registration

### Claude Code

```bash
claude mcp add devtoolbox php artisan mcp:start devtoolbox
```

### Cursor

Add the server to Cursor's MCP settings (`~/.cursor/mcp.json` or the project-level `.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "devtoolbox": { "command": "php", "args": ["artisan", "mcp:start", "devtoolbox"] }
  }
}
```

### Generic `.mcp.json`

Any MCP-compatible client that reads a `.mcp.json` file can point at the same command:

```json
{
  "mcpServers": {
    "devtoolbox": { "command": "php", "args": ["artisan", "mcp:start", "devtoolbox"] }
  }
}
```

## 🛡️ Environment guard

The server only registers itself when **all** of the following are true:

1. `laravel/mcp` is installed (`class_exists(\Laravel\Mcp\Facades\Mcp::class)`).
2. `devtoolbox.mcp.enabled` is truthy — controlled by the `DEVTOOLBOX_MCP_ENABLED` environment variable (defaults to `true`).
3. The current `app()->environment()` is in `devtoolbox.mcp.environments`, which defaults to `['local', 'testing']`.

This means the server is **never exposed in staging or production** by default. The same check runs a second time at server boot (`Laravel\Mcp\Facades\Mcp::local()` / the server's own registration), so even a manually invoked `mcp:start devtoolbox` in a disallowed environment won't serve tools.

To allow another environment, publish the config and adjust it:

```php
'mcp' => [
    'enabled' => env('DEVTOOLBOX_MCP_ENABLED', true),
    'environments' => ['local', 'testing'],
    'max_response_bytes' => 262_144,
],
```

## 🧰 Available tools

Each registered scanner is exposed as `devtoolbox-<name>`, using the exact same registry name as `php artisan dev:scan <type>`. Most tools only read application metadata (routes, models, config, source); three tools marked **(active)** actually execute code — an internal HTTP request or real queries — while scanning, so they should only be used in local environments.

Arguments below come straight from each scanner's option schema (`getOptionSchema()`), the same schema that drives `dev:scan`'s available options.

### `devtoolbox-models`
Scan Laravel Eloquent models and their relationships.

| Argument | Type | Default | Required |
|---|---|---|---|
| `paths` | array | `["app/Models"]` | no |
| `include_relationships` | boolean | `false` | no |
| `include_attributes` | boolean | `false` | no |
| `include_scopes` | boolean | `false` | no |

### `devtoolbox-routes`
Scan Laravel routes and analyze their usage.

| Argument | Type | Default | Required |
|---|---|---|---|
| `group_by_middleware` | boolean | `false` | no |
| `include_parameters` | boolean | `false` | no |
| `detect_unused` | boolean | `false` | no |
| `filter_methods` | array | — | no |
| `strict_unused_detection` | boolean | `false` | no |
| `exclude_api_routes` | boolean | `false` | no |
| `security_focused` | boolean | `false` | no |

### `devtoolbox-route-where-lookup`
Find routes that use a specific controller or method.

| Argument | Type | Default | Required |
|---|---|---|---|
| `target` | string | — | **yes** |
| `show_methods` | boolean | `false` | no |
| `include_parameters` | boolean | `false` | no |

### `devtoolbox-container-bindings`
Analyze container bindings, singletons, and dependency injection mappings.

| Argument | Type | Default | Required |
|---|---|---|---|
| `filter` | string | — | no |
| `show_resolved` | boolean | `false` | no |
| `show_aliases` | boolean | `false` | no |
| `group_by` | string (`type`, `namespace`, `singleton`) | `type` | no |

### `devtoolbox-middleware-usage`
Analyze middleware usage across routes, controllers, and groups.

| Argument | Type | Default | Required |
|---|---|---|---|
| `middleware` | string | — | no |
| `show_routes` | boolean | `false` | no |
| `show_groups` | boolean | `false` | no |
| `show_global` | boolean | `false` | no |
| `unused_only` | boolean | `false` | no |

### `devtoolbox-sql-analysis` (active)
Analyze SQL queries for N+1 problems, duplicates, and performance issues. Executes an internal request against `route`/`url`.

| Argument | Type | Default | Required |
|---|---|---|---|
| `route` | string | — | route or url required |
| `url` | string | — | route or url required |
| `method` | string | `GET` | no |
| `threshold` | integer | `2` | no |
| `auto_explain` | boolean | `false` | no |

### `devtoolbox-provider-timeline`
Analyze service provider boot timeline and performance.

| Argument | Type | Default | Required |
|---|---|---|---|
| `slow_threshold` | integer | `50` | no |
| `include_deferred` | boolean | `false` | no |
| `show_dependencies` | boolean | `false` | no |
| `show_bindings` | boolean | `false` | no |

### `devtoolbox-commands`
Scan Laravel Artisan commands.

| Argument | Type | Default | Required |
|---|---|---|---|
| `custom_only` | boolean | `false` | no |
| `include_signatures` | boolean | `false` | no |
| `group_by_namespace` | boolean | `false` | no |

### `devtoolbox-services`
Scan Laravel service container bindings.

| Argument | Type | Default | Required |
|---|---|---|---|
| `include_singletons` | boolean | `false` | no |
| `include_aliases` | boolean | `false` | no |
| `filter_custom` | boolean | `false` | no |

### `devtoolbox-middleware`
Scan Laravel middleware and their usage.

| Argument | Type | Default | Required |
|---|---|---|---|
| `include_usage` | boolean | `false` | no |

### `devtoolbox-views`
Scan Laravel views and detect unused ones.

| Argument | Type | Default | Required |
|---|---|---|---|
| `detect_unused` | boolean | `false` | no |
| `include_components` | boolean | `false` | no |
| `view_paths` | array | — | no |

### `devtoolbox-model-usage`
Scan for usage of a specific model throughout the application.

| Argument | Type | Default | Required |
|---|---|---|---|
| `model` | string | — | **yes** |
| `scan_controllers` | boolean | `true` | no |
| `scan_views` | boolean | `true` | no |
| `scan_routes` | boolean | `true` | no |
| `scan_models` | boolean | `true` | no |
| `scan_jobs` | boolean | `true` | no |
| `scan_observers` | boolean | `true` | no |

### `devtoolbox-sql-trace` (active)
Trace SQL queries executed during route or URL execution. Executes an internal request against `route`/`url`.

| Argument | Type | Default | Required |
|---|---|---|---|
| `route` | string | — | route or url required |
| `url` | string | — | route or url required |
| `method` | string | `GET` | no |
| `parameters` | object | — | no |
| `headers` | object | — | no |

### `devtoolbox-security`
Scan Laravel application for security vulnerabilities and unprotected routes.

| Argument | Type | Default | Required |
|---|---|---|---|
| `check_unprotected_routes` | boolean | `true` | no |
| `check_csrf_protection` | boolean | `true` | no |
| `exclude_patterns` | array | — | no |
| `critical_only` | boolean | `false` | no |

### `devtoolbox-db-column-usage`
Analyze database column usage across the application codebase.

| Argument | Type | Default | Required |
|---|---|---|---|
| `tables` | array | — | no |
| `exclude_tables` | array | `["migrations", "password_resets", "password_reset_tokens", "personal_access_tokens", "failed_jobs"]` | no |
| `scan_paths` | array | — | no |
| `unused_only` | boolean | `false` | no |

### `devtoolbox-performance` (active)
Analyze memory usage, query performance, and cache efficiency. Executes an internal request when `route` is given.

| Argument | Type | Default | Required |
|---|---|---|---|
| `route` | string | — | no |
| `include_memory` | boolean | `true` | no |
| `include_queries` | boolean | `true` | no |
| `include_cache` | boolean | `true` | no |

### `devtoolbox-env-calls`
Find `env()` calls outside the config directory, which return `null` once the configuration is cached. Reads source files only.

| Argument | Type | Default | Required |
|---|---|---|---|
| `scan_paths` | array | `app`, `bootstrap`, `database`, `resources`, `routes` | no |
| `exclude_paths` | array | `[]` | no |

Paths are absolute or relative to the project root. `config/`, `bootstrap/cache`, `storage`, `vendor` and `node_modules` are always skipped. Each entry of `data.calls` gives the `file`, `line`, `key` (the variable name, or `null` when it is not a literal string) and the `code` line.

### `devtoolbox-lang-missing`
Find translation keys used in `__()`, `trans()` and `trans_choice()` calls that have no translation in one or more locales. Reads source files and loads the language files.

| Argument | Type | Default | Required |
|---|---|---|---|
| `scan_paths` | array | `app`, `resources`, `routes` | no |
| `exclude_paths` | array | `[]` | no |
| `locales` | array | every locale of the lang directory | no |
| `lang_path` | string | the application lang path | no |

Paths are absolute or relative to the project root. The lang directory, `bootstrap/cache`, `storage`, `vendor` and `node_modules` are always skipped. Each entry of `data.missing` gives the `key`, `missing_in` (the locales without a translation) and `usages` (`file` and `line` of every call). Keys built at runtime cannot be checked and are only counted in `data.summary.dynamic_calls`. See [`dev:lang:missing`](Commands-Reference#devlangmissing) for the lookup rules.

## 📤 Response format

Every tool returns its result as `structuredContent` — the same JSON envelope produced by `--format=json` on the Artisan command (`metadata` + `data`).

### Truncation

Large results are capped at `devtoolbox.mcp.max_response_bytes` (**262,144 bytes / 256 KB by default**) so they stay usable in an agent's context window. When a result is truncated, the response gets a top-level `_truncated` key:

```json
{
  "_truncated": {
    "original_items": 842,
    "kept_items": 310,
    "path": "data.routes",
    "hint": "Refine with options: group_by_middleware, include_parameters, detect_unused, filter_methods, strict_unused_detection, exclude_api_routes, security_focused"
  }
}
```

- `original_items` — how many items the untruncated collection had.
- `kept_items` — how many were kept in this response.
- `path` — where in the envelope the cut happened (e.g. `data.routes`, `data.column_usage`).
- `hint` — the tool's own options, so the agent can narrow the scan instead of asking for "everything".

Truncation slices the collection that carries the bulk of the result; every scalar value and every sibling section (like `metadata`) is left untouched.

## 🚀 Laravel Boost integration

Devtoolbox ships [Laravel Boost](https://github.com/laravel/boost) guidelines and a `devtoolbox-analysis` skill describing when to reach for each MCP tool (unprotected/unused routes, N+1 queries, model and column impact, slow service providers, and more). Both are installed automatically by:

```bash
php artisan boost:install
```

The guidelines tell the agent to prefer DevToolbox's tools over grepping the codebase for facts about the *running* application, and the skill walks through concrete recipes — for example, checking `devtoolbox-security` and `devtoolbox-middleware-usage` before a security review, or running `devtoolbox-sql-analysis` then `devtoolbox-sql-trace` on the same route to fix N+1 queries.

## 🔎 `dev:about+` MCP section

`php artisan dev:about+` now includes an **MCP** section reporting:

- `installed` — whether `laravel/mcp` is present.
- `enabled` — the resolved value of `devtoolbox.mcp.enabled`.
- `environment_allowed` — whether the current environment is in `devtoolbox.mcp.environments`.
- `start_command` — the exact command to start the server (`php artisan mcp:start devtoolbox`).

Use it to check the server's status without digging through config.

## 🐛 Troubleshooting

**The server isn't listed by my MCP client**

1. **Not installed** — confirm `laravel/mcp` is required: `composer show laravel/mcp`.
2. **Disabled** — check `DEVTOOLBOX_MCP_ENABLED` isn't set to `false` in `.env`.
3. **Wrong environment** — the server only registers in `devtoolbox.mcp.environments` (`local`, `testing` by default). Check `APP_ENV`.
4. Run `php artisan dev:about+` and look at the **MCP** section — it reports `installed`, `enabled` and `environment_allowed` directly.
5. Make sure your client's registration points at the right project directory, since `mcp:start devtoolbox` runs Artisan in the current working directory.

## 🚀 Next Steps

- [⚙️ Configuration](Configuration) - Full `mcp` config block and other options
- [📋 Commands Reference](Commands-Reference) - `dev:about+` and every Artisan equivalent
- [📖 Getting Started](Getting-Started) - Installation and first commands

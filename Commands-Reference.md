# 📋 Commands Reference

Laravel Devtoolbox provides a comprehensive set of artisan commands for analyzing and inspecting your Laravel application.

## 🔍 General Commands

### `dev:scan`

The main scanning command that can analyze multiple aspects of your application.

```bash
php artisan dev:scan [type] [--all] [--format=FORMAT] [--output=FILE]
```

**Arguments:**
- `type` - Specific scanner type (models, routes, commands, services, middleware, views)

**Options:**
- `--all` - Scan all available types
- `--format=FORMAT` - Output format (array, json, count) 
- `--output=FILE` - Save output to file

**Examples:**
```bash
# List available scanner types
php artisan dev:scan

# Scan all types
php artisan dev:scan --all

# Scan specific type
php artisan dev:scan models

# Save scan results
php artisan dev:scan routes --format=json --output=routes.json
```

**Available Scanner Types:**
- `models` - Eloquent models and relationships
- `routes` - Application routes
- `commands` - Artisan commands
- `services` - Service container bindings
- `middleware` - Middleware classes and usage
- `views` - Blade templates and views
- `model-usage` - Model usage analysis
- `sql-trace` - SQL query tracing

### `dev:about+`

Enhanced version of Laravel's `about` command with additional environment and application details.

```bash
php artisan dev:about+ [--extended] [--performance] [--security] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--extended` - Show extended information including detailed environment
- `--performance` - Include performance metrics and optimization tips
- `--security` - Include security-related information
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Basic enhanced about information
php artisan dev:about+

# Extended information with performance metrics
php artisan dev:about+ --extended --performance

# Include security analysis
php artisan dev:about+ --extended --performance --security

# Export to JSON
php artisan dev:about+ --extended --format=json --output=about.json
```

`dev:about+` also includes an **MCP** section reporting whether `laravel/mcp` is installed, whether the MCP server is enabled, and whether the current environment is allowed to register it. See [🤖 MCP Server](MCP-Server) for details.

---

## 🧠 Model Commands

### `dev:models`

Scan and list all Eloquent models in your application.

```bash
php artisan dev:models [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# List all models
php artisan dev:models

# Export models to JSON
php artisan dev:models --format=json --output=models.json
```

### `dev:model:where-used`

Find where specific models are used throughout your application.

```bash
php artisan dev:model:where-used <model> [--format=FORMAT] [--output=FILE]
```

**Arguments:**
- `model` - The model class name (e.g., App\\Models\\User or User)

**Options:**
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Find where User model is used
php artisan dev:model:where-used User

# Find with full namespace
php artisan dev:model:where-used App\\Models\\User

# Export results
php artisan dev:model:where-used User --format=json --output=user-usage.json
```

### `dev:model:graph`

Generate model relationship diagrams in Mermaid format.

```bash
php artisan dev:model:graph [--format=FORMAT] [--direction=DIRECTION] [--output=FILE]
```

**Options:**
- `--format=FORMAT` - Output format (mermaid, json)
- `--direction=DIRECTION` - Graph direction (TB, BT, LR, RL)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Generate basic relationship graph
php artisan dev:model:graph

# Generate with custom direction
php artisan dev:model:graph --direction=LR

# Save to file
php artisan dev:model:graph --format=mermaid --output=models.mmd
```

---

## 🛣️ Route Commands

### `dev:routes`

Inspect application routes with detailed information.

```bash
php artisan dev:routes [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# List all routes
php artisan dev:routes

# Export routes to JSON
php artisan dev:routes --format=json --output=routes.json
```

> Since v1.7.0, the underlying route scanner honours a `filter_methods` option (only include routes matching the given HTTP methods) — previously declared but ignored. It isn't exposed as a `dev:routes` CLI flag; use it via the `devtoolbox-routes` [MCP tool](MCP-Server#devtoolbox-routes) or `DevtoolboxManager::scan('routes', ['filter_methods' => ['GET', 'POST']])`.

### `dev:routes:unused`

Detect potentially unused routes in your application.

```bash
php artisan dev:routes:unused [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--format=FORMAT` - Output format (table, json, count)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Find unused routes
php artisan dev:routes:unused

# Get count only
php artisan dev:routes:unused --format=count

# Export results
php artisan dev:routes:unused --format=json --output=unused-routes.json
```

### `dev:routes:where`

Find routes by controller/method (reverse lookup).

```bash
php artisan dev:routes:where <controller> [--show-methods] [--include-parameters] [--format=FORMAT] [--output=FILE]
```

**Arguments:**
- `controller` - Controller name or pattern to search for

**Options:**
- `--show-methods` - Show HTTP methods for each route
- `--include-parameters` - Include route parameters
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Find routes for UserController
php artisan dev:routes:where UserController

# Find with additional details
php artisan dev:routes:where UserController --show-methods --include-parameters

# Export results
php artisan dev:routes:where UserController --format=json --output=user-routes.json
```

---

## 🗄️ Database Commands

### `dev:db:column-usage`

Analyze database column usage across the Laravel application codebase.

```bash
php artisan dev:db:column-usage [--table=TABLE] [--unused-only] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--table=TABLE` - Analyze specific table only
- `--unused-only` - Show only unused columns
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Analyze all tables
php artisan dev:db:column-usage

# Analyze specific table
php artisan dev:db:column-usage --table=users

# Find unused columns only
php artisan dev:db:column-usage --unused-only

# Export results
php artisan dev:db:column-usage --format=json --output=column-usage.json
```

> Since v1.7.0, `--unused-only` correctly returns only unused columns (tables without any unused column are omitted from the list, while the summary still covers every column). In earlier versions the option was declared but had no effect.

### `dev:sql:trace`

Trace SQL queries for specific routes.

```bash
php artisan dev:sql:trace [--route=ROUTE] [--method=METHOD] [--include-bindings] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--route=ROUTE` - Route name or URI to trace
- `--method=METHOD` - HTTP method (GET, POST, etc.)
- `--include-bindings` - Include SQL parameter bindings
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Trace default route
php artisan dev:sql:trace

# Trace specific route
php artisan dev:sql:trace --route=dashboard

# Trace with HTTP method
php artisan dev:sql:trace --route=users.store --method=POST

# Export trace results
php artisan dev:sql:trace --route=dashboard --format=json --output=sql-trace.json
```

### `dev:sql:duplicates`

Analyze SQL queries for N+1 problems, duplicates, and performance issues.

```bash
php artisan dev:sql:duplicates [--route=ROUTE] [--method=METHOD] [--threshold=THRESHOLD] [--auto-explain] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--route=ROUTE` - Route name or URI to analyze
- `--method=METHOD` - HTTP method (GET, POST, etc.)
- `--threshold=THRESHOLD` - Duplicate detection threshold (default: 2)
- `--auto-explain` - Automatically explain problematic queries
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Analyze with default settings
php artisan dev:sql:duplicates --route=users.index

# Strict N+1 detection
php artisan dev:sql:duplicates --route=users.index --threshold=1

# Auto-explain slow queries
php artisan dev:sql:duplicates --route=dashboard --auto-explain

# Export results
php artisan dev:sql:duplicates --route=users.index --format=json --output=n+1-analysis.json
```

---

## 🔒 Security Commands

### `dev:security:unprotected-routes`

Scan for routes that are not protected by authentication middleware.

```bash
php artisan dev:security:unprotected-routes [--critical-only] [--exclude-api] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--critical-only` - Show only critical unprotected routes
- `--exclude-api` - Exclude API routes from analysis
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Find all unprotected routes
php artisan dev:security:unprotected-routes

# Critical routes only
php artisan dev:security:unprotected-routes --critical-only

# Exclude API routes
php artisan dev:security:unprotected-routes --exclude-api

# Export results
php artisan dev:security:unprotected-routes --format=json --output=security-scan.json
```

### `dev:security:throttle`

Scan for sensitive routes without rate limiting. Flags login, register, password reset, verification, token and OTP routes (state-changing methods) and all `api/*` routes that have no `throttle` middleware, including throttle applied through a middleware group. Complements `dev:security:unprotected-routes`.

```bash
php artisan dev:security:throttle [--exclude=PATTERN]... [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--exclude=PATTERN` - Route patterns to exclude (repeatable)
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

The JSON result lists the routes under `data.unthrottled_routes`, each with `uri`, `methods`, `name`, `action`, `middleware`, `category` (`authentication` or `api`), `severity` and `recommendation`. The same check is available from the `security` scanner with the `check_throttle` option (off by default).

**Examples:**
```bash
php artisan dev:security:throttle
php artisan dev:security:throttle --exclude=webhooks --format=json --output=throttle.json
```

### `dev:auth:audit`

Audit route authorization. Reads the `can:` and `Authorize` middleware of each route (including those added through middleware groups) and the Eloquent models type-hinted in route parameters, then checks them with `Gate::getPolicyFor()`.

```bash
php artisan dev:auth:audit [--exclude=PATTERN]... [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--exclude=PATTERN` - Route patterns to exclude (repeatable)
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Issue types:**
- `missing_policy` - a `can:` check targets a model that has no policy
- `nonexistent_policy` - a policy is registered for the model but its class cannot be resolved
- `missing_ability` - the policy has no method for the `can:` ability and no gate is defined with that name
- `model_without_policy` - a model bound by the route has no usable policy

The JSON result lists the issues under `data.authorization_issues`, each with `uri`, `methods`, `name`, `action`, `type`, `model`, `ability`, `severity` and `recommendation`. The same check is available from the `security` scanner with the `check_authorization` option (off by default). Authorization performed inside controllers (`$this->authorize()`) is not analyzed.

**Examples:**
```bash
php artisan dev:auth:audit
php artisan dev:auth:audit --exclude=admin/horizon --format=json --output=auth-audit.json
```

### `dev:env:diff`

Compare environment configuration files.

```bash
php artisan dev:env:diff [--against=FILE] [--show-values] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--against=FILE` - File to compare against (default: .env.example)
- `--show-values` - Show actual values in comparison
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Compare with .env.example
php artisan dev:env:diff

# Compare with custom file
php artisan dev:env:diff --against=.env.production

# Show actual values
php artisan dev:env:diff --show-values

# Export comparison
php artisan dev:env:diff --format=json --output=env-diff.json
```

### `dev:config:env-calls`

Find `env()` calls outside the `config/` directory. Once `php artisan config:cache` has run, the `.env` file is no longer loaded and these calls return `null`: read the value in a config file (`'key' => env('KEY')`) and use `config('file.key')` in the code instead.

```bash
php artisan dev:config:env-calls [--path=PATH]* [--exclude=PATH]* [--fail-on-found] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--path=PATH` - File or directory to scan, absolute or relative to the project root; repeatable (default: `app`, `bootstrap`, `database`, `resources`, `routes`)
- `--exclude=PATH` - File or directory to skip; repeatable
- `--fail-on-found` - Exit with code 1 when at least one call is found (CI gate)
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

`config/`, `bootstrap/cache`, `storage`, `vendor` and `node_modules` are always skipped. PHP files are analysed with the PHP tokenizer, so method calls such as `$this->env()` or `Foo::env()`, comments and strings are ignored; Blade templates are matched line by line. Each result lists the file, line, variable name (`key`, `null` when not a literal string) and the code line.

**Examples:**
```bash
# Scan the default application directories
php artisan dev:config:env-calls

# Scan a custom directory, skipping a legacy folder
php artisan dev:config:env-calls --path=src --exclude=src/Legacy

# Fail the build when env() is used outside config/
php artisan dev:config:env-calls --fail-on-found

# Export results
php artisan dev:config:env-calls --format=json --output=env-calls.json
```

---

## 📦 Service Commands

### `dev:services`

Examine service container bindings.

```bash
php artisan dev:services [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# List all services
php artisan dev:services

# Export services
php artisan dev:services --format=json --output=services.json
```

### `dev:container:bindings`

Analyze container bindings, singletons, and dependency injection mappings.

```bash
php artisan dev:container:bindings [--show-resolved] [--show-parameters] [--group-by=GROUPING] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--show-resolved` - Attempt to resolve bindings and show details
- `--show-parameters` - Show constructor parameters for resolved classes
- `--group-by=GROUPING` - Group results by type, namespace, or singleton
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Basic container analysis
php artisan dev:container:bindings

# Detailed analysis with resolution
php artisan dev:container:bindings --show-resolved --show-parameters

# Group by singleton status
php artisan dev:container:bindings --group-by=singleton

# Export results
php artisan dev:container:bindings --format=json --output=container.json
```

### `dev:providers:timeline`

Analyze service provider boot timeline and performance.

```bash
php artisan dev:providers:timeline [--slow-threshold=THRESHOLD] [--include-deferred] [--show-dependencies] [--show-bindings] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--slow-threshold=THRESHOLD` - Threshold for slow providers in milliseconds (default: 50)
- `--include-deferred` - Include deferred service providers
- `--show-dependencies` - Show provider dependencies
- `--show-bindings` - Show services registered by each provider
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Basic provider timeline
php artisan dev:providers:timeline

# Find slow providers
php artisan dev:providers:timeline --slow-threshold=100

# Comprehensive analysis
php artisan dev:providers:timeline --include-deferred --show-dependencies --show-bindings

# Export timeline
php artisan dev:providers:timeline --format=json --output=providers.json
```

### `dev:commands`

List and analyze artisan commands.

```bash
php artisan dev:commands [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# List all commands
php artisan dev:commands

# Export commands
php artisan dev:commands --format=json --output=commands.json
```

---

## 🔧 Middleware Commands

### `dev:middleware`

Analyze middleware classes and usage.

```bash
php artisan dev:middleware [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# List all middleware
php artisan dev:middleware

# Export middleware data
php artisan dev:middleware --format=json --output=middleware.json
```

### `dev:middlewares:where-used`

Find where specific middleware is used.

```bash
php artisan dev:middlewares:where-used <middleware> [--show-routes] [--show-groups] [--format=FORMAT] [--output=FILE]
```

**Arguments:**
- `middleware` - Middleware name or alias to search for

**Options:**
- `--show-routes` - Show specific routes using this middleware
- `--show-groups` - Show route groups using this middleware
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Find usage of auth middleware
php artisan dev:middlewares:where-used auth

# Detailed analysis
php artisan dev:middlewares:where-used auth --show-routes --show-groups

# Export results
php artisan dev:middlewares:where-used auth --format=json --output=auth-usage.json
```

---

## 👁️ View Commands

### `dev:views`

Scan Blade templates and views.

```bash
php artisan dev:views [--unused-only] [--include-components] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--unused-only` - Show only unused views
- `--include-components` - Include Blade components in analysis
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# List all views
php artisan dev:views

# Find unused views
php artisan dev:views --unused-only

# Include components
php artisan dev:views --include-components

# Export view data
php artisan dev:views --format=json --output=views.json
```

---

## 🌍 Localization Commands

### `dev:lang:missing`

Find translation keys that are used in the code but have no translation in one or more locales. The command collects the keys passed to `__()`, `trans()` and `trans_choice()` (and to the `@lang` / `@choice` Blade directives), then looks each of them up in the language files of every locale.

```bash
php artisan dev:lang:missing [--path=PATH]* [--exclude=PATH]* [--locale=LOCALE]* [--lang-path=DIR] [--fail-on-missing] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--path=PATH` - File or directory to scan for translation calls, absolute or relative to the project root; repeatable (default: `app`, `resources`, `routes`)
- `--exclude=PATH` - File or directory to skip; repeatable
- `--locale=LOCALE` - Locale to check; repeatable (default: every locale found in the lang directory)
- `--lang-path=DIR` - Language directory, absolute or relative to the project root (default: the application lang path)
- `--fail-on-missing` - Exit with code 1 when at least one translation is missing (CI gate)
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**How keys are found:**
- PHP files are analysed with the PHP tokenizer, so method calls such as `$this->trans()` or `Foo::__()`, comments and strings are ignored; Blade templates are matched with a pattern (Blade comments are ignored).
- Only literal keys can be checked. Calls whose key is built at runtime (`__($key)`, `__('messages.'.$name)`, `__("messages.$name")`) are counted in `summary.dynamic_calls` and not reported.
- Namespaced package keys (`package::file.key`) are not checked; they are counted in `summary.namespaced_keys`.
- The lang directory, `bootstrap/cache`, `storage`, `vendor` and `node_modules` are always skipped.

**How translations are resolved:**
- A locale is a sub-directory of the lang directory (`lang/fr/`) or a JSON file (`lang/fr.json`); `lang/vendor` is ignored.
- Like the framework translator, a key is first looked up as a whole in `lang/{locale}.json`, then as `{group}.{item}` in `lang/{locale}/{group}.php` (nested items and sub-directories such as `admin/users.title` are supported). PHP language files are loaded the same way the framework loads them.
- The fallback locale is not taken into account: a key missing in `fr` is reported even when the application would fall back to `en` at runtime.
- When the keys of your JSON files are the source-language sentences (`__('Save')`), the source locale usually has no line for them. Use `--locale` to check only the translated locales.

The JSON result lists the keys under `data.missing`, each with `key`, `missing_in` (the locales without a translation) and `usages` (`file` and `line` of every call). `data.locales` gives the locales that were checked and `data.summary` the totals (`used_keys`, `missing_keys`, `missing_translations`, `by_locale`, `dynamic_calls`, `namespaced_keys`, `scanned_files`, `lang_path`).

**Examples:**
```bash
# Check every locale of the lang directory
php artisan dev:lang:missing

# Check only the French and German translations
php artisan dev:lang:missing --locale=fr --locale=de

# Scan a custom directory, skipping a legacy folder
php artisan dev:lang:missing --path=src --exclude=src/Legacy

# Fail the build when a used key has no translation
php artisan dev:lang:missing --fail-on-missing

# Export results
php artisan dev:lang:missing --format=json --output=lang-missing.json
```

---

## 📄 Logging Commands

### `dev:log:tail`

Monitor Laravel logs with real-time filtering and pattern matching.

```bash
php artisan dev:log:tail [--file=FILE] [--lines=LINES] [--follow] [--level=LEVEL] [--pattern=PATTERN] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--file=FILE` - Log file to monitor (default: laravel.log)
- `--lines=LINES` - Number of lines to show (default: 50)
- `--follow` - Follow log file for real-time updates
- `--level=LEVEL` - Filter by log level (error, warning, info, etc.)
- `--pattern=PATTERN` - Filter by regex pattern
- `--format=FORMAT` - Output format (table, json)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Basic log viewing
php artisan dev:log:tail

# Real-time monitoring
php artisan dev:log:tail --follow

# Filter by error level
php artisan dev:log:tail --level=error

# Custom pattern matching
php artisan dev:log:tail --pattern=\"database\"

# Monitor specific file
php artisan dev:log:tail --file=custom.log --lines=100

# Export log analysis
php artisan dev:log:tail --lines=1000 --format=json --output=log-analysis.json
```

---

## 💡 Usage Tips

### Command Chaining

Combine multiple commands for comprehensive analysis:

```bash
# Full application scan
php artisan dev:scan --all --format=json --output=full-scan.json

# Model-focused analysis
php artisan dev:models --format=json --output=models.json
php artisan dev:model:graph --format=mermaid --output=relationships.mmd

# Performance analysis
php artisan dev:sql:duplicates --route=dashboard --threshold=1
php artisan dev:providers:timeline --slow-threshold=50

# Security audit
php artisan dev:security:unprotected-routes --critical-only
php artisan dev:env:diff --against=.env.example
```

### Help and Documentation

Get help for any command:

```bash
# General help
php artisan list dev:

# Specific command help
php artisan dev:scan --help
php artisan dev:model:where-used --help
```

### Format Consistency

Use consistent formatting across your workflow:

```bash
# JSON for automation
php artisan dev:models --format=json
php artisan dev:routes --format=json

# Count for metrics
php artisan dev:routes:unused --format=count
php artisan dev:models --format=count
```

## ⚡ Performance Monitoring Commands

### `dev:performance:memory`

Analyze memory usage patterns and provide optimization recommendations.

```bash
php artisan dev:performance:memory [--detailed] [--route=ROUTE] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--detailed` - Get detailed memory breakdown
- `--route=ROUTE` - Analyze memory for a specific route
- `--format=FORMAT` - Output format (array, json, count)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Basic memory analysis
php artisan dev:performance:memory

# Detailed memory breakdown
php artisan dev:performance:memory --detailed

# Analyze specific route
php artisan dev:performance:memory --route=dashboard

# Export to JSON
php artisan dev:performance:memory --format=json --output=memory-analysis.json
```

### `dev:performance:slow-queries`

Find and analyze slow database queries with N+1 detection.

```bash
php artisan dev:performance:slow-queries [--threshold=MS] [--duplicates] [--route=ROUTE] [--limit=NUM] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--threshold=MS` - Slow query threshold in milliseconds (default: 1000)
- `--duplicates` - Include duplicate query detection (N+1 problems)
- `--route=ROUTE` - Analyze queries for specific route
- `--limit=NUM` - Limit number of results
- `--format=FORMAT` - Output format (array, json, count)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Find queries slower than 1000ms
php artisan dev:performance:slow-queries

# Custom threshold (500ms)
php artisan dev:performance:slow-queries --threshold=500

# Include N+1 detection
php artisan dev:performance:slow-queries --duplicates

# Analyze specific route
php artisan dev:performance:slow-queries --route=users.index
```

### `dev:cache:analysis`

Analyze cache configuration and performance metrics.

```bash
php artisan dev:cache:analysis [--drivers=DRIVERS] [--detailed] [--recommendations] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--drivers=DRIVERS` - Specific cache drivers to analyze (comma-separated)
- `--detailed` - Detailed analysis with metrics
- `--recommendations` - Include performance recommendations
- `--format=FORMAT` - Output format (array, json, count)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Analyze all cache drivers
php artisan dev:cache:analysis

# Analyze specific drivers
php artisan dev:cache:analysis --drivers=redis,file

# Detailed analysis with recommendations
php artisan dev:cache:analysis --detailed --recommendations
```

### `dev:queue:analysis`

Analyze queue configuration, failed jobs, and performance patterns.

```bash
php artisan dev:queue:analysis [--failed-jobs] [--slow-jobs] [--queue=NAME] [--format=FORMAT] [--output=FILE]
```

**Options:**
- `--failed-jobs` - Focus on failed job analysis
- `--slow-jobs` - Analyze slow job patterns
- `--queue=NAME` - Analyze specific queue
- `--format=FORMAT` - Output format (array, json, count)
- `--output=FILE` - Save output to file

**Examples:**
```bash
# Analyze queue configuration and status
php artisan dev:queue:analysis

# Focus on failed jobs
php artisan dev:queue:analysis --failed-jobs

# Analyze slow jobs
php artisan dev:queue:analysis --slow-jobs

# Analyze specific queue
php artisan dev:queue:analysis --queue=emails
```

## 🚀 Next Steps

- [💡 Examples](Examples) - Practical usage examples
- [📊 Export & Automation](Export-Automation) - Export formats, scheduled reports and CI automation
- [⚡ Performance Tips](Performance-Monitoring) - Optimization and best practices

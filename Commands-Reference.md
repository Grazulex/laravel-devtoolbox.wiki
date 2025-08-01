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

### `dev:routes:where` (NEW!)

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

### `dev:sql:duplicates` (NEW!)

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

### `dev:container:bindings` (NEW!)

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

### `dev:providers:timeline` (NEW!)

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

### `dev:middlewares:where-used` (NEW!)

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

## 📄 Logging Commands

### `dev:log:tail` (NEW!)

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

## 🚀 Next Steps

- [💡 Examples](Examples) - Practical usage examples
- [🔧 Advanced Usage](Advanced-Usage) - Advanced patterns and techniques
- [📊 Export & Automation](Export-Automation) - CI/CD integration
- [⚡ Performance Tips](Performance-Tips) - Optimization and best practices

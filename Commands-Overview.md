# 🎓 Commands Overview

An introduction to all available Laravel Devtoolbox commands, organized by category and use case.

## 🔍 Command Categories

Laravel Devtoolbox provides commands organized into logical categories to help you analyze different aspects of your Laravel application.

### 🔍 General Analysis
Commands for overall application scanning and health checks:

- **`dev:scan`** - Swiss Army knife for application analysis
- **`dev:about+`** - Enhanced application overview with performance metrics

### 🧠 Model Analysis
Commands for analyzing Eloquent models and their relationships:

- **`dev:models`** - List and analyze all models
- **`dev:model:where-used`** - Find where specific models are used
- **`dev:model:graph`** - Generate visual relationship diagrams

### 🛣️ Route Analysis
Commands for inspecting and optimizing application routes:

- **`dev:routes`** - Comprehensive route inspection
- **`dev:routes:unused`** - Detect potentially unused routes
- **`dev:routes:where`** - Find routes by controller (reverse lookup)

### 🗄️ Database Analysis
Commands for database optimization and query analysis:

- **`dev:db:column-usage`** - Analyze database column usage
- **`dev:sql:trace`** - Trace SQL queries for specific routes
- **`dev:sql:duplicates`** - Detect N+1 problems and duplicate queries

### 🔒 Security Analysis
Commands for security auditing and compliance:

- **`dev:security:unprotected-routes`** - Find unprotected routes
- **`dev:security:throttle`** - Find sensitive routes without rate limiting
- **`dev:auth:audit`** - Find `can:` routes and route models with missing policies
- **`dev:env:diff`** - Compare environment configurations
- **`dev:config:env-calls`** - Find `env()` calls outside `config/` that return `null` once the config is cached

### 📦 Service Analysis
Commands for analyzing service containers and providers:

- **`dev:services`** - Examine service container bindings
- **`dev:container:bindings`** - Detailed container analysis
- **`dev:providers:timeline`** - Service provider performance analysis

### ⚡ Performance Monitoring
Commands for real-time performance analysis and optimization:

- **`dev:performance:memory`** - Analyze memory usage patterns
- **`dev:performance:slow-queries`** - Detect slow database queries
- **`dev:cache:analysis`** - Cache configuration and performance analysis
- **`dev:queue:analysis`** - Queue performance and failed job analysis

### 🔧 System Analysis
Commands for system-level analysis and monitoring:

- **`dev:commands`** - List and analyze artisan commands
- **`dev:middleware`** - Analyze middleware classes
- **`dev:middlewares:where-used`** - Find middleware usage
- **`dev:views`** - Scan Blade templates and views
- **`dev:lang:missing`** - Find translation keys used in the code without a translation in every locale
- **`dev:log:tail`** - Real-time log monitoring

## 🚀 Getting Started with Commands

### Your First Commands

Start with these essential commands to get familiar with Laravel Devtoolbox:

```bash
# 1. Get an enhanced overview of your application
php artisan dev:about+ --extended --performance

# 2. Perform a comprehensive scan
php artisan dev:scan --all

# 3. List all your models
php artisan dev:models

# 4. Check for unused routes
php artisan dev:routes:unused

# 5. Find unprotected routes
php artisan dev:security:unprotected-routes
```

### Understanding Command Patterns

Laravel Devtoolbox commands follow consistent patterns:

#### Basic Usage Pattern
```bash
php artisan dev:[category]:[action] [arguments] [options]
```

#### Common Options
Most commands support these standard options:

- `--format=FORMAT` - Output format (array, json, count, mermaid)
- `--output=FILE` - Save output to file
- `--help` - Show detailed help for the command

#### Examples
```bash
# Basic usage
php artisan dev:models

# With custom format
php artisan dev:models --format=json

# Save to file
php artisan dev:models --format=json --output=models.json

# Get help
php artisan dev:models --help
```

## 📊 Commands by Use Case

### Daily Development Workflow

**Morning Health Check:**
```bash
php artisan dev:about+ --extended --performance
php artisan dev:scan --all --format=count
```

**Code Quality Check:**
```bash
php artisan dev:routes:unused
php artisan dev:security:unprotected-routes
php artisan dev:sql:duplicates --route=dashboard
```

**Documentation Generation:**
```bash
php artisan dev:models --format=json --output=docs/models.json
php artisan dev:model:graph --format=mermaid --output=docs/relationships.mmd
```

### Performance Analysis

**Database Performance:**
```bash
php artisan dev:sql:trace --route=users.index
php artisan dev:sql:duplicates --route=users.index --threshold=1
php artisan dev:db:column-usage --unused-only
```

**Application Performance:**
```bash
php artisan dev:providers:timeline --slow-threshold=50
php artisan dev:container:bindings --show-resolved
```

### Security Auditing

**Security Scan:**
```bash
php artisan dev:security:unprotected-routes --critical-only
php artisan dev:env:diff --against=.env.example
```

**Route Security:**
```bash
php artisan dev:routes --format=json | jq '.data[] | select(.middleware | contains([\"auth\"]) | not)'
```

### Code Architecture Analysis

**Model Analysis:**
```bash
php artisan dev:models
php artisan dev:model:where-used App\\Models\\User
php artisan dev:model:graph --direction=LR
```

**Route Analysis:**
```bash
php artisan dev:routes
php artisan dev:routes:where UserController
php artisan dev:middlewares:where-used auth
```

**Service Analysis:**
```bash
php artisan dev:services
php artisan dev:container:bindings --group-by=singleton
php artisan dev:providers:timeline --include-deferred
```

## 🎯 Command Selection Guide

### Choose Commands by Goal

#### \"I want to understand my application structure\"
- `dev:about+ --extended`
- `dev:scan --all`
- `dev:models`
- `dev:routes`

#### \"I want to optimize performance\"
- `dev:sql:duplicates --route=critical-route`
- `dev:providers:timeline --slow-threshold=50`
- `dev:db:column-usage --unused-only`
- `dev:log:tail --level=error`

#### \"I want to improve security\"
- `dev:security:unprotected-routes`
- `dev:env:diff`
- `dev:routes --format=json` (then filter for auth)

#### \"I want to clean up my code\"
- `dev:routes:unused`
- `dev:db:column-usage --unused-only`
- `dev:views --unused-only`
- `dev:lang:missing`

#### \"I want to generate documentation\"
- `dev:model:graph --format=mermaid`
- `dev:models --format=json`
- `dev:routes --format=json`

### Choose Commands by Experience Level

#### Beginner-Friendly Commands
Start with these safe, read-only commands:

- `dev:about+` - Get application overview
- `dev:models` - List models
- `dev:routes` - List routes
- `dev:scan models` - Scan specific component

#### Intermediate Commands
Once comfortable, try these analytical commands:

- `dev:routes:unused` - Find optimization opportunities
- `dev:sql:trace` - Analyze database queries
- `dev:security:unprotected-routes` - Security analysis
- `dev:model:where-used` - Code usage analysis

#### Advanced Commands
For power users and complex analysis:

- `dev:sql:duplicates` - N+1 problem detection
- `dev:container:bindings --show-resolved` - Deep container analysis
- `dev:providers:timeline` - Performance profiling
- `dev:log:tail --follow` - Real-time monitoring

## 🔄 Command Workflows

### Complete Application Analysis Workflow

```bash
#!/bin/bash
# complete-analysis.sh

echo \"🔍 Starting Complete Application Analysis\"

# 1. Application Overview
echo \"📊 Application Overview:\"
php artisan dev:about+ --extended --performance --security

# 2. Structure Analysis
echo \"🏗️ Structure Analysis:\"
php artisan dev:scan --all --format=count

# 3. Model Analysis
echo \"🧠 Model Analysis:\"
php artisan dev:models --format=count
php artisan dev:model:graph --format=mermaid --output=analysis/models.mmd

# 4. Route Analysis
echo \"🛣️ Route Analysis:\"
php artisan dev:routes --format=count
UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count | jq '.count')
echo \"Unused routes found: $UNUSED_ROUTES\"

# 5. Security Analysis
echo \"🔒 Security Analysis:\"
UNPROTECTED=$(php artisan dev:security:unprotected-routes --format=count | jq '.count')
echo \"Unprotected routes: $UNPROTECTED\"

# 6. Performance Analysis
echo \"⚡ Performance Analysis:\"
php artisan dev:providers:timeline --slow-threshold=50 --format=count
php artisan dev:sql:duplicates --route=dashboard --threshold=2

echo \"✅ Analysis complete!\"
```

### Daily Monitoring Workflow

```bash
#!/bin/bash
# daily-monitor.sh

echo \"📅 Daily Laravel Devtoolbox Monitor\"

# Health metrics
UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count | jq '.count')
UNPROTECTED_ROUTES=$(php artisan dev:security:unprotected-routes --format=count | jq '.count')
SLOW_PROVIDERS=$(php artisan dev:providers:timeline --slow-threshold=100 --format=count | jq '.slow_count // 0')

echo \"📊 Daily Metrics:\"
echo \"  Unused routes: $UNUSED_ROUTES\"
echo \"  Unprotected routes: $UNPROTECTED_ROUTES\"
echo \"  Slow providers: $SLOW_PROVIDERS\"

# Quality gates
if [ $UNUSED_ROUTES -gt 10 ]; then echo \"⚠️ Too many unused routes\"; fi
if [ $UNPROTECTED_ROUTES -gt 5 ]; then echo \"⚠️ Security concern: unprotected routes\"; fi
if [ $SLOW_PROVIDERS -gt 3 ]; then echo \"⚠️ Performance concern: slow providers\"; fi

echo \"✅ Daily monitoring complete\"
```

## 💡 Pro Tips

### Command Efficiency

1. **Use `--format=count`** for quick metrics
2. **Combine with `jq`** for JSON processing
3. **Save outputs** for comparison over time
4. **Use `--help`** to discover all options

### Command Combinations

```bash
# Find models with most relationships
php artisan dev:models --format=json | jq '.data[] | {model: .class, relationships: (.relationships | length)} | select(.relationships > 5)'

# Find controllers with most routes
php artisan dev:routes --format=json | jq '.data | group_by(.controller) | map({controller: .[0].controller, routes: length}) | sort_by(.routes) | reverse'

# Analyze middleware distribution
php artisan dev:routes --format=json | jq '.data | group_by(.middleware[]) | map({middleware: .[0].middleware[], usage: length})'
```

### Automation Tips

1. **Create shell aliases** for frequently used commands
2. **Use environment variables** for configuration
3. **Set up cron jobs** for regular monitoring
4. **Integrate with CI/CD** for quality gates

## 🚀 Next Steps

Ready to dive deeper? Explore these detailed guides:

- **[📋 Commands Reference](Commands-Reference)** - Complete command documentation
- **[💡 Examples](Examples)** - Practical usage examples
- **[📊 Output Formats](Output-Formats)** - Export formats and data processing
- **[📊 Export & Automation](Export-Automation)** - Advanced patterns and techniques

Or jump directly to specific command categories:

- **[🔍 Scanning Commands](Commands-Reference#-general-commands)** - Application analysis
- **[🧠 Model Commands](Commands-Reference#-model-commands)** - Model analysis
- **[🛣️ Route Commands](Commands-Reference#-route-commands)** - Route inspection
- **[🗄️ Database Commands](Commands-Reference#-database-commands)** - Database optimization
- **[🔒 Security Commands](Commands-Reference#-security-commands)** - Security auditing
- **[📦 Service Commands](Commands-Reference#-service-commands)** - Service analysis

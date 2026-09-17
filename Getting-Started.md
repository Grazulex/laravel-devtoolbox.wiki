# 📖 Getting Started

This guide will help you get up and running with Laravel Devtoolbox quickly.

## 📦 Installation

Install via Composer as a development dependency:

```bash
composer require --dev grazulex/laravel-devtoolbox
```

**Requirements:**
- PHP 8.3+
- Laravel 12.x | 13.x (v1.6+; use v1.5.x for Laravel 11)

## 🎯 First Steps

After installation, familiarize yourself with the available commands:

```bash
# List all Laravel Devtoolbox commands
php artisan list dev:

# Get help for any specific command
php artisan dev:scan --help

# Enhanced application overview (NEW!)
php artisan dev:about+ --extended --performance
```

## 🚀 Quick Start Examples

### 1. Application Health Check

Get a comprehensive overview of your application:

```bash
# Basic health check
php artisan dev:scan --all

# Enhanced application overview
php artisan dev:about+ --extended --performance --security
```

### 2. Model Analysis

Analyze your Eloquent models and their usage:

```bash
# List all models
php artisan dev:models

# Find where a specific model is used
php artisan dev:model:where-used App\Models\User

# Generate a relationship graph
php artisan dev:model:graph --format=mermaid --output=models.mmd
```

### 3. Route Inspection

Inspect and analyze your application routes:

```bash
# List all routes
php artisan dev:routes

# Find unused routes
php artisan dev:routes:unused

# Find routes by controller (reverse lookup)
php artisan dev:routes:where UserController
```

### 4. Database Analysis

Analyze your database usage and queries:

```bash
# Analyze database column usage
php artisan dev:db:column-usage --unused-only

# Trace SQL queries for a specific route
php artisan dev:sql:trace --route=dashboard

# Analyze SQL queries for N+1 problems
php artisan dev:sql:duplicates --route=users.index --threshold=3
```

## 🔧 Basic Usage Patterns

### General Scanning

The `dev:scan` command is your Swiss Army knife for application analysis:

```bash
# Scan all available types
php artisan dev:scan --all

# Scan a specific type
php artisan dev:scan models
php artisan dev:scan routes  
php artisan dev:scan services

# List available scanner types
php artisan dev:scan
```

### Export and Save Results

All commands support multiple output formats:

```bash
# Export to JSON
php artisan dev:models --format=json --output=models.json

# Generate Mermaid diagram
php artisan dev:model:graph --format=mermaid --output=relationships.mmd

# Save comprehensive scan
php artisan dev:scan --all --format=json --output=app-analysis.json
```

## 📊 Output Formats

Laravel Devtoolbox supports multiple output formats:

| Format | Usage | Best For |
|--------|-------|----------|
| **Array/Table** | `--format=array` (default) | Interactive development |
| **JSON** | `--format=json` | Automation, CI/CD |
| **Count** | `--format=count` | Quick metrics |
| **Mermaid** | `--format=mermaid` | Documentation, diagrams |

## 🎯 Common Workflows

### Daily Development

```bash
# Morning health check
php artisan dev:scan --all --format=count

# Review potential issues
php artisan dev:routes:unused
php artisan dev:security:unprotected-routes
```

### Code Review Preparation

```bash
# Generate documentation
php artisan dev:models --format=json --output=docs/models.json
php artisan dev:routes --format=json --output=docs/routes.json
php artisan dev:model:graph --format=mermaid --output=docs/relationships.mmd
```

### Performance Analysis

```bash
# Monitor SQL queries
php artisan dev:sql:trace --route=dashboard
php artisan dev:sql:duplicates --route=users.index

# Analyze service providers
php artisan dev:providers:timeline --slow-threshold=100
```

## 🔒 Security Checks

```bash
# Find unprotected routes
php artisan dev:security:unprotected-routes --critical-only

# Environment configuration audit
php artisan dev:env:diff --against=.env.example
```

## 📱 Real-time Monitoring

```bash
# Monitor logs in real-time
php artisan dev:log:tail --follow --level=error

# Watch for specific patterns
php artisan dev:log:tail --follow --pattern="SQL"
```

## ⚙️ Configuration

Publish the configuration file to customize behavior:

```bash
php artisan vendor:publish --tag=devtoolbox-config
```

This creates `config/devtoolbox.php` where you can customize:
- Default output formats
- Scanner-specific options  
- Performance settings
- Export configurations

## 🚀 Next Steps

Now that you have Laravel Devtoolbox installed and running:

1. **Explore Commands** - Check out the [Commands Reference](Commands-Reference) for detailed documentation
2. **Try Examples** - Review the [Examples Collection](Examples) for practical use cases
3. **Learn Advanced Features** - Dive into [Advanced Usage](Advanced-Usage) for power user features
4. **Set Up Automation** - Configure [Export & Automation](Export-Automation) for CI/CD integration

## 💡 Pro Tips

- Use `--help` with any command to see all available options
- Combine multiple formats: run with `--format=json` for automation and `--format=array` for development
- Set up aliases for frequently used commands
- Use the `--output` option to save results for later analysis
- Start with `dev:scan --all` to get an overview of your application

Ready to explore more? Check out our [Commands Overview](Commands-Overview) or dive into specific [Command Categories](Commands-Reference)!

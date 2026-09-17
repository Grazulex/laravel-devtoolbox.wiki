# 🔧 Installation

Complete installation guide for Laravel Devtoolbox.

## 📋 Requirements

Before installing Laravel Devtoolbox, ensure your system meets these requirements:

- **PHP**: 8.3 or higher
- **Laravel**: 12.x or 13.x (v1.6+; use v1.5.x for Laravel 11)
- **Composer**: Latest version recommended

## 📦 Installation Methods

### Method 1: Composer (Recommended)

Install as a development dependency using Composer:

```bash
composer require --dev grazulex/laravel-devtoolbox
```

### Method 2: Global Installation

For use across multiple projects:

```bash
composer global require grazulex/laravel-devtoolbox
```

## ✅ Verify Installation

After installation, verify that Laravel Devtoolbox is properly installed:

```bash
# List all available dev: commands
php artisan list dev:

# Check version and basic info
php artisan dev:about+
```

You should see a list of available commands starting with `dev:`.

## ⚙️ Initial Configuration

### Publish Configuration File

While not required, you can publish the configuration file for customization:

```bash
php artisan vendor:publish --tag=devtoolbox-config
```

This creates `config/devtoolbox.php` with default settings.

### Basic Configuration

The default configuration works for most use cases, but you can customize:

```php
<?php

return [
    /*
    |--------------------------------------------------------------------------
    | Default Output Format
    |--------------------------------------------------------------------------
    |
    | The default format for command output when none is specified.
    | Supported: "array", "json", "count", "mermaid"
    |
    */
    'default_format' => 'array',

    /*
    |--------------------------------------------------------------------------
    | Performance Settings
    |--------------------------------------------------------------------------
    |
    | Configure performance-related settings for analysis commands.
    |
    */
    'performance' => [
        'memory_limit' => '512M',
        'time_limit' => 300,
    ],

    /*
    |--------------------------------------------------------------------------
    | Scanner Options
    |--------------------------------------------------------------------------
    |
    | Configuration for specific scanner types.
    |
    */
    'scanners' => [
        'models' => [
            'include_relationships' => true,
            'analyze_usage' => true,
        ],
        'routes' => [
            'check_controllers' => true,
            'analyze_middleware' => true,
        ],
    ],
];
```

## 🧪 Test Installation

Run a few commands to ensure everything works correctly:

```bash
# Basic scan
php artisan dev:scan models

# Test with different formats
php artisan dev:models --format=json
php artisan dev:models --format=count

# Test export functionality
php artisan dev:models --format=json --output=test-models.json
```

## 🔧 Environment-Specific Setup

### Development Environment

For development, the standard installation is perfect:

```bash
composer require --dev grazulex/laravel-devtoolbox
```

### Production Environment

**Important**: Laravel Devtoolbox is designed for development and should **not** be used in production. The `--dev` flag ensures it's only installed in development environments.

### CI/CD Environment

For CI/CD pipelines, install with development dependencies:

```bash
# In your CI/CD script
composer install --dev
php artisan dev:scan --all --format=json --output=analysis.json
```

## 🐛 Troubleshooting Installation

### Common Issues

#### Command Not Found

If `php artisan list dev:` shows no commands:

1. **Check Laravel Version**:
   ```bash
   php artisan --version
   ```
   Ensure you're running Laravel 12.x or 13.x (v1.6+)

2. **Clear Artisan Cache**:
   ```bash
   php artisan clear-compiled
   php artisan config:clear
   ```

3. **Re-run Composer**:
   ```bash
   composer dump-autoload
   ```

#### Memory Limit Issues

If you encounter memory limit errors:

1. **Increase PHP Memory Limit**:
   ```bash
   php -d memory_limit=512M artisan dev:scan --all
   ```

2. **Configure in devtoolbox.php**:
   ```php
   'performance' => [
       'memory_limit' => '1G',
   ],
   ```

#### Permission Issues

If you get permission errors:

```bash
# Fix storage permissions
chmod -R 775 storage/
chmod -R 775 bootstrap/cache/
```

## 🔄 Updating

### Update to Latest Version

```bash
composer update grazulex/laravel-devtoolbox
```

### Check for Updates

```bash
composer show grazulex/laravel-devtoolbox
```

### Version Compatibility

| Laravel Devtoolbox | PHP Version | Laravel Version | Status |
|-------------------|-------------|-----------------|---------|
| 1.6+              | 8.3+        | 12.x \| 13.x   | ✅ Active |
| 1.0 - 1.5         | 8.3+        | 11.x \| 12.x   | ⚠️ Maintenance only |

> Since v1.6.0 this package supports Laravel 12 and Laravel 13. Laravel 11 (end of life) is no longer supported; use v1.5.x if you are still on Laravel 11.

## 🚀 Post-Installation Steps

After successful installation:

1. **Read the Documentation**: Start with [Getting Started](Getting-Started)
2. **Try Examples**: Check out [Examples Collection](Examples)
3. **Explore Commands**: Review [Commands Reference](Commands-Reference)
4. **Configure as Needed**: Customize [Configuration](Configuration)

## 💡 Installation Tips

- Always install as a dev dependency (`--dev` flag)
- Use the latest PHP version for best performance
- Consider global installation if working with multiple Laravel projects
- Publish config file only if you need customization
- Test installation with basic commands before proceeding

## 📚 What's Next?

- [📖 Getting Started](Getting-Started) - Learn basic usage
- [🎓 Commands Overview](Commands-Overview) - Explore available commands
- [💡 Examples](Examples) - See practical examples
- [⚙️ Configuration](Configuration) - Customize behavior
- [🤖 MCP Server](MCP-Server) - Expose scanners as tools for AI coding agents

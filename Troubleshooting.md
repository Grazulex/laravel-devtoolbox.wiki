# 🐛 Troubleshooting

Common problems and where their fixes live in this wiki.

## Installation and requirements

- Package not discovered, commands missing, or version conflicts → [Troubleshooting Installation](Installation#-troubleshooting-installation).
- Requirements: PHP 8.3+ and Laravel 12.x | 13.x since v1.6 (Laravel 11 users stay on v1.5.x) → [Installation](Installation).

## Configuration

- A scanner ignores your paths, excludes or output settings → [Configuration troubleshooting](Configuration#-troubleshooting).
- Publish the config file if you have not yet: `php artisan vendor:publish --tag=devtoolbox-config`.

## Commands

- A command returns nothing or an unexpected format: run it with `--format=json` and `-v` to see what the scanner collected → [Commands Reference](Commands-Reference).
- `dev:routes:unused` flags routes you know are used: detection is heuristic; see the options in [Route Commands](Commands-Reference#-route-commands).
- `dev:sql:trace` and `dev:sql:duplicates` need a resolvable route or URL and a working database connection; they execute the request → [Database Commands](Commands-Reference#-database-commands).

## MCP server

- The `devtoolbox` server is not listed by your agent, tools answer "disabled in this environment", or arguments are rejected → [MCP Server troubleshooting](MCP-Server#-troubleshooting).
- Quick status check: `php artisan dev:about+` (section **MCP**).

## Still stuck?

Open an issue with the command, the output of `php artisan dev:about+ --format=json` and your Laravel/PHP versions: https://github.com/Grazulex/laravel-devtoolbox/issues

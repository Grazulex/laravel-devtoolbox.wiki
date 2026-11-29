# 📋 Complete Index

Complete documentation index for Laravel Devtoolbox wiki.

## 🏠 Main Pages

### Getting Started
- [🏠 Home](Home) - Main wiki homepage with overview and navigation
- [📖 Getting Started](Getting-Started) - Installation and basic usage guide
- [🔧 Installation](Installation) - Detailed installation instructions
- [⚙️ Configuration](Configuration) - Configuration options and customization
- [🤖 MCP Server](MCP-Server) - Expose scanners as tools for AI coding agents

### Core Documentation
- [📋 Commands Reference](Commands-Reference) - Complete command documentation
- [📊 Output Formats](Output-Formats) - Available export formats and options
- [💡 Examples](Examples) - Practical usage examples and workflows
- [📊 Export & Automation](Export-Automation) - Export formats, scheduled reports and CI automation

### Command Categories
- [🎓 Commands Overview](Commands-Overview) - Introduction to all available commands
- [🔍 Scanning Commands](Commands-Reference#-general-commands) - Application analysis and scanning
- [🧠 Model Commands](Commands-Reference#-model-commands) - Eloquent model analysis
- [🛣️ Route Commands](Commands-Reference#-route-commands) - Route inspection and analysis
- [🗄️ Database Commands](Commands-Reference#-database-commands) - Database and SQL analysis
- [🔒 Security Commands](Commands-Reference#-security-commands) - Security scanning and auditing
- [📦 Service Commands](Commands-Reference#-service-commands) - Service container analysis

### Advanced Topics
- [📊 Export & Automation](Export-Automation) - Export formats and CI/CD integration
- [⚡ Performance Monitoring](Performance-Monitoring) - Performance analysis and optimization
- [🐛 Troubleshooting](Troubleshooting) - Common issues and solutions

## 📚 Documentation Categories

### 🎯 For Beginners
Perfect for getting started with Laravel Devtoolbox:

1. **[🏠 Home](Home)** - Start here for an overview
2. **[📖 Getting Started](Getting-Started)** - Installation and first steps
3. **[🎓 Commands Overview](Commands-Overview)** - Learn available commands
4. **[💡 Examples](Examples)** - See practical examples
5. **[🔧 Installation](Installation)** - Detailed setup guide

### 📖 Core Documentation
Essential guides for using Laravel Devtoolbox effectively:

1. **[📋 Commands Reference](Commands-Reference)** - Complete command documentation
2. **[⚙️ Configuration](Configuration)** - Configuration options
3. **[📊 Output Formats](Output-Formats)** - Export formats and data structures
4. **[📊 Export & Automation](Export-Automation)** - Advanced patterns

### 🔧 Command Categories
Organized by functionality:

#### Analysis Commands
- **[🔍 Scanning Commands](Commands-Reference#-general-commands)** - General application scanning
- **[🧠 Model Commands](Commands-Reference#-model-commands)** - Eloquent model analysis
- **[🛣️ Route Commands](Commands-Reference#-route-commands)** - Route inspection
- **[🗄️ Database Commands](Commands-Reference#-database-commands)** - Database analysis
- **[📦 Service Commands](Commands-Reference#-service-commands)** - Service container analysis

#### Security & Quality
- **[🔒 Security Commands](Commands-Reference#-security-commands)** - Security auditing
- **[⚡ Performance Monitoring](Performance-Monitoring)** - Performance analysis and monitoring
- **[🐛 Troubleshooting](Troubleshooting)** - Problem solving

### 🎨 Specialized Topics
For specific use cases and advanced scenarios:

1. **[📊 Export & Automation](Export-Automation)** - CI/CD and automation

## 🔍 Quick Reference by Topic

### Installation & Setup
- [🔧 Installation](Installation) - Complete installation guide
- [⚙️ Configuration](Configuration) - Configuration options and environment setup
- [📖 Getting Started](Getting-Started) - First steps and basic usage
- [🤖 MCP Server](MCP-Server) - AI agent tools (Claude Code, Cursor, generic `.mcp.json`)

### Commands by Category

#### General & Overview
- [📋 Commands Reference](Commands-Reference#general-commands) - `dev:scan`, `dev:about+`
- [🔍 Scanning Commands](Commands-Reference#-general-commands) - Application-wide analysis
- [🎓 Commands Overview](Commands-Overview) - Introduction to all commands

#### Models & Relationships
- [🧠 Model Commands](Commands-Reference#-model-commands) - `dev:models`, `dev:model:where-used`, `dev:model:graph`
- [📋 Commands Reference](Commands-Reference#model-commands) - Detailed model command reference

#### Routes & Controllers
- [🛣️ Route Commands](Commands-Reference#-route-commands) - `dev:routes`, `dev:routes:unused`, `dev:routes:where`
- [📋 Commands Reference](Commands-Reference#route-commands) - Detailed route command reference

#### Database & Performance
- [🗄️ Database Commands](Commands-Reference#-database-commands) - `dev:db:column-usage`, `dev:sql:trace`, `dev:sql:duplicates`
- [📋 Commands Reference](Commands-Reference#database-commands) - Detailed database command reference
- [⚡ Performance Monitoring](Performance-Monitoring) - `dev:performance:memory`, `dev:performance:slow-queries`, `dev:cache:analysis`, `dev:queue:analysis`

#### Security & Environment
- [🔒 Security Commands](Commands-Reference#-security-commands) - `dev:security:unprotected-routes`, `dev:env:diff`, `dev:config:env-calls`
- [📋 Commands Reference](Commands-Reference#security-commands) - Detailed security command reference

#### Services & Container
- [📦 Service Commands](Commands-Reference#-service-commands) - `dev:services`, `dev:container:bindings`, `dev:providers:timeline`
- [📋 Commands Reference](Commands-Reference#service-commands) - Detailed service command reference

### Output & Integration
- [📊 Output Formats](Output-Formats) - JSON, Mermaid, Count, Array formats
- [📊 Export & Automation](Export-Automation) - CI/CD integration and automation
- [💡 Examples](Examples) - Practical usage examples and workflows

### Advanced Features
- [⚡ Performance Tips](Performance-Monitoring) - Optimization and best practices
- [🐛 Troubleshooting](Troubleshooting) - Common issues and solutions

## 📊 Command Quick Reference

### Most Used Commands
| Command | Page | Description |
|---------|------|-------------|
| `dev:scan --all` | [Commands Reference](Commands-Reference#devscan) | Comprehensive application scan |
| `dev:about+` | [Commands Reference](Commands-Reference#devabout) | Enhanced application overview |
| `dev:models` | [Model Commands](Commands-Reference#-model-commands) | List all Eloquent models |
| `dev:routes:unused` | [Route Commands](Commands-Reference#-route-commands) | Find unused routes |
| `dev:sql:duplicates` | [Database Commands](Commands-Reference#-database-commands) | Analyze N+1 problems |
| `dev:security:unprotected-routes` | [Security Commands](Commands-Reference#-security-commands) | Find unprotected routes |
| `dev:security:throttle` | [Security Commands](Commands-Reference#-security-commands) | Find sensitive routes without rate limiting |
| `dev:auth:audit` | [Security Commands](Commands-Reference#-security-commands) | Find missing policies on authorized routes |

### New Commands (Latest Features)
| Command | Page | Description |
|---------|------|-------------|
| `dev:routes:where` | [Route Commands](Commands-Reference#-route-commands) | Find routes by controller |
| `dev:container:bindings` | [Service Commands](Commands-Reference#-service-commands) | Analyze container bindings |
| `dev:providers:timeline` | [Service Commands](Commands-Reference#-service-commands) | Service provider performance |
| `dev:sql:duplicates` | [Database Commands](Commands-Reference#-database-commands) | N+1 query analysis |
| `dev:log:tail` | [Commands Reference](Commands-Reference#devlogtail) | Real-time log monitoring |
| `dev:middlewares:where-used` | [Commands Reference](Commands-Reference#devmiddlewareswhere-used) | Find middleware usage |
| `dev:lang:missing` | [Commands Reference](Commands-Reference#devlangmissing) | Find used translation keys missing in a locale |

### By Output Format
| Format | Commands | Best For |
|--------|----------|----------|
| **Array/Table** | Most commands | Interactive development |
| **JSON** | All commands | Automation, CI/CD |
| **Count** | Scanning commands | Quick metrics |
| **Mermaid** | `dev:model:graph` | Visual documentation |

## 🎓 Learning Paths by Experience Level

### 👶 Beginner Path
1. [🏠 Home](Home) - Overview and introduction
2. [📖 Getting Started](Getting-Started) - Basic installation and usage
3. [💡 Examples](Examples) - Simple examples to try
4. [🎓 Commands Overview](Commands-Overview) - Learn available commands

### 👨‍💻 Intermediate Path
1. [📋 Commands Reference](Commands-Reference) - Master all commands
2. [📊 Output Formats](Output-Formats) - Use different export formats
3. [⚙️ Configuration](Configuration) - Customize behavior
4. [🔍 Scanning Commands](Commands-Reference#-general-commands) - Advanced scanning

### 🚀 Advanced Path
1. [📊 Export & Automation](Export-Automation) - Automated analysis pipelines
3. [⚡ Performance Tips](Performance-Monitoring) - Optimization techniques
4. [🐛 Troubleshooting](Troubleshooting) - Handle complex scenarios

## 🔗 External Links

### Related Resources
- **Main Repository** - Laravel Devtoolbox source code
- **Packagist** - Package installation page
- **Laravel Documentation** - Official Laravel docs
- **Mermaid Documentation** - For diagram generation

### Community
- **Issues** - Report bugs and request features
- **Discussions** - Community questions and tips
- **Contributing** - How to contribute to the project

## 🆕 Latest Updates

### Recent Additions
- [🤖 MCP Server](MCP-Server) - Expose every scanner as a tool for AI coding agents (v1.7.0)
- Laravel 12/13 support, PHP 8.3+ required (v1.6.0)
- Enhanced `dev:about+` command with performance and security analysis
- New `dev:routes:where` command for reverse route lookup
- Container analysis with `dev:container:bindings`
- Service provider performance analysis with `dev:providers:timeline`
- Real-time log monitoring with `dev:log:tail`
- N+1 query detection with `dev:sql:duplicates`
- Middleware usage analysis with `dev:middlewares:where-used`

### Enhanced Features
- Improved JSON output formats across all commands
- Better performance analysis and metrics
- Enhanced security scanning capabilities
- More comprehensive CI/CD integration examples
- Advanced automation and monitoring scripts

## 📝 Page Status

### Complete Pages ✅
- [🏠 Home](Home)
- [📖 Getting Started](Getting-Started)
- [🔧 Installation](Installation)
- [⚙️ Configuration](Configuration)
- [📊 Output Formats](Output-Formats)
- [📋 Commands Reference](Commands-Reference)
- [💡 Examples](Examples)
- [⚡ Performance Monitoring](Performance-Monitoring)
- [📋 Complete Index](Complete-Index)

### Coming Soon 🚧
- [🎓 Commands Overview](Commands-Overview)
- [🔍 Scanning Commands](Commands-Reference#-general-commands)
- [🧠 Model Commands](Commands-Reference#-model-commands)
- [🛣️ Route Commands](Commands-Reference#-route-commands)
- [🗄️ Database Commands](Commands-Reference#-database-commands)
- [🔒 Security Commands](Commands-Reference#-security-commands)
- [📦 Service Commands](Commands-Reference#-service-commands)
- [📊 Export & Automation](Export-Automation)
- [🐛 Troubleshooting](Troubleshooting)

---

## 🤝 Contributing to Documentation

Found an error or want to improve the documentation? 

- **Report Issues** - Use the main repository issue tracker
- **Suggest Improvements** - Open a discussion for documentation enhancements
- **Share Examples** - Contribute your own usage examples and workflows

---

**Laravel Devtoolbox** - Swiss-army artisan CLI for Laravel

[🏠 Home](Home) | [📖 Getting Started](Getting-Started) | [💡 Examples](Examples) | [📚 Commands Reference](Commands-Reference)

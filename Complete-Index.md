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
- [🔧 Advanced Usage](Advanced-Usage) - Advanced patterns and techniques

### Command Categories
- [🎓 Commands Overview](Commands-Overview) - Introduction to all available commands
- [🔍 Scanning Commands](Scanning-Commands) - Application analysis and scanning
- [🧠 Model Commands](Model-Commands) - Eloquent model analysis
- [🛣️ Route Commands](Route-Commands) - Route inspection and analysis
- [🗄️ Database Commands](Database-Commands) - Database and SQL analysis
- [🔒 Security Commands](Security-Commands) - Security scanning and auditing
- [📦 Service Commands](Service-Commands) - Service container analysis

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
4. **[🔧 Advanced Usage](Advanced-Usage)** - Advanced patterns
5. **[📊 Export & Automation](Export-Automation)** - CI/CD integration

### 🔧 Command Categories
Organized by functionality:

#### Analysis Commands
- **[🔍 Scanning Commands](Scanning-Commands)** - General application scanning
- **[🧠 Model Commands](Model-Commands)** - Eloquent model analysis
- **[🛣️ Route Commands](Route-Commands)** - Route inspection
- **[🗄️ Database Commands](Database-Commands)** - Database analysis
- **[📦 Service Commands](Service-Commands)** - Service container analysis

#### Security & Quality
- **[🔒 Security Commands](Security-Commands)** - Security auditing
- **[⚡ Performance Monitoring](Performance-Monitoring)** - Performance analysis and monitoring
- **[🐛 Troubleshooting](Troubleshooting)** - Problem solving

### 🎨 Specialized Topics
For specific use cases and advanced scenarios:

1. **[📊 Export & Automation](Export-Automation)** - CI/CD and automation
2. **[⚡ Performance Monitoring](Performance-Monitoring)** - Performance analysis and optimization
3. **[🔧 Advanced Usage](Advanced-Usage)** - Power user features
4. **[🐛 Troubleshooting](Troubleshooting)** - Common issues and solutions

## 🔍 Quick Reference by Topic

### Installation & Setup
- [🔧 Installation](Installation) - Complete installation guide
- [⚙️ Configuration](Configuration) - Configuration options and environment setup
- [📖 Getting Started](Getting-Started) - First steps and basic usage
- [🤖 MCP Server](MCP-Server) - AI agent tools (Claude Code, Cursor, generic `.mcp.json`)

### Commands by Category

#### General & Overview
- [📋 Commands Reference](Commands-Reference#general-commands) - `dev:scan`, `dev:about+`
- [🔍 Scanning Commands](Scanning-Commands) - Application-wide analysis
- [🎓 Commands Overview](Commands-Overview) - Introduction to all commands

#### Models & Relationships
- [🧠 Model Commands](Model-Commands) - `dev:models`, `dev:model:where-used`, `dev:model:graph`
- [📋 Commands Reference](Commands-Reference#model-commands) - Detailed model command reference

#### Routes & Controllers
- [🛣️ Route Commands](Route-Commands) - `dev:routes`, `dev:routes:unused`, `dev:routes:where`
- [📋 Commands Reference](Commands-Reference#route-commands) - Detailed route command reference

#### Database & Performance
- [🗄️ Database Commands](Database-Commands) - `dev:db:column-usage`, `dev:sql:trace`, `dev:sql:duplicates`
- [📋 Commands Reference](Commands-Reference#database-commands) - Detailed database command reference
- [⚡ Performance Monitoring](Performance-Monitoring) - `dev:performance:memory`, `dev:performance:slow-queries`, `dev:cache:analysis`, `dev:queue:analysis`

#### Security & Environment
- [🔒 Security Commands](Security-Commands) - `dev:security:unprotected-routes`, `dev:env:diff`
- [📋 Commands Reference](Commands-Reference#security-commands) - Detailed security command reference

#### Services & Container
- [📦 Service Commands](Service-Commands) - `dev:services`, `dev:container:bindings`, `dev:providers:timeline`
- [📋 Commands Reference](Commands-Reference#service-commands) - Detailed service command reference

### Output & Integration
- [📊 Output Formats](Output-Formats) - JSON, Mermaid, Count, Array formats
- [📊 Export & Automation](Export-Automation) - CI/CD integration and automation
- [💡 Examples](Examples) - Practical usage examples and workflows

### Advanced Features
- [🔧 Advanced Usage](Advanced-Usage) - Advanced patterns and techniques
- [⚡ Performance Tips](Performance-Tips) - Optimization and best practices
- [🐛 Troubleshooting](Troubleshooting) - Common issues and solutions

## 📊 Command Quick Reference

### Most Used Commands
| Command | Page | Description |
|---------|------|-------------|
| `dev:scan --all` | [Commands Reference](Commands-Reference#devscan) | Comprehensive application scan |
| `dev:about+` | [Commands Reference](Commands-Reference#devabout) | Enhanced application overview |
| `dev:models` | [Model Commands](Model-Commands) | List all Eloquent models |
| `dev:routes:unused` | [Route Commands](Route-Commands) | Find unused routes |
| `dev:sql:duplicates` | [Database Commands](Database-Commands) | Analyze N+1 problems |
| `dev:security:unprotected-routes` | [Security Commands](Security-Commands) | Find unprotected routes |

### New Commands (Latest Features)
| Command | Page | Description |
|---------|------|-------------|
| `dev:routes:where` | [Route Commands](Route-Commands) | Find routes by controller |
| `dev:container:bindings` | [Service Commands](Service-Commands) | Analyze container bindings |
| `dev:providers:timeline` | [Service Commands](Service-Commands) | Service provider performance |
| `dev:sql:duplicates` | [Database Commands](Database-Commands) | N+1 query analysis |
| `dev:log:tail` | [Commands Reference](Commands-Reference#devlogtail) | Real-time log monitoring |
| `dev:middlewares:where-used` | [Commands Reference](Commands-Reference#devmiddlewareswhere-used) | Find middleware usage |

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
4. [🔍 Scanning Commands](Scanning-Commands) - Advanced scanning

### 🚀 Advanced Path
1. [🔧 Advanced Usage](Advanced-Usage) - Complex analysis patterns
2. [📊 Export & Automation](Export-Automation) - CI/CD integration
3. [⚡ Performance Tips](Performance-Tips) - Optimization techniques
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
- [🔍 Scanning Commands](Scanning-Commands)
- [🧠 Model Commands](Model-Commands)
- [🛣️ Route Commands](Route-Commands)
- [🗄️ Database Commands](Database-Commands)
- [🔒 Security Commands](Security-Commands)
- [📦 Service Commands](Service-Commands)
- [🔧 Advanced Usage](Advanced-Usage)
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

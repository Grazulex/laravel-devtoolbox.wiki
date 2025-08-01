# 💡 Examples Collection

Practical examples demonstrating how to use Laravel Devtoolbox in various scenarios and workflows.

## 🚀 Quick Start Examples

### Basic Health Check

Start with these commands to get a quick overview of your application:

```bash
# Enhanced application overview (NEW!)
php artisan dev:about+ --extended --performance

# Comprehensive scan of all components
php artisan dev:scan --all

# Get quick metrics
php artisan dev:scan --all --format=count
```

### Model Analysis

Analyze your Eloquent models and their relationships:

```bash
# List all models
php artisan dev:models

# Find where User model is used
php artisan dev:model:where-used App\\Models\\User

# Generate visual relationship diagram
php artisan dev:model:graph --format=mermaid --output=models.mmd

# Export model data for documentation
php artisan dev:models --format=json --output=docs/models.json
```

### Route Analysis

Inspect and optimize your application routes:

```bash
# List all routes
php artisan dev:routes

# Find unused routes for cleanup
php artisan dev:routes:unused

# Find routes by controller (NEW!)
php artisan dev:routes:where UserController

# Reverse lookup with details
php artisan dev:routes:where UserController --show-methods --include-parameters
```

### Database Optimization

Analyze database usage and query performance:

```bash
# Find unused database columns
php artisan dev:db:column-usage --unused-only

# Trace SQL queries for specific route
php artisan dev:sql:trace --route=dashboard

# Analyze N+1 problems (NEW!)
php artisan dev:sql:duplicates --route=users.index --threshold=1 --auto-explain

# Monitor for performance issues
php artisan dev:sql:duplicates --route=api.orders --threshold=2
```

### Security Audit

Perform security checks on your application:

```bash
# Find unprotected routes
php artisan dev:security:unprotected-routes --critical-only

# Compare environment configurations
php artisan dev:env:diff --against=.env.example

# Comprehensive security check
php artisan dev:security:unprotected-routes --format=json --output=security-report.json
```

### Service Analysis (NEW!)

Analyze service containers and providers:

```bash
# Analyze container bindings
php artisan dev:container:bindings --show-resolved --show-parameters

# Check service provider performance
php artisan dev:providers:timeline --slow-threshold=50

# Group bindings by type
php artisan dev:container:bindings --group-by=singleton --format=json
```

### Real-time Monitoring (NEW!)

Monitor your application in real-time:

```bash
# Monitor logs in real-time
php artisan dev:log:tail --follow --level=error

# Watch for specific patterns
php artisan dev:log:tail --follow --pattern=\"database\"

# Monitor custom log file
php artisan dev:log:tail --file=custom.log --lines=100 --follow
```

## 🔧 Development Workflows

### Daily Development Check

```bash
#!/bin/bash
# daily-check.sh - Quick morning health check

echo \"🌅 Daily Laravel Devtoolbox Health Check\"

# Application overview
echo \"📊 Application Overview:\"
php artisan dev:about+ --extended --performance

# Check for issues
echo \"🔍 Checking for potential issues:\"
UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count | jq '.count // 0')
echo \"Unused routes: $UNUSED_ROUTES\"

UNPROTECTED_ROUTES=$(php artisan dev:security:unprotected-routes --format=count | jq '.count // 0')
echo \"Unprotected routes: $UNPROTECTED_ROUTES\"

# Performance check
echo \"⚡ Performance Check:\"
php artisan dev:providers:timeline --slow-threshold=100 --format=count

echo \"✅ Daily check complete!\"
```

### Code Review Preparation

```bash
#!/bin/bash
# prepare-review.sh - Generate documentation for code review

DATE=$(date +%Y%m%d)
mkdir -p review/$DATE

echo \"📋 Preparing code review documentation...\"

# Application structure
php artisan dev:models --format=json --output=review/$DATE/models.json
php artisan dev:routes --format=json --output=review/$DATE/routes.json
php artisan dev:model:graph --format=mermaid --output=review/$DATE/relationships.mmd

# Enhanced analysis (NEW!)
php artisan dev:about+ --extended --performance --security --format=json --output=review/$DATE/about.json
php artisan dev:container:bindings --show-resolved --format=json --output=review/$DATE/container.json

# Performance analysis
php artisan dev:providers:timeline --format=json --output=review/$DATE/providers.json

# Security check
php artisan dev:security:unprotected-routes --format=json --output=review/$DATE/security.json

echo \"📁 Review documentation saved to review/$DATE/\"
```

### Performance Monitoring

```bash
#!/bin/bash
# performance-monitor.sh - Monitor application performance

echo \"⚡ Laravel Devtoolbox Performance Monitor\"

# Critical routes to monitor
ROUTES=(\"dashboard\" \"users.index\" \"api.orders\" \"reports.daily\")

for route in \"${ROUTES[@]}\"; do
    echo \"📊 Analyzing route: $route\"
    
    # Check for N+1 problems
    php artisan dev:sql:duplicates --route=$route --threshold=1 --auto-explain
    
    # Trace SQL performance
    php artisan dev:sql:trace --route=$route --include-bindings
done

# Service provider performance
echo \"🔧 Service Provider Performance:\"
php artisan dev:providers:timeline --slow-threshold=50

# Container analysis
echo \"📦 Container Analysis:\"
php artisan dev:container:bindings --show-resolved --group-by=singleton
```

## 🏗️ Architecture Documentation

### Generate Comprehensive Documentation

```bash
#!/bin/bash
# generate-docs.sh - Generate comprehensive application documentation

echo \"📚 Generating Laravel Devtoolbox Documentation\"

mkdir -p docs/architecture
mkdir -p docs/analysis

# Core architecture
php artisan dev:models --format=json --output=docs/architecture/models.json
php artisan dev:model:graph --format=mermaid --output=docs/architecture/models.mmd
php artisan dev:routes --format=json --output=docs/architecture/routes.json

# Enhanced application overview (NEW!)
php artisan dev:about+ --extended --performance --security --format=json --output=docs/architecture/overview.json

# Service analysis (NEW!)
php artisan dev:container:bindings --show-resolved --show-parameters --format=json --output=docs/architecture/container.json
php artisan dev:providers:timeline --include-deferred --show-dependencies --format=json --output=docs/architecture/providers.json

# Controller mappings (NEW!)
CONTROLLERS=(\"UserController\" \"ApiController\" \"AdminController\" \"ReportController\")
mkdir -p docs/controllers
for controller in \"${CONTROLLERS[@]}\"; do
    php artisan dev:routes:where \"$controller\" --show-methods --include-parameters --format=json --output=\"docs/controllers/$controller.json\" 2>/dev/null || true
done

# Analysis reports
php artisan dev:scan --all --format=json --output=docs/analysis/full-scan.json
php artisan dev:db:column-usage --format=json --output=docs/analysis/database.json
php artisan dev:security:unprotected-routes --format=json --output=docs/analysis/security.json

echo \"📁 Documentation generated in docs/ directory\"
```

### Create Visual Diagrams

```bash
#!/bin/bash
# create-diagrams.sh - Generate visual documentation

echo \"📊 Creating Visual Documentation\"

mkdir -p diagrams

# Model relationships
php artisan dev:model:graph --format=mermaid --direction=TB --output=diagrams/models-vertical.mmd
php artisan dev:model:graph --format=mermaid --direction=LR --output=diagrams/models-horizontal.mmd

# Create README with diagrams
cat > diagrams/README.md << 'EOF'
# Application Architecture Diagrams

## Model Relationships (Vertical)
```mermaid
$(cat diagrams/models-vertical.mmd)
```

## Model Relationships (Horizontal)
```mermaid
$(cat diagrams/models-horizontal.mmd)
```
EOF

echo \"📁 Diagrams created in diagrams/ directory\"
```

## 🔄 CI/CD Integration

### GitHub Actions Example

```yaml
# .github/workflows/devtoolbox-quality.yml
name: Laravel Devtoolbox Quality Checks

on: [push, pull_request]

jobs:
  devtoolbox-analysis:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup PHP
      uses: shivammathur/setup-php@v2
      with:
        php-version: 8.3
        
    - name: Install dependencies
      run: |
        composer install --no-dev --optimize-autoloader
        composer require --dev grazulex/laravel-devtoolbox
        
    - name: Run Laravel Devtoolbox Analysis
      run: |
        # Enhanced application check (NEW!)
        php artisan dev:about+ --extended --performance --security --format=json > analysis/about.json
        
        # Basic quality checks
        php artisan dev:scan --all --format=json > analysis/scan.json
        
        # Route analysis
        UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count | jq '.count')
        echo \"Unused routes: $UNUSED_ROUTES\"
        
        # Security checks
        UNPROTECTED_ROUTES=$(php artisan dev:security:unprotected-routes --format=count | jq '.count')
        echo \"Unprotected routes: $UNPROTECTED_ROUTES\"
        
        # Performance checks (NEW!)
        SLOW_PROVIDERS=$(php artisan dev:providers:timeline --slow-threshold=200 --format=count | jq '.slow_count // 0')
        echo \"Slow providers: $SLOW_PROVIDERS\"
        
        # Quality gates
        if [ $UNUSED_ROUTES -gt 10 ]; then exit 1; fi
        if [ $UNPROTECTED_ROUTES -gt 5 ]; then exit 1; fi
        if [ $SLOW_PROVIDERS -gt 3 ]; then exit 1; fi
        
    - name: Upload Analysis Results
      uses: actions/upload-artifact@v3
      with:
        name: devtoolbox-analysis
        path: analysis/
```

### GitLab CI Example

```yaml
# .gitlab-ci.yml
stages:
  - quality

devtoolbox-analysis:
  stage: quality
  image: php:8.3
  before_script:
    - composer install --no-dev --optimize-autoloader
    - composer require --dev grazulex/laravel-devtoolbox
  script:
    # Enhanced analysis (NEW!)
    - php artisan dev:about+ --extended --performance --format=json > about.json
    - php artisan dev:providers:timeline --slow-threshold=100 --format=json > providers.json
    - php artisan dev:container:bindings --format=json > container.json
    
    # Quality checks
    - UNUSED_COUNT=$(php artisan dev:routes:unused --format=count | jq '.count')
    - SECURITY_COUNT=$(php artisan dev:security:unprotected-routes --format=count | jq '.count')
    - SLOW_PROVIDERS=$(php artisan dev:providers:timeline --slow-threshold=200 --format=count | jq '.slow_count // 0')
    
    # Quality gates
    - '[ $UNUSED_COUNT -le 10 ] || exit 1'
    - '[ $SECURITY_COUNT -le 5 ] || exit 1'
    - '[ $SLOW_PROVIDERS -le 3 ] || exit 1'
  artifacts:
    reports:
      junit: devtoolbox-report.xml
    paths:
      - \"*.json\"
```

## 📊 Monitoring and Alerting

### Application Health Monitor

```bash
#!/bin/bash
# health-monitor.sh - Continuous application health monitoring

THRESHOLDS_FILE=\"devtoolbox-thresholds.conf\"

# Default thresholds
UNUSED_ROUTES_THRESHOLD=10
UNPROTECTED_ROUTES_THRESHOLD=5
SLOW_PROVIDERS_THRESHOLD=3
N_PLUS_ONE_THRESHOLD=1

# Load custom thresholds if available
[ -f \"$THRESHOLDS_FILE\" ] && source \"$THRESHOLDS_FILE\"

echo \"🔍 Laravel Devtoolbox Health Monitor\"
echo \"Thresholds: Routes($UNUSED_ROUTES_THRESHOLD), Security($UNPROTECTED_ROUTES_THRESHOLD), Providers($SLOW_PROVIDERS_THRESHOLD)\"

# Check metrics
UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count | jq '.count')
UNPROTECTED_ROUTES=$(php artisan dev:security:unprotected-routes --format=count | jq '.count')
SLOW_PROVIDERS=$(php artisan dev:providers:timeline --slow-threshold=200 --format=count | jq '.slow_count // 0')

# Critical route N+1 analysis (NEW!)
CRITICAL_ROUTES=(\"dashboard\" \"users.index\" \"api.orders\")
N_PLUS_ONE_ISSUES=0

for route in \"${CRITICAL_ROUTES[@]}\"; do
    DUPLICATES=$(php artisan dev:sql:duplicates --route=$route --threshold=$N_PLUS_ONE_THRESHOLD --format=count 2>/dev/null | jq '.duplicate_queries // 0')
    if [ $DUPLICATES -gt 0 ]; then
        echo \"⚠️ N+1 issues found in route: $route ($DUPLICATES duplicates)\"
        N_PLUS_ONE_ISSUES=$((N_PLUS_ONE_ISSUES + DUPLICATES))
    fi
done

# Evaluate health
HEALTH_SCORE=100
ALERTS=()

if [ $UNUSED_ROUTES -gt $UNUSED_ROUTES_THRESHOLD ]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 20))
    ALERTS+=(\"Too many unused routes: $UNUSED_ROUTES\")
fi

if [ $UNPROTECTED_ROUTES -gt $UNPROTECTED_ROUTES_THRESHOLD ]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 30))
    ALERTS+=(\"Too many unprotected routes: $UNPROTECTED_ROUTES\")
fi

if [ $SLOW_PROVIDERS -gt $SLOW_PROVIDERS_THRESHOLD ]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 25))
    ALERTS+=(\"Too many slow providers: $SLOW_PROVIDERS\")
fi

if [ $N_PLUS_ONE_ISSUES -gt 0 ]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 25))
    ALERTS+=(\"N+1 query issues detected: $N_PLUS_ONE_ISSUES\")
fi

# Report results
echo \"📊 Health Score: $HEALTH_SCORE/100\"

if [ ${#ALERTS[@]} -gt 0 ]; then
    echo \"🚨 Alerts:\"
    for alert in \"${ALERTS[@]}\"; do
        echo \"  - $alert\"
    done
    
    # Send notifications (customize as needed)
    # curl -X POST \"$SLACK_WEBHOOK\" -d \"{\\\"text\\\": \\\"Laravel App Health Score: $HEALTH_SCORE - ${ALERTS[*]}\\\"}\"\
fi

# Exit with error code if health is poor
if [ $HEALTH_SCORE -lt 70 ]; then
    exit 1
fi

echo \"✅ Application health check passed\"
```

## 🎯 Advanced Use Cases

### Model Dependency Analysis

```bash
#!/bin/bash
# model-dependency-analysis.sh - Analyze model dependencies and usage

echo \"🧠 Model Dependency Analysis\"

# Get all models
MODELS=$(php artisan dev:models --format=json | jq -r '.data[].class')

mkdir -p analysis/models

for model in $MODELS; do
    model_name=$(basename \"$model\")
    echo \"Analyzing $model_name...\"
    
    # Find where model is used
    php artisan dev:model:where-used \"$model\" --format=json > \"analysis/models/$model_name-usage.json\"
    
    # Extract usage statistics
    CONTROLLER_USAGE=$(jq '.controllers | length' \"analysis/models/$model_name-usage.json\")
    MIGRATION_USAGE=$(jq '.migrations | length' \"analysis/models/$model_name-usage.json\")
    
    echo \"  Controllers: $CONTROLLER_USAGE, Migrations: $MIGRATION_USAGE\"
done

echo \"📁 Model analysis saved to analysis/models/\"
```

### Performance Regression Detection

```bash
#!/bin/bash
# performance-regression.sh - Detect performance regressions

BASELINE_DIR=\"performance-baseline\"
CURRENT_DIR=\"performance-current\"

mkdir -p \"$BASELINE_DIR\" \"$CURRENT_DIR\"

echo \"⚡ Performance Regression Detection\"

# Capture current performance metrics
php artisan dev:providers:timeline --format=json > \"$CURRENT_DIR/providers.json\"
php artisan dev:about+ --performance --format=json > \"$CURRENT_DIR/about.json\"

# Critical routes performance
ROUTES=(\"dashboard\" \"users.index\" \"api.orders\")
for route in \"${ROUTES[@]}\"; do
    php artisan dev:sql:duplicates --route=$route --format=json > \"$CURRENT_DIR/$route-performance.json\" 2>/dev/null || true
done

# Compare with baseline if exists
if [ -d \"$BASELINE_DIR\" ] && [ \"$(ls -A $BASELINE_DIR)\" ]; then
    echo \"📊 Comparing with baseline...\"
    
    # Compare provider performance
    CURRENT_SLOW=$(jq '.data | map(select(.boot_time > 100)) | length' \"$CURRENT_DIR/providers.json\")
    BASELINE_SLOW=$(jq '.data | map(select(.boot_time > 100)) | length' \"$BASELINE_DIR/providers.json\" 2>/dev/null || echo 0)
    
    if [ $CURRENT_SLOW -gt $BASELINE_SLOW ]; then
        echo \"⚠️ Performance regression detected: Slow providers increased from $BASELINE_SLOW to $CURRENT_SLOW\"
    fi
    
    # Compare route performance
    for route in \"${ROUTES[@]}\"; do
        if [ -f \"$BASELINE_DIR/$route-performance.json\" ]; then
            CURRENT_DUPLICATES=$(jq '.data.duplicate_queries // 0' \"$CURRENT_DIR/$route-performance.json\" 2>/dev/null || echo 0)
            BASELINE_DUPLICATES=$(jq '.data.duplicate_queries // 0' \"$BASELINE_DIR/$route-performance.json\" 2>/dev/null || echo 0)
            
            if [ $CURRENT_DUPLICATES -gt $BASELINE_DUPLICATES ]; then
                echo \"⚠️ Performance regression in $route: Duplicate queries increased from $BASELINE_DUPLICATES to $CURRENT_DUPLICATES\"
            fi
        fi
    done
else
    echo \"📁 Creating baseline performance metrics...\"
    cp -r \"$CURRENT_DIR/\"* \"$BASELINE_DIR/\"
fi

echo \"✅ Performance analysis complete\"
```

## 💡 Pro Tips and Best Practices

### Combining Commands for Powerful Analysis

```bash
# Find models with the most relationships
php artisan dev:models --format=json | jq '.data[] | {model: .class, relationships: (.relationships | length)} | select(.relationships > 5)'

# Find controllers with the most routes
php artisan dev:routes --format=json | jq '.data | group_by(.controller) | map({controller: .[0].controller, routes: length}) | sort_by(.routes) | reverse | .[0:5]'

# Analyze middleware usage patterns
php artisan dev:routes --format=json | jq '.data | group_by(.middleware[]) | map({middleware: .[0].middleware[], routes: length}) | sort_by(.routes) | reverse'

# Find unused database columns by table
php artisan dev:db:column-usage --format=json | jq '.unused_columns | group_by(.table) | map({table: .[0].table, unused_count: length})'
```

### Automated Quality Reports

```bash
#!/bin/bash
# generate-quality-report.sh - Generate comprehensive quality report

DATE=$(date +%Y%m%d)
REPORT_DIR=\"quality-reports/$DATE\"
mkdir -p \"$REPORT_DIR\"

echo \"📋 Generating Quality Report for $DATE\"

# Enhanced application overview (NEW!)
php artisan dev:about+ --extended --performance --security --format=json > \"$REPORT_DIR/overview.json\"

# Core analysis
php artisan dev:scan --all --format=json > \"$REPORT_DIR/scan.json\"
php artisan dev:routes:unused --format=json > \"$REPORT_DIR/unused-routes.json\"
php artisan dev:security:unprotected-routes --format=json > \"$REPORT_DIR/security.json\"
php artisan dev:db:column-usage --unused-only --format=json > \"$REPORT_DIR/unused-columns.json\"

# Performance analysis (NEW!)
php artisan dev:providers:timeline --slow-threshold=50 --format=json > \"$REPORT_DIR/providers.json\"
php artisan dev:container:bindings --show-resolved --format=json > \"$REPORT_DIR/container.json\"

# Generate summary
cat > \"$REPORT_DIR/summary.md\" << EOF
# Quality Report - $DATE

## Overview
$(php artisan dev:about+ --extended | head -20)

## Metrics
- Unused Routes: $(jq '.data | length' \"$REPORT_DIR/unused-routes.json\")
- Unprotected Routes: $(jq '.data | length' \"$REPORT_DIR/security.json\")
- Unused Columns: $(jq '.unused_columns | length' \"$REPORT_DIR/unused-columns.json\")
- Slow Providers: $(jq '.data | map(select(.boot_time > 50)) | length' \"$REPORT_DIR/providers.json\")

## Recommendations
$(php artisan dev:sql:duplicates --route=dashboard --format=json | jq -r '.data.duplicates[]?.recommendation // \"No immediate recommendations\"')
EOF

echo \"📁 Quality report generated: $REPORT_DIR/\"
```

## 🚀 Next Steps

Ready to implement these examples in your workflow? Check out:

- [🔧 Advanced Usage](Advanced-Usage) - Advanced patterns and techniques
- [📊 Export & Automation](Export-Automation) - CI/CD integration details
- [📋 Commands Reference](Commands-Reference) - Complete command documentation
- [⚡ Performance Tips](Performance-Tips) - Optimization strategies

# 📊 Export & Automation

Comprehensive guide to automating Laravel Devtoolbox with CI/CD pipelines, export formats, and monitoring workflows.

## 🔄 CI/CD Integration

### GitHub Actions

Complete GitHub Actions workflow for Laravel Devtoolbox quality checks:

```yaml
# .github/workflows/devtoolbox-quality.yml
name: Laravel Devtoolbox Quality Gates

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  devtoolbox-analysis:
    runs-on: ubuntu-latest
    
    services:
      mysql:
        image: mysql:8.0
        env:
          MYSQL_ROOT_PASSWORD: password
          MYSQL_DATABASE: testing
        ports:
          - 3306:3306
        options: --health-cmd=\"mysqladmin ping\" --health-interval=10s --health-timeout=5s --health-retries=3

    steps:
    - name: Checkout code
      uses: actions/checkout@v4

    - name: Setup PHP
      uses: shivammathur/setup-php@v2
      with:
        php-version: 8.3
        extensions: pdo, pdo_mysql, mbstring, zip, exif, pcntl
        coverage: none

    - name: Cache Composer packages
      uses: actions/cache@v3
      with:
        path: vendor
        key: ${{ runner.os }}-php-${{ hashFiles('**/composer.lock') }}
        restore-keys: |
          ${{ runner.os }}-php-

    - name: Install dependencies
      run: |
        composer install --no-dev --optimize-autoloader --no-interaction
        composer require --dev grazulex/laravel-devtoolbox --no-interaction

    - name: Prepare Laravel application
      run: |
        cp .env.example .env
        php artisan key:generate
        php artisan config:cache
        php artisan migrate --force

    - name: Create analysis directory
      run: mkdir -p analysis reports

    - name: Enhanced Application Analysis
      run: |
        echo \"🔍 Running Enhanced Laravel Devtoolbox Analysis\"
        
        # Enhanced application overview
        php artisan dev:about+ --extended --performance --security --format=json > analysis/about.json
        
        # Comprehensive application scan
        php artisan dev:scan --all --format=json > analysis/scan.json
        
        # Performance analysis
        php artisan dev:providers:timeline --slow-threshold=100 --format=json > analysis/providers.json
        php artisan dev:container:bindings --show-resolved --format=json > analysis/container.json

    - name: Quality Gates Analysis
      run: |
        echo \"🎯 Running Quality Gates\"
        
        # Route quality checks
        UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count | jq '.count // 0')
        echo \"unused_routes=$UNUSED_ROUTES\" >> $GITHUB_ENV
        echo \"📊 Unused routes: $UNUSED_ROUTES\"
        
        # Security analysis
        UNPROTECTED_ROUTES=$(php artisan dev:security:unprotected-routes --format=count | jq '.count // 0')
        echo \"unprotected_routes=$UNPROTECTED_ROUTES\" >> $GITHUB_ENV
        echo \"🔒 Unprotected routes: $UNPROTECTED_ROUTES\"
        
        # Performance analysis
        SLOW_PROVIDERS=$(php artisan dev:providers:timeline --slow-threshold=200 --format=count | jq '.slow_count // 0')
        echo \"slow_providers=$SLOW_PROVIDERS\" >> $GITHUB_ENV
        echo \"⚡ Slow providers: $SLOW_PROVIDERS\"

    - name: Critical Route Performance Analysis
      run: |
        echo \"🔍 Analyzing Critical Routes\"
        
        # Define critical routes
        ROUTES=(\"dashboard\" \"api.users\" \"reports.index\")
        N_PLUS_ONE_ISSUES=0
        
        for route in \"${ROUTES[@]}\"; do
          echo \"Analyzing route: $route\"
          if php artisan dev:sql:duplicates --route=$route --threshold=1 --format=json > \"analysis/$route-n+1.json\" 2>/dev/null; then
            DUPLICATES=$(jq '.data.duplicate_queries // 0' \"analysis/$route-n+1.json\")
            if [ $DUPLICATES -gt 0 ]; then
              echo \"⚠️ N+1 issues in $route: $DUPLICATES\"
              N_PLUS_ONE_ISSUES=$((N_PLUS_ONE_ISSUES + DUPLICATES))
            fi
          fi
        done
        
        echo \"n_plus_one_issues=$N_PLUS_ONE_ISSUES\" >> $GITHUB_ENV

    - name: Generate Quality Report
      run: |
        cat > reports/quality-report.md << EOF
        # Laravel Devtoolbox Quality Report
        
        ## Summary
        - **Unused Routes**: ${{ env.unused_routes }}
        - **Unprotected Routes**: ${{ env.unprotected_routes }}
        - **Slow Providers**: ${{ env.slow_providers }}
        - **N+1 Issues**: ${{ env.n_plus_one_issues }}
        
        ## Quality Score
        $([ ${{ env.unused_routes }} -le 10 ] && [ ${{ env.unprotected_routes }} -le 5 ] && [ ${{ env.slow_providers }} -le 3 ] && [ ${{ env.n_plus_one_issues }} -eq 0 ] && echo \"✅ PASSED\" || echo \"❌ FAILED\")
        
        ## Detailed Analysis
        See uploaded artifacts for complete analysis results.
        EOF

    - name: Quality Gates Validation
      run: |
        echo \"🚦 Validating Quality Gates\"
        
        FAILED_GATES=0
        
        # Route quality gate
        if [ ${{ env.unused_routes }} -gt 10 ]; then
          echo \"❌ FAILED: Too many unused routes (${{ env.unused_routes }} > 10)\"
          FAILED_GATES=$((FAILED_GATES + 1))
        else
          echo \"✅ PASSED: Unused routes within threshold\"
        fi
        
        # Security gate
        if [ ${{ env.unprotected_routes }} -gt 5 ]; then
          echo \"❌ FAILED: Too many unprotected routes (${{ env.unprotected_routes }} > 5)\"
          FAILED_GATES=$((FAILED_GATES + 1))
        else
          echo \"✅ PASSED: Security gates within threshold\"
        fi
        
        # Performance gate
        if [ ${{ env.slow_providers }} -gt 3 ]; then
          echo \"❌ FAILED: Too many slow providers (${{ env.slow_providers }} > 3)\"
          FAILED_GATES=$((FAILED_GATES + 1))
        else
          echo \"✅ PASSED: Performance gates within threshold\"
        fi
        
        # N+1 gate
        if [ ${{ env.n_plus_one_issues }} -gt 0 ]; then
          echo \"❌ FAILED: N+1 query issues detected (${{ env.n_plus_one_issues }})\"
          FAILED_GATES=$((FAILED_GATES + 1))
        else
          echo \"✅ PASSED: No N+1 issues detected\"
        fi
        
        echo \"📊 Total failed gates: $FAILED_GATES\"
        
        if [ $FAILED_GATES -gt 0 ]; then
          echo \"❌ Quality gates failed - check the analysis results\"
          exit 1
        else
          echo \"✅ All quality gates passed!\"
        fi

    - name: Upload Analysis Artifacts
      uses: actions/upload-artifact@v3
      if: always()
      with:
        name: devtoolbox-analysis-${{ github.sha }}
        path: |
          analysis/
          reports/
        retention-days: 30

    - name: Comment PR with Results
      if: github.event_name == 'pull_request'
      uses: actions/github-script@v6
      with:
        script: |
          const fs = require('fs');
          const report = fs.readFileSync('reports/quality-report.md', 'utf8');
          
          github.rest.issues.createComment({
            issue_number: context.issue.number,
            owner: context.repo.owner,
            repo: context.repo.repo,
            body: report
          });
```

### GitLab CI/CD

Comprehensive GitLab CI pipeline:

```yaml
# .gitlab-ci.yml
stages:
  - prepare
  - analyze
  - quality-gates
  - report

variables:
  MYSQL_ROOT_PASSWORD: password
  MYSQL_DATABASE: testing
  MYSQL_USER: laravel
  MYSQL_PASSWORD: laravel

services:
  - mysql:8.0

cache:
  paths:
    - vendor/
    - node_modules/

.setup_template: &setup
  before_script:
    - apt-get update -qq && apt-get install -y -qq git unzip jq
    - curl -sS https://getcomposer.org/installer | php
    - php composer.phar install --no-dev --optimize-autoloader
    - php composer.phar require --dev grazulex/laravel-devtoolbox
    - cp .env.example .env
    - php artisan key:generate
    - php artisan config:cache
    - php artisan migrate --force

prepare:
  stage: prepare
  image: php:8.3
  <<: *setup
  script:
    - echo \"Environment prepared\"
  artifacts:
    paths:
      - vendor/
    expire_in: 1 hour

devtoolbox-analysis:
  stage: analyze
  image: php:8.3
  <<: *setup
  script:
    - echo \"🔍 Laravel Devtoolbox Analysis\"
    - mkdir -p analysis reports
    
    # Enhanced analysis
    - php artisan dev:about+ --extended --performance --security --format=json > analysis/about.json
    - php artisan dev:scan --all --format=json > analysis/scan.json
    - php artisan dev:providers:timeline --slow-threshold=100 --format=json > analysis/providers.json
    - php artisan dev:container:bindings --show-resolved --format=json > analysis/container.json
    
    # Route analysis
    - php artisan dev:routes --format=json > analysis/routes.json
    - php artisan dev:routes:unused --format=json > analysis/unused-routes.json
    
    # Security analysis
    - php artisan dev:security:unprotected-routes --format=json > analysis/security.json
    - php artisan dev:env:diff --format=json > analysis/env-diff.json
    
    # Database analysis
    - php artisan dev:db:column-usage --format=json > analysis/database.json
    
    # Model analysis
    - php artisan dev:models --format=json > analysis/models.json
    - php artisan dev:model:graph --format=mermaid > analysis/models.mmd
    
  artifacts:
    paths:
      - analysis/
    expire_in: 1 week

quality-metrics:
  stage: quality-gates
  image: php:8.3
  <<: *setup
  script:
    - echo \"🎯 Quality Metrics Calculation\"
    
    # Calculate metrics
    - UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count | jq '.count // 0')
    - UNPROTECTED_ROUTES=$(php artisan dev:security:unprotected-routes --format=count | jq '.count // 0')
    - SLOW_PROVIDERS=$(php artisan dev:providers:timeline --slow-threshold=200 --format=count | jq '.slow_count // 0')
    
    # Critical routes N+1 analysis
    - N_PLUS_ONE_ISSUES=0
    - for route in dashboard api.users reports.index; do
        if php artisan dev:sql:duplicates --route=$route --threshold=1 --format=json > analysis/$route-n+1.json 2>/dev/null; then
          DUPLICATES=$(jq '.data.duplicate_queries // 0' analysis/$route-n+1.json);
          N_PLUS_ONE_ISSUES=$((N_PLUS_ONE_ISSUES + DUPLICATES));
        fi;
      done
    
    # Store metrics
    - echo \"{
        \\\"unused_routes\\\": $UNUSED_ROUTES,
        \\\"unprotected_routes\\\": $UNPROTECTED_ROUTES,
        \\\"slow_providers\\\": $SLOW_PROVIDERS,
        \\\"n_plus_one_issues\\\": $N_PLUS_ONE_ISSUES
      }\" > analysis/metrics.json
    
    # Quality gates
    - echo \"📊 Quality Metrics:\"
    - echo \"  Unused routes: $UNUSED_ROUTES\"
    - echo \"  Unprotected routes: $UNPROTECTED_ROUTES\"
    - echo \"  Slow providers: $SLOW_PROVIDERS\"
    - echo \"  N+1 issues: $N_PLUS_ONE_ISSUES\"
    
    # Validate gates
    - |
      FAILED_GATES=0
      
      if [ $UNUSED_ROUTES -gt 10 ]; then
        echo \"❌ FAILED: Too many unused routes ($UNUSED_ROUTES > 10)\"
        FAILED_GATES=$((FAILED_GATES + 1))
      fi
      
      if [ $UNPROTECTED_ROUTES -gt 5 ]; then
        echo \"❌ FAILED: Too many unprotected routes ($UNPROTECTED_ROUTES > 5)\"
        FAILED_GATES=$((FAILED_GATES + 1))
      fi
      
      if [ $SLOW_PROVIDERS -gt 3 ]; then
        echo \"❌ FAILED: Too many slow providers ($SLOW_PROVIDERS > 3)\"
        FAILED_GATES=$((FAILED_GATES + 1))
      fi
      
      if [ $N_PLUS_ONE_ISSUES -gt 0 ]; then
        echo \"❌ FAILED: N+1 issues detected ($N_PLUS_ONE_ISSUES)\"
        FAILED_GATES=$((FAILED_GATES + 1))
      fi
      
      if [ $FAILED_GATES -gt 0 ]; then
        echo \"❌ $FAILED_GATES quality gate(s) failed\"
        exit 1
      else
        echo \"✅ All quality gates passed!\"
      fi
  artifacts:
    paths:
      - analysis/
    expire_in: 1 week

generate-report:
  stage: report
  image: php:8.3
  script:
    - echo \"📋 Generating Quality Report\"
    - mkdir -p reports
    
    # Read metrics
    - METRICS=$(cat analysis/metrics.json)
    - UNUSED_ROUTES=$(echo $METRICS | jq '.unused_routes')
    - UNPROTECTED_ROUTES=$(echo $METRICS | jq '.unprotected_routes')
    - SLOW_PROVIDERS=$(echo $METRICS | jq '.slow_providers')
    - N_PLUS_ONE_ISSUES=$(echo $METRICS | jq '.n_plus_one_issues')
    
    # Generate HTML report
    - |
      cat > reports/quality-report.html << EOF
      <!DOCTYPE html>
      <html>
      <head>
          <title>Laravel Devtoolbox Quality Report</title>
          <style>
              body { font-family: Arial, sans-serif; margin: 40px; }
              .metric { background: #f5f5f5; padding: 15px; margin: 10px 0; border-radius: 5px; }
              .passed { border-left: 5px solid #28a745; }
              .failed { border-left: 5px solid #dc3545; }
              .warning { border-left: 5px solid #ffc107; }
          </style>
      </head>
      <body>
          <h1>🔍 Laravel Devtoolbox Quality Report</h1>
          <p>Generated on: $(date)</p>
          
          <h2>📊 Quality Metrics</h2>
          <div class=\"metric $([ $UNUSED_ROUTES -le 10 ] && echo 'passed' || echo 'failed')\">
              <strong>Unused Routes:</strong> $UNUSED_ROUTES (Threshold: ≤ 10)
          </div>
          <div class=\"metric $([ $UNPROTECTED_ROUTES -le 5 ] && echo 'passed' || echo 'failed')\">
              <strong>Unprotected Routes:</strong> $UNPROTECTED_ROUTES (Threshold: ≤ 5)
          </div>
          <div class=\"metric $([ $SLOW_PROVIDERS -le 3 ] && echo 'passed' || echo 'failed')\">
              <strong>Slow Providers:</strong> $SLOW_PROVIDERS (Threshold: ≤ 3)
          </div>
          <div class=\"metric $([ $N_PLUS_ONE_ISSUES -eq 0 ] && echo 'passed' || echo 'failed')\">
              <strong>N+1 Issues:</strong> $N_PLUS_ONE_ISSUES (Threshold: 0)
          </div>
          
          <h2>📈 Trend Analysis</h2>
          <p>See attached JSON files for detailed analysis data.</p>
      </body>
      </html>
      EOF
  artifacts:
    reports:
      junit: reports/quality-report.xml
    paths:
      - reports/
      - analysis/
    expire_in: 30 days
  only:
    - main
    - develop
```

## 🤖 Automated Monitoring

### Comprehensive Monitoring Script

```bash
#!/bin/bash
# laravel-devtoolbox-monitor.sh - Comprehensive application monitoring

set -e

# Configuration
CONFIG_FILE=\"${HOME}/.devtoolbox-monitor.conf\"
NOTIFICATION_WEBHOOK=\"${SLACK_WEBHOOK}\"
ALERT_EMAIL=\"${ALERT_EMAIL}\"
REPORT_DIR=\"${PWD}/devtoolbox-reports\"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Default thresholds (can be overridden in config file)
UNUSED_ROUTES_THRESHOLD=10
UNPROTECTED_ROUTES_THRESHOLD=5
SLOW_PROVIDERS_THRESHOLD=3
N_PLUS_ONE_THRESHOLD=0
MEMORY_THRESHOLD=512
EXECUTION_TIME_THRESHOLD=30

# Load configuration if exists
if [[ -f \"$CONFIG_FILE\" ]]; then
    source \"$CONFIG_FILE\"
fi

# Setup
mkdir -p \"$REPORT_DIR/$TIMESTAMP\"
cd \"$REPORT_DIR/$TIMESTAMP\"

echo \"🔍 Laravel Devtoolbox Automated Monitor - $TIMESTAMP\"
echo \"📊 Using thresholds: Routes($UNUSED_ROUTES_THRESHOLD), Security($UNPROTECTED_ROUTES_THRESHOLD), Performance($SLOW_PROVIDERS_THRESHOLD)\"

# Function to send notifications
send_notification() {
    local message=\"$1\"
    local level=\"$2\"  # info, warning, error
    
    echo \"📱 $level: $message\"
    
    # Slack notification
    if [[ -n \"$NOTIFICATION_WEBHOOK\" ]]; then
        curl -X POST \"$NOTIFICATION_WEBHOOK\" \
             -H 'Content-type: application/json' \
             --data \"{\\\"text\\\":\\\"Laravel Devtoolbox Alert [$level]: $message\\\"}\" \
             --silent || true
    fi
    
    # Email notification (requires mail command)
    if [[ -n \"$ALERT_EMAIL\" ]] && command -v mail >/dev/null; then
        echo \"$message\" | mail -s \"Laravel Devtoolbox Alert [$level]\" \"$ALERT_EMAIL\" || true
    fi
}

# Enhanced application analysis
echo \"📊 Running enhanced application analysis...\"
php artisan dev:about+ --extended --performance --security --format=json > about.json || {
    send_notification \"Failed to run enhanced about command\" \"error\"
    exit 1
}

# Comprehensive scan
echo \"🔍 Running comprehensive scan...\"
php artisan dev:scan --all --format=json > scan.json

# Performance analysis
echo \"⚡ Analyzing performance...\"
php artisan dev:providers:timeline --slow-threshold=$SLOW_PROVIDERS_THRESHOLD --format=json > providers.json
php artisan dev:container:bindings --show-resolved --format=json > container.json

# Security analysis
echo \"🔒 Running security analysis...\"
php artisan dev:security:unprotected-routes --format=json > security.json
php artisan dev:env:diff --format=json > env-diff.json 2>/dev/null || echo '{}' > env-diff.json

# Route analysis
echo \"🛣️ Analyzing routes...\"
php artisan dev:routes:unused --format=json > unused-routes.json

# Database analysis
echo \"🗄️ Analyzing database...\"
php artisan dev:db:column-usage --format=json > database.json

# Critical routes N+1 analysis
echo \"🔍 Analyzing critical routes for N+1 issues...\"
CRITICAL_ROUTES=(\"dashboard\" \"users.index\" \"api.orders\" \"reports.daily\")
N_PLUS_ONE_TOTAL=0

for route in \"${CRITICAL_ROUTES[@]}\"; do
    echo \"  Checking route: $route\"
    if php artisan dev:sql:duplicates --route=\"$route\" --threshold=1 --format=json > \"${route//[.\\/]/_}-n+1.json\" 2>/dev/null; then
        DUPLICATES=$(jq '.data.duplicate_queries // 0' \"${route//[.\\/]/_}-n+1.json\")
        if [[ $DUPLICATES -gt 0 ]]; then
            echo \"    ⚠️ Found $DUPLICATES N+1 issues in $route\"
            N_PLUS_ONE_TOTAL=$((N_PLUS_ONE_TOTAL + DUPLICATES))
        else
            echo \"    ✅ No N+1 issues in $route\"
        fi
    else
        echo \"    ⚠️ Could not analyze route $route\"
    fi
done

# Calculate metrics
UNUSED_ROUTES=$(jq '.data | length' unused-routes.json)
UNPROTECTED_ROUTES=$(jq '.data | length' security.json)
SLOW_PROVIDERS=$(jq '.data | map(select(.boot_time > '\"$SLOW_PROVIDERS_THRESHOLD\"')) | length' providers.json)
MEMORY_USAGE=$(jq -r '.data.performance.memory_usage // \"0MB\"' about.json | sed 's/MB//')
EXECUTION_TIME=$(jq -r '.data.performance.execution_time // \"0s\"' about.json | sed 's/s//')

# Store metrics
cat > metrics.json << EOF
{
  \"timestamp\": \"$TIMESTAMP\",
  \"metrics\": {
    \"unused_routes\": $UNUSED_ROUTES,
    \"unprotected_routes\": $UNPROTECTED_ROUTES,
    \"slow_providers\": $SLOW_PROVIDERS,
    \"n_plus_one_issues\": $N_PLUS_ONE_TOTAL,
    \"memory_usage_mb\": ${MEMORY_USAGE:-0},
    \"execution_time_s\": ${EXECUTION_TIME:-0}
  },
  \"thresholds\": {
    \"unused_routes\": $UNUSED_ROUTES_THRESHOLD,
    \"unprotected_routes\": $UNPROTECTED_ROUTES_THRESHOLD,
    \"slow_providers\": $SLOW_PROVIDERS_THRESHOLD,
    \"n_plus_one_issues\": $N_PLUS_ONE_THRESHOLD,
    \"memory_usage_mb\": $MEMORY_THRESHOLD,
    \"execution_time_s\": $EXECUTION_TIME_THRESHOLD
  }
}
EOF

# Health evaluation
echo \"\"
echo \"📊 Health Evaluation:\"
echo \"  Unused routes: $UNUSED_ROUTES (threshold: $UNUSED_ROUTES_THRESHOLD)\"
echo \"  Unprotected routes: $UNPROTECTED_ROUTES (threshold: $UNPROTECTED_ROUTES_THRESHOLD)\"
echo \"  Slow providers: $SLOW_PROVIDERS (threshold: $SLOW_PROVIDERS_THRESHOLD)\"
echo \"  N+1 issues: $N_PLUS_ONE_TOTAL (threshold: $N_PLUS_ONE_THRESHOLD)\"
echo \"  Memory usage: ${MEMORY_USAGE:-0}MB (threshold: ${MEMORY_THRESHOLD}MB)\"
echo \"  Execution time: ${EXECUTION_TIME:-0}s (threshold: ${EXECUTION_TIME_THRESHOLD}s)\"

HEALTH_SCORE=100
ISSUES=()
WARNINGS=()

# Evaluate health
if [[ $UNUSED_ROUTES -gt $UNUSED_ROUTES_THRESHOLD ]]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 15))
    ISSUES+=(\"Too many unused routes: $UNUSED_ROUTES\")
fi

if [[ $UNPROTECTED_ROUTES -gt $UNPROTECTED_ROUTES_THRESHOLD ]]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 25))
    ISSUES+=(\"Security risk: $UNPROTECTED_ROUTES unprotected routes\")
fi

if [[ $SLOW_PROVIDERS -gt $SLOW_PROVIDERS_THRESHOLD ]]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 20))
    ISSUES+=(\"Performance issue: $SLOW_PROVIDERS slow providers\")
fi

if [[ $N_PLUS_ONE_TOTAL -gt $N_PLUS_ONE_THRESHOLD ]]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 30))
    ISSUES+=(\"Critical: $N_PLUS_ONE_TOTAL N+1 query issues\")
fi

if [[ ${MEMORY_USAGE:-0} -gt $MEMORY_THRESHOLD ]]; then
    HEALTH_SCORE=$((HEALTH_SCORE - 10))
    WARNINGS+=(\"High memory usage: ${MEMORY_USAGE}MB\")
fi

# Generate report
cat > health-report.md << EOF
# 🏥 Laravel Application Health Report

**Generated:** $TIMESTAMP  
**Health Score:** $HEALTH_SCORE/100

## 📊 Metrics Summary

| Metric | Current | Threshold | Status |
|--------|---------|-----------|--------|
| Unused Routes | $UNUSED_ROUTES | ≤ $UNUSED_ROUTES_THRESHOLD | $([ $UNUSED_ROUTES -le $UNUSED_ROUTES_THRESHOLD ] && echo \"✅ Pass\" || echo \"❌ Fail\") |
| Unprotected Routes | $UNPROTECTED_ROUTES | ≤ $UNPROTECTED_ROUTES_THRESHOLD | $([ $UNPROTECTED_ROUTES -le $UNPROTECTED_ROUTES_THRESHOLD ] && echo \"✅ Pass\" || echo \"❌ Fail\") |
| Slow Providers | $SLOW_PROVIDERS | ≤ $SLOW_PROVIDERS_THRESHOLD | $([ $SLOW_PROVIDERS -le $SLOW_PROVIDERS_THRESHOLD ] && echo \"✅ Pass\" || echo \"❌ Fail\") |
| N+1 Issues | $N_PLUS_ONE_TOTAL | = $N_PLUS_ONE_THRESHOLD | $([ $N_PLUS_ONE_TOTAL -eq $N_PLUS_ONE_THRESHOLD ] && echo \"✅ Pass\" || echo \"❌ Fail\") |

## 🚨 Issues Found
EOF

if [[ ${#ISSUES[@]} -gt 0 ]]; then
    for issue in \"${ISSUES[@]}\"; do
        echo \"- ❌ $issue\" >> health-report.md
    done
else
    echo \"- ✅ No critical issues found\" >> health-report.md
fi

cat >> health-report.md << EOF

## ⚠️ Warnings
EOF

if [[ ${#WARNINGS[@]} -gt 0 ]]; then
    for warning in \"${WARNINGS[@]}\"; do
        echo \"- ⚠️ $warning\" >> health-report.md
    done
else
    echo \"- ✅ No warnings\" >> health-report.md
fi

cat >> health-report.md << EOF

## 📈 Recommendations

EOF

# Generate recommendations
if [[ $UNUSED_ROUTES -gt $UNUSED_ROUTES_THRESHOLD ]]; then
    echo \"- Review and remove unused routes to improve application clarity\" >> health-report.md
fi

if [[ $UNPROTECTED_ROUTES -gt $UNPROTECTED_ROUTES_THRESHOLD ]]; then
    echo \"- Add authentication middleware to protect sensitive routes\" >> health-report.md
fi

if [[ $SLOW_PROVIDERS -gt $SLOW_PROVIDERS_THRESHOLD ]]; then
    echo \"- Optimize slow service providers to improve boot time\" >> health-report.md
fi

if [[ $N_PLUS_ONE_TOTAL -gt $N_PLUS_ONE_THRESHOLD ]]; then
    echo \"- Implement eager loading to resolve N+1 query issues\" >> health-report.md
fi

echo \"\"
echo \"📋 Report Summary:\"
echo \"  Health Score: $HEALTH_SCORE/100\"
echo \"  Issues: ${#ISSUES[@]}\"
echo \"  Warnings: ${#WARNINGS[@]}\"

# Send notifications based on health score
if [[ $HEALTH_SCORE -lt 70 ]]; then
    send_notification \"Application health critical: $HEALTH_SCORE/100. Issues: ${ISSUES[*]}\" \"error\"
elif [[ $HEALTH_SCORE -lt 85 ]]; then
    send_notification \"Application health degraded: $HEALTH_SCORE/100. Issues: ${ISSUES[*]}\" \"warning\"
elif [[ ${#ISSUES[@]} -eq 0 ]] && [[ ${#WARNINGS[@]} -eq 0 ]]; then
    send_notification \"Application health excellent: $HEALTH_SCORE/100. All checks passed!\" \"info\"
fi

# Cleanup old reports (keep last 30)
echo \"🧹 Cleaning up old reports...\"
cd \"$REPORT_DIR\"
ls -1dt */ | tail -n +31 | xargs -r rm -rf

echo \"\"
echo \"✅ Monitoring complete!\"
echo \"📁 Full report saved to: $REPORT_DIR/$TIMESTAMP/\"
echo \"📊 Health score: $HEALTH_SCORE/100\"

# Exit with appropriate code
if [[ $HEALTH_SCORE -lt 70 ]]; then
    exit 2  # Critical
elif [[ $HEALTH_SCORE -lt 85 ]]; then
    exit 1  # Warning
else
    exit 0  # OK
fi
```

### Scheduled Monitoring with Cron

Set up automated monitoring with cron:

```bash
# Add to crontab: crontab -e

# Daily monitoring at 8 AM
0 8 * * * cd /path/to/laravel && /path/to/laravel-devtoolbox-monitor.sh >> /var/log/devtoolbox-monitor.log 2>&1

# Hourly quick health check during business hours
0 9-17 * * 1-5 cd /path/to/laravel && php artisan dev:about+ --performance --format=count | jq '.data.health_score // 100' > /tmp/laravel-health

# Weekly comprehensive analysis on Sundays at 2 AM
0 2 * * 0 cd /path/to/laravel && /path/to/comprehensive-analysis.sh
```

### Configuration File Example

```bash
# ~/.devtoolbox-monitor.conf

# Notification settings
SLACK_WEBHOOK=\"https://hooks.slack.com/services/YOUR/SLACK/WEBHOOK\"
ALERT_EMAIL=\"admin@yourcompany.com\"

# Quality thresholds
UNUSED_ROUTES_THRESHOLD=5
UNPROTECTED_ROUTES_THRESHOLD=3
SLOW_PROVIDERS_THRESHOLD=2
N_PLUS_ONE_THRESHOLD=0

# Performance thresholds
MEMORY_THRESHOLD=256
EXECUTION_TIME_THRESHOLD=20

# Monitoring settings
REPORT_RETENTION_DAYS=30
ENABLE_SLACK_NOTIFICATIONS=true
ENABLE_EMAIL_NOTIFICATIONS=true

# Critical routes to monitor for N+1 issues
CRITICAL_ROUTES=(\"dashboard\" \"users.index\" \"api.orders\" \"reports.daily\" \"admin.dashboard\")
```

## 📊 Data Export and Processing

### Advanced JSON Processing

Process Laravel Devtoolbox JSON output with advanced techniques:

```bash
#!/bin/bash
# advanced-json-processing.sh - Advanced data processing examples

echo \"📊 Advanced Laravel Devtoolbox Data Processing\"

# Model analysis with relationship complexity
echo \"🧠 Models by relationship complexity:\"
php artisan dev:models --format=json | jq -r '
  .data[] | 
  {
    model: .class,
    relationships: (.relationships | length),
    complexity: (
      if (.relationships | length) > 10 then \"very_high\"
      elif (.relationships | length) > 5 then \"high\"
      elif (.relationships | length) > 2 then \"medium\"
      else \"low\"
      end
    )
  }
' | jq -s 'group_by(.complexity) | map({complexity: .[0].complexity, count: length, models: map(.model)})'

# Route analysis with middleware patterns
echo \"🛣️ Route middleware usage patterns:\"
php artisan dev:routes --format=json | jq -r '
  .data | 
  map(.middleware[]) | 
  group_by(.) | 
  map({middleware: .[0], usage_count: length}) | 
  sort_by(.usage_count) | 
  reverse
'

# Performance analysis with provider categorization
echo \"⚡ Service provider performance analysis:\"
php artisan dev:providers:timeline --format=json | jq -r '
  .data | 
  map(
    . + {
      performance_category: (
        if .boot_time > 200 then \"critical\"
        elif .boot_time > 100 then \"slow\"
        elif .boot_time > 50 then \"moderate\"
        else \"fast\"
        end
      )
    }
  ) | 
  group_by(.performance_category) | 
  map({
    category: .[0].performance_category,
    count: length,
    total_time: (map(.boot_time) | add),
    avg_time: ((map(.boot_time) | add) / length),
    providers: map(.name)
  })
'

# Security analysis with risk assessment
echo \"🔒 Security risk assessment:\"
UNPROTECTED_COUNT=$(php artisan dev:security:unprotected-routes --format=json | jq '.data | length')
TOTAL_ROUTES=$(php artisan dev:routes --format=json | jq '.data | length')
PROTECTION_RATIO=$(echo \"scale=2; ($TOTAL_ROUTES - $UNPROTECTED_COUNT) * 100 / $TOTAL_ROUTES\" | bc)

echo \"{
  \\\"total_routes\\\": $TOTAL_ROUTES,
  \\\"unprotected_routes\\\": $UNPROTECTED_COUNT,
  \\\"protection_ratio\\\": $PROTECTION_RATIO,
  \\\"security_level\\\": $(
    if (( $(echo \"$PROTECTION_RATIO >= 95\" | bc -l) )); then
      echo '\"excellent\"'
    elif (( $(echo \"$PROTECTION_RATIO >= 85\" | bc -l) )); then
      echo '\"good\"'
    elif (( $(echo \"$PROTECTION_RATIO >= 70\" | bc -l) )); then
      echo '\"fair\"'
    else
      echo '\"poor\"'
    fi
  )
}\"

# Database optimization analysis
echo \"🗄️ Database optimization opportunities:\"
php artisan dev:db:column-usage --format=json | jq -r '
  {
    total_columns: (.used_columns + .unused_columns) | length,
    used_columns: .used_columns | length,
    unused_columns: .unused_columns | length,
    optimization_potential: ((.unused_columns | length) * 100 / ((.used_columns + .unused_columns) | length)),
    tables_analysis: (
      (.unused_columns + .used_columns) | 
      group_by(.table) | 
      map({
        table: .[0].table,
        total_columns: length,
        unused_columns: (map(select(.used == false)) | length),
        unused_ratio: ((map(select(.used == false)) | length) * 100 / length)
      }) | 
      sort_by(.unused_ratio) | 
      reverse
    )
  }
'

echo \"✅ Advanced processing complete\"
```

### Data Visualization Preparation

Prepare data for visualization tools:

```bash
#!/bin/bash
# prepare-visualization-data.sh - Prepare data for charts and dashboards

echo \"📈 Preparing Laravel Devtoolbox data for visualization\"

mkdir -p visualization/data visualization/charts

# Time series data for monitoring dashboards
cat > visualization/data/metrics-time-series.json << EOF
{
  \"timestamp\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",
  \"metrics\": {
    \"unused_routes\": $(php artisan dev:routes:unused --format=count | jq '.count'),
    \"unprotected_routes\": $(php artisan dev:security:unprotected-routes --format=count | jq '.count'),
    \"slow_providers\": $(php artisan dev:providers:timeline --slow-threshold=100 --format=count | jq '.slow_count // 0'),
    \"total_models\": $(php artisan dev:models --format=count | jq '.count'),
    \"total_routes\": $(php artisan dev:routes --format=count | jq '.count')
  }
}
EOF

# Performance metrics for trend analysis
php artisan dev:providers:timeline --format=json | jq '{
  timestamp: now | strftime(\"%Y-%m-%dT%H:%M:%SZ\"),
  performance_distribution: [
    {category: \"fast\", count: [.data[] | select(.boot_time <= 50)] | length},
    {category: \"moderate\", count: [.data[] | select(.boot_time > 50 and .boot_time <= 100)] | length},
    {category: \"slow\", count: [.data[] | select(.boot_time > 100 and .boot_time <= 200)] | length},
    {category: \"critical\", count: [.data[] | select(.boot_time > 200)] | length}
  ],
  top_slow_providers: [.data[] | select(.boot_time > 100) | {name: .name, boot_time: .boot_time}] | sort_by(.boot_time) | reverse | .[0:10]
}' > visualization/data/performance-trends.json

# Model complexity analysis for architecture visualization
php artisan dev:models --format=json | jq '{
  models_by_complexity: [
    .data[] | {
      name: (.class | split(\".\") | last),
      full_class: .class,
      relationships: (.relationships | length),
      complexity_score: (
        (.relationships | length) * 2 +
        (.attributes | length) * 0.5 +
        (.scopes | length) * 1
      )
    }
  ] | sort_by(.complexity_score) | reverse,
  relationship_network: [
    .data[] | 
    .class as $model |
    .relationships | to_entries[] | 
    {
      source: ($model | split(\".\") | last),
      target: (.value.related | split(\".\") | last),
      type: .value.type,
      weight: (if .value.type == \"hasMany\" then 3 elif .value.type == \"belongsTo\" then 2 else 1 end)
    }
  ]
}' > visualization/data/model-architecture.json

# Security metrics for dashboard
php artisan dev:security:unprotected-routes --format=json | jq '{
  security_overview: {
    total_unprotected: (.data | length),
    by_method: (.data | group_by(.methods[0]) | map({method: .[0].methods[0], count: length})),
    critical_endpoints: [.data[] | select(.uri | test(\"admin|api|dashboard\")) | {uri: .uri, methods: .methods}],
    risk_level: (
      if (.data | length) == 0 then \"low\"
      elif (.data | length) <= 5 then \"moderate\"
      elif (.data | length) <= 15 then \"high\"
      else \"critical\"
      end
    )
  }
}' > visualization/data/security-metrics.json

# Create sample Grafana dashboard configuration
cat > visualization/charts/grafana-dashboard.json << 'EOF'
{
  \"dashboard\": {
    \"title\": \"Laravel Devtoolbox Metrics\",
    \"panels\": [
      {
        \"title\": \"Application Health Score\",
        \"type\": \"stat\",
        \"targets\": [
          {
            \"expr\": \"laravel_health_score\",
            \"legendFormat\": \"Health Score\"
          }
        ]
      },
      {
        \"title\": \"Route Quality Metrics\",
        \"type\": \"graph\",
        \"targets\": [
          {
            \"expr\": \"laravel_unused_routes\",
            \"legendFormat\": \"Unused Routes\"
          },
          {
            \"expr\": \"laravel_unprotected_routes\",
            \"legendFormat\": \"Unprotected Routes\"
          }
        ]
      },
      {
        \"title\": \"Performance Metrics\",
        \"type\": \"graph\",
        \"targets\": [
          {
            \"expr\": \"laravel_slow_providers\",
            \"legendFormat\": \"Slow Providers\"
          },
          {
            \"expr\": \"laravel_n_plus_one_issues\",
            \"legendFormat\": \"N+1 Issues\"
          }
        ]
      }
    ]
  }
}
EOF

echo \"📊 Visualization data prepared in visualization/ directory\"
echo \"📈 Files created:\"
echo \"  - metrics-time-series.json (for time series charts)\"
echo \"  - performance-trends.json (for performance analysis)\"
echo \"  - model-architecture.json (for architecture diagrams)\"
echo \"  - security-metrics.json (for security dashboards)\"
echo \"  - grafana-dashboard.json (sample Grafana config)\"
```

## 🔄 Continuous Monitoring Workflows

### Real-time Monitoring Setup

```bash
#!/bin/bash
# real-time-monitor.sh - Real-time Laravel application monitoring

MONITOR_INTERVAL=300  # 5 minutes
LOG_FILE=\"/var/log/laravel-devtoolbox-monitor.log\"
METRICS_FILE=\"/tmp/laravel-metrics.json\"

echo \"🔄 Starting real-time Laravel Devtoolbox monitoring (interval: ${MONITOR_INTERVAL}s)\"

while true; do
    TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)
    
    echo \"[$TIMESTAMP] Running monitoring cycle...\" >> \"$LOG_FILE\"
    
    # Collect metrics
    UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count | jq '.count // 0')
    UNPROTECTED_ROUTES=$(php artisan dev:security:unprotected-routes --format=count | jq '.count // 0')
    SLOW_PROVIDERS=$(php artisan dev:providers:timeline --slow-threshold=100 --format=count | jq '.slow_count // 0')
    
    # Store current metrics
    cat > \"$METRICS_FILE\" << EOF
{
  \"timestamp\": \"$TIMESTAMP\",
  \"unused_routes\": $UNUSED_ROUTES,
  \"unprotected_routes\": $UNPROTECTED_ROUTES,
  \"slow_providers\": $SLOW_PROVIDERS,
  \"health_score\": $((100 - (UNUSED_ROUTES * 2) - (UNPROTECTED_ROUTES * 5) - (SLOW_PROVIDERS * 10)))
}
EOF
    
    # Send to monitoring system (example: Prometheus pushgateway)
    if command -v curl >/dev/null && [[ -n \"$PROMETHEUS_PUSHGATEWAY\" ]]; then
        cat << EOF | curl --data-binary @- \"$PROMETHEUS_PUSHGATEWAY/metrics/job/laravel-devtoolbox\"
# HELP laravel_unused_routes Number of unused routes
# TYPE laravel_unused_routes gauge
laravel_unused_routes $UNUSED_ROUTES

# HELP laravel_unprotected_routes Number of unprotected routes
# TYPE laravel_unprotected_routes gauge
laravel_unprotected_routes $UNPROTECTED_ROUTES

# HELP laravel_slow_providers Number of slow service providers
# TYPE laravel_slow_providers gauge
laravel_slow_providers $SLOW_PROVIDERS
EOF
    fi
    
    echo \"[$TIMESTAMP] Metrics: Routes($UNUSED_ROUTES), Security($UNPROTECTED_ROUTES), Performance($SLOW_PROVIDERS)\" >> \"$LOG_FILE\"
    
    sleep $MONITOR_INTERVAL
done
```

### Performance Regression Detection

```bash
#!/bin/bash
# regression-detection.sh - Detect performance regressions

BASELINE_DIR=\"performance-baselines\"
CURRENT_DIR=\"performance-current\"
REGRESSION_THRESHOLD=20  # 20% performance degradation threshold

mkdir -p \"$BASELINE_DIR\" \"$CURRENT_DIR\"

echo \"📈 Laravel Devtoolbox Regression Detection\"

# Capture current performance
php artisan dev:providers:timeline --format=json > \"$CURRENT_DIR/providers.json\"
php artisan dev:about+ --performance --format=json > \"$CURRENT_DIR/about.json\"

# Critical routes performance
CRITICAL_ROUTES=(\"dashboard\" \"users.index\" \"api.orders\")
for route in \"${CRITICAL_ROUTES[@]}\"; do
    if php artisan dev:sql:duplicates --route=\"$route\" --format=json > \"$CURRENT_DIR/${route//[.\\/]/_}.json\" 2>/dev/null; then
        echo \"✅ Captured performance data for $route\"
    else
        echo \"⚠️ Could not capture performance data for $route\"
    fi
done

# Compare with baseline if exists
if [[ -f \"$BASELINE_DIR/providers.json\" ]]; then
    echo \"📊 Comparing with baseline...\"
    
    # Provider performance comparison
    CURRENT_AVG=$(jq '[.data[].boot_time] | add / length' \"$CURRENT_DIR/providers.json\")
    BASELINE_AVG=$(jq '[.data[].boot_time] | add / length' \"$BASELINE_DIR/providers.json\")
    
    REGRESSION_PCT=$(echo \"scale=2; ($CURRENT_AVG - $BASELINE_AVG) * 100 / $BASELINE_AVG\" | bc)
    
    echo \"Provider performance: $CURRENT_AVG ms (baseline: $BASELINE_AVG ms, change: ${REGRESSION_PCT}%)\"
    
    if (( $(echo \"$REGRESSION_PCT > $REGRESSION_THRESHOLD\" | bc -l) )); then
        echo \"❌ REGRESSION DETECTED: Provider performance degraded by ${REGRESSION_PCT}%\"
        
        # Identify slow providers
        jq -r --argjson baseline \"$(cat \"$BASELINE_DIR/providers.json\")\" '
          .data[] as $current |
          $baseline.data[] | 
          select(.name == $current.name) |
          if ($current.boot_time > (.boot_time * 1.2)) then
            \"⚠️ \" + .name + \": \" + (.boot_time | tostring) + \"ms → \" + ($current.boot_time | tostring) + \"ms\"
          else empty end
        ' \"$CURRENT_DIR/providers.json\"
        
        exit 1
    else
        echo \"✅ Provider performance within acceptable range\"
    fi
    
    # Route performance comparison
    for route in \"${CRITICAL_ROUTES[@]}\"; do
        route_file=\"${route//[.\\/]/_}.json\"
        if [[ -f \"$BASELINE_DIR/$route_file\" ]] && [[ -f \"$CURRENT_DIR/$route_file\" ]]; then
            CURRENT_DUPLICATES=$(jq '.data.duplicate_queries // 0' \"$CURRENT_DIR/$route_file\")
            BASELINE_DUPLICATES=$(jq '.data.duplicate_queries // 0' \"$BASELINE_DIR/$route_file\")
            
            if [[ $CURRENT_DUPLICATES -gt $BASELINE_DUPLICATES ]]; then
                echo \"❌ REGRESSION: $route N+1 issues increased from $BASELINE_DUPLICATES to $CURRENT_DUPLICATES\"
                exit 1
            else
                echo \"✅ $route performance maintained\"
            fi
        fi
    done
else
    echo \"📁 Creating performance baseline...\"
    cp -r \"$CURRENT_DIR/\"* \"$BASELINE_DIR/\"
    echo \"✅ Baseline established\"
fi

echo \"✅ Regression detection complete\"
```

## 🚀 Next Steps

Ready to implement automation in your workflow? Check out:

- [🔧 Advanced Usage](Advanced-Usage) - Advanced patterns and techniques
- [⚡ Performance Tips](Performance-Tips) - Optimization strategies
- [💡 Examples](Examples) - More practical examples
- [🐛 Troubleshooting](Troubleshooting) - Common issues and solutions

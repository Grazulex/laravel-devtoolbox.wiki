#!/bin/bash

# Laravel Devtoolbox - Daily Development Health Check v1.5
# Enhanced daily monitoring with performance analysis

echo "🔍 Laravel Devtoolbox - Daily Health Check v1.5"
echo "==============================================="
date
echo

# Create output directory
DATE=$(date +%Y-%m-%d)
REPORT_DIR="storage/devtoolbox/daily/$DATE"
mkdir -p "$REPORT_DIR"

echo "📊 Daily Report Directory: $REPORT_DIR"
echo

# NEW v1.5: Performance Analysis
echo "⚡ Performance Analysis (v1.5)"
echo "=============================="

# Memory analysis
echo "🧠 Memory Analysis..."
php artisan dev:performance:memory --detailed > "$REPORT_DIR/memory.txt"
php artisan dev:performance:memory --format=json > "$REPORT_DIR/memory.json"
MEMORY_USAGE=$(php artisan dev:performance:memory --format=json | jq -r '.data.memory.usage_percentage // "N/A"')
echo "   Memory Usage: ${MEMORY_USAGE}%"

# Slow queries
echo "📊 Slow Query Analysis..."
php artisan dev:performance:slow-queries --threshold=1000 --duplicates > "$REPORT_DIR/slow-queries.txt"
php artisan dev:performance:slow-queries --format=json > "$REPORT_DIR/slow-queries.json"
SLOW_QUERIES=$(php artisan dev:performance:slow-queries --format=json | jq -r '.data.slow_queries.count // 0')
echo "   Slow Queries Found: $SLOW_QUERIES"

# Cache analysis
echo "💾 Cache Performance..."
php artisan dev:cache:analysis --detailed --recommendations > "$REPORT_DIR/cache.txt"
php artisan dev:cache:analysis --format=json > "$REPORT_DIR/cache.json"
CACHE_HIT=$(php artisan dev:cache:analysis --format=json | jq -r '.data.cache.hit_ratio // "N/A"')
echo "   Cache Hit Ratio: ${CACHE_HIT}%"

# Queue analysis
echo "⚙️ Queue Health..."
php artisan dev:queue:analysis --failed-jobs > "$REPORT_DIR/queue.txt"
php artisan dev:queue:analysis --format=json > "$REPORT_DIR/queue.json"
FAILED_JOBS=$(php artisan dev:queue:analysis --format=json | jq -r '.data.failed_jobs.total_failed // 0')
echo "   Failed Jobs: $FAILED_JOBS"

echo

# Enhanced application overview
echo "📊 Enhanced Application Overview"
echo "==============================="
php artisan dev:about+ --extended --performance --format=json --output="$REPORT_DIR/about.json" 2>/dev/null
echo "✅ Application overview saved"
echo

# Check for unused routes
echo "📍 Route Analysis"
echo "================"
UNUSED_ROUTES=$(php artisan dev:routes:unused --format=count 2>/dev/null | jq -r '.count // 0')
if [ "$UNUSED_ROUTES" -gt 0 ]; then
    echo "⚠️  Found $UNUSED_ROUTES unused routes"
    php artisan dev:routes:unused --format=json --output="$REPORT_DIR/unused-routes.json"
else
    echo "✅ No unused routes found"
fi
echo

# Model overview
echo "📊 Model Analysis"
echo "================"
MODEL_COUNT=$(php artisan dev:models --format=count 2>/dev/null | jq -r '.count // 0')
echo "📄 Found $MODEL_COUNT models"

# Check for models without relationships (potential orphans)
php artisan dev:models --format=json --output="$REPORT_DIR/models.json" 2>/dev/null
ORPHAN_MODELS=$(jq '[.data[] | select(.relationships | length == 0)] | length' "$REPORT_DIR/models.json" 2>/dev/null || echo "0")
if [ "$ORPHAN_MODELS" -gt 0 ]; then
    echo "⚠️  Found $ORPHAN_MODELS models without relationships"
else
    echo "✅ All models have relationships"
fi
echo

# 3. Environment consistency check
echo "⚙️ Checking environment consistency..."
if [ -f ".env.example" ]; then
    php artisan dev:env:diff --against=.env.example --format=json --output=storage/devtoolbox/daily/env-diff.json 2>/dev/null
    MISSING_VARS=$(jq '[.missing_in_env // []] | length' storage/devtoolbox/daily/env-diff.json 2>/dev/null || echo "0")
    EXTRA_VARS=$(jq '[.missing_in_compare // []] | length' storage/devtoolbox/daily/env-diff.json 2>/dev/null || echo "0")
    
    if [ "$MISSING_VARS" -gt 0 ] || [ "$EXTRA_VARS" -gt 0 ]; then
        echo "⚠️  Environment inconsistencies found:"
        echo "   - Missing in .env: $MISSING_VARS variables"
        echo "   - Extra in .env: $EXTRA_VARS variables"
    else
        echo "✅ Environment files are consistent"
    fi
else
    echo "⚠️  .env.example not found - skipping environment check"
fi
echo

# 4. Service container health (ENHANCED!)
echo "🔧 Checking service container..."
SERVICE_COUNT=$(php artisan dev:services --format=count 2>/dev/null | jq -r '.count // 0')
echo "⚙️  Found $SERVICE_COUNT registered services"

# Container bindings analysis (NEW!)
echo "🔍 Analyzing container bindings..."
php artisan dev:container:bindings --format=json --output=storage/devtoolbox/daily/container-bindings.json 2>/dev/null
BINDING_COUNT=$(jq '[.data // []] | length' storage/devtoolbox/daily/container-bindings.json 2>/dev/null || echo "0")
echo "🔗 Found $BINDING_COUNT container bindings"
echo

# 5. Provider performance check (NEW!)
echo "⚡ Checking service provider performance..."
php artisan dev:providers:timeline --slow-threshold=100 --format=json --output=storage/devtoolbox/daily/providers.json 2>/dev/null
SLOW_PROVIDERS=$(jq '[.data[] | select(.boot_time > 100)] | length' storage/devtoolbox/daily/providers.json 2>/dev/null || echo "0")
if [ "$SLOW_PROVIDERS" -gt 0 ]; then
    echo "⚠️  Found $SLOW_PROVIDERS slow service providers (>100ms)"
else
    echo "✅ All service providers boot quickly"
fi
echo

# 6. Middleware analysis
echo "🛡️ Checking middleware..."
MIDDLEWARE_COUNT=$(php artisan dev:middleware --format=count 2>/dev/null | jq -r '.count // 0')
echo "🔒 Found $MIDDLEWARE_COUNT middleware classes"
echo

# 7. Generate summary report
echo "📋 Generating summary report..."
cat > storage/devtoolbox/daily/summary.md << EOF
# Daily Health Check Summary

**Date:** $(date)

## Quick Stats
- **Models:** $MODEL_COUNT total, $ORPHAN_MODELS without relationships
- **Routes:** Found $UNUSED_ROUTES unused routes
- **Services:** $SERVICE_COUNT registered
- **Container Bindings:** $BINDING_COUNT total
- **Middleware:** $MIDDLEWARE_COUNT classes
- **Slow Providers:** $SLOW_PROVIDERS (>100ms boot time)

## Environment
- Missing variables: $MISSING_VARS
- Extra variables: $EXTRA_VARS

## Recommendations
EOF

# Add recommendations based on findings
if [ "$UNUSED_ROUTES" -gt 5 ]; then
    echo "- 🧹 Consider cleaning up unused routes (found $UNUSED_ROUTES)" >> storage/devtoolbox/daily/summary.md
fi

if [ "$ORPHAN_MODELS" -gt 0 ]; then
    echo "- 🔗 Review models without relationships - they might need cleanup" >> storage/devtoolbox/daily/summary.md
fi

if [ "$MISSING_VARS" -gt 0 ] || [ "$EXTRA_VARS" -gt 0 ]; then
    echo "- ⚙️ Synchronize environment files to avoid configuration issues" >> storage/devtoolbox/daily/summary.md
fi

if [ "$SLOW_PROVIDERS" -gt 0 ]; then
    echo "- ⚡ Optimize slow service providers for better performance" >> storage/devtoolbox/daily/summary.md
fi

echo "✅ Health check complete! Summary saved to storage/devtoolbox/daily/summary.md"
echo
echo "📁 Detailed reports available in:"
echo "   - storage/devtoolbox/daily/about.json (Enhanced app overview)"
echo "   - storage/devtoolbox/daily/models.json"
echo "   - storage/devtoolbox/daily/unused-routes.json"
echo "   - storage/devtoolbox/daily/env-diff.json"
echo "   - storage/devtoolbox/daily/container-bindings.json (NEW!)"
echo "   - storage/devtoolbox/daily/providers.json (NEW!)"
echo "   - storage/devtoolbox/daily/summary.md"
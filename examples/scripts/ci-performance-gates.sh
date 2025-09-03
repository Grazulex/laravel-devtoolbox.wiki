#!/bin/bash

# Laravel Devtoolbox - CI/CD Performance Gates v1.5
# Performance gates for continuous integration and deployment

echo "🚀 Laravel Devtoolbox - CI/CD Performance Gates v1.5"
echo "===================================================="
date
echo

# Exit codes
EXIT_CODE=0

# Performance thresholds
MEMORY_THRESHOLD=80         # Memory usage percentage
SLOW_QUERY_THRESHOLD=5      # Number of slow queries
CACHE_HIT_THRESHOLD=85      # Cache hit ratio percentage
FAILED_JOBS_THRESHOLD=10    # Number of failed jobs

echo "📋 Performance Thresholds:"
echo "   Memory Usage: < ${MEMORY_THRESHOLD}%"
echo "   Slow Queries: < ${SLOW_QUERY_THRESHOLD} queries"
echo "   Cache Hit Ratio: > ${CACHE_HIT_THRESHOLD}%"
echo "   Failed Jobs: < ${FAILED_JOBS_THRESHOLD} jobs"
echo

# Memory usage gate
echo "🧠 Checking Memory Usage..."
MEMORY_OUTPUT=$(php artisan dev:performance:memory --format=json 2>/dev/null)
if [ $? -eq 0 ]; then
    MEMORY_USAGE=$(echo "$MEMORY_OUTPUT" | jq -r '.data.memory.usage_percentage // "0"' | sed 's/%//')
    MEMORY_INT=${MEMORY_USAGE%.*}
    
    if [ "$MEMORY_INT" -gt "$MEMORY_THRESHOLD" ]; then
        echo "❌ Memory usage too high: ${MEMORY_USAGE}% (threshold: ${MEMORY_THRESHOLD}%)"
        EXIT_CODE=1
    else
        echo "✅ Memory usage OK: ${MEMORY_USAGE}%"
    fi
else
    echo "⚠️ Could not check memory usage"
    EXIT_CODE=1
fi

# Slow queries gate
echo "📊 Checking for Slow Queries..."
SLOW_QUERIES_OUTPUT=$(php artisan dev:performance:slow-queries --format=json 2>/dev/null)
if [ $? -eq 0 ]; then
    SLOW_QUERIES=$(echo "$SLOW_QUERIES_OUTPUT" | jq -r '.data.slow_queries.count // 0')
    
    if [ "$SLOW_QUERIES" -gt "$SLOW_QUERY_THRESHOLD" ]; then
        echo "❌ Too many slow queries: $SLOW_QUERIES (threshold: $SLOW_QUERY_THRESHOLD)"
        EXIT_CODE=1
    else
        echo "✅ Slow queries OK: $SLOW_QUERIES"
    fi
else
    echo "⚠️ Could not check slow queries"
    EXIT_CODE=1
fi

# Cache hit ratio gate
echo "💾 Checking Cache Performance..."
CACHE_OUTPUT=$(php artisan dev:cache:analysis --format=json 2>/dev/null)
if [ $? -eq 0 ]; then
    CACHE_HIT_RATIO=$(echo "$CACHE_OUTPUT" | jq -r '.data.cache.hit_ratio // "0"' | sed 's/%//')
    CACHE_INT=${CACHE_HIT_RATIO%.*}
    
    if [ "$CACHE_INT" -lt "$CACHE_HIT_THRESHOLD" ]; then
        echo "❌ Cache hit ratio too low: ${CACHE_HIT_RATIO}% (threshold: ${CACHE_HIT_THRESHOLD}%)"
        EXIT_CODE=1
    else
        echo "✅ Cache performance OK: ${CACHE_HIT_RATIO}%"
    fi
else
    echo "⚠️ Could not check cache performance"
    EXIT_CODE=1
fi

# Failed jobs gate
echo "⚙️ Checking Queue Health..."
QUEUE_OUTPUT=$(php artisan dev:queue:analysis --format=json 2>/dev/null)
if [ $? -eq 0 ]; then
    FAILED_JOBS=$(echo "$QUEUE_OUTPUT" | jq -r '.data.failed_jobs.total_failed // 0')
    
    if [ "$FAILED_JOBS" -gt "$FAILED_JOBS_THRESHOLD" ]; then
        echo "❌ Too many failed jobs: $FAILED_JOBS (threshold: $FAILED_JOBS_THRESHOLD)"
        EXIT_CODE=1
    else
        echo "✅ Queue health OK: $FAILED_JOBS failed jobs"
    fi
else
    echo "⚠️ Could not check queue health"
    EXIT_CODE=1
fi

echo
if [ $EXIT_CODE -eq 0 ]; then
    echo "🎉 All performance gates passed!"
else
    echo "💥 Performance gates failed! Check the issues above."
fi

exit $EXIT_CODE

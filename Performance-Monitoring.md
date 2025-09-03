# ⚡ Performance Monitoring

Laravel Devtoolbox 1.5 introduces comprehensive performance monitoring capabilities to help you identify bottlenecks, optimize resource usage, and maintain application health.

## 🧠 Memory Analysis

### Basic Memory Monitoring

Analyze your application's memory usage patterns and get actionable recommendations.

```bash
# Quick memory check
php artisan dev:performance:memory

# Detailed memory breakdown
php artisan dev:performance:memory --detailed

# Monitor specific route
php artisan dev:performance:memory --route=dashboard
```

### Expected Output

```bash
🧠 Memory Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
| Current Usage    | 26.3 MB  | Good     |
| Peak Usage       | 26.35 MB |          |
| Memory Limit     | 512M     |          |
| Usage Percentage | 5.1%     | Good     |

💡 Recommendations
• Enable OPcache for better performance
• Consider increasing memory_limit for heavy operations
```

### Memory Analysis Options

- `--detailed` - Get comprehensive memory breakdown
- `--route=ROUTE` - Analyze memory for specific route
- `--format=json` - Export for monitoring tools
- `--output=FILE` - Save analysis to file

## 📊 Slow Query Detection

### Finding Performance Bottlenecks

Identify slow database queries and potential N+1 problems.

```bash
# Find queries slower than 1000ms (default)
php artisan dev:performance:slow-queries

# Custom threshold
php artisan dev:performance:slow-queries --threshold=500

# Include N+1 detection
php artisan dev:performance:slow-queries --duplicates
```

### Expected Output

```bash
📊 Database Query Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
| Total Queries        | 25       | Moderate |
| Slow Queries (>1000ms) | 3       | Warning  |
| Duplicate Queries    | 8        | Possible N+1 |

🐌 Slow Queries Detected
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. 1250 ms SELECT * FROM users WHERE status = ? ORDER BY created_at DESC
   Bindings: ["active"]

2. 1100 ms SELECT posts.*, users.name FROM posts JOIN users ON...
```

### Query Analysis Options

- `--threshold=MS` - Set custom slow query threshold
- `--duplicates` - Detect N+1 query problems
- `--route=ROUTE` - Analyze queries for specific route
- `--limit=NUM` - Limit number of results shown

## 💾 Cache Performance Analysis

### Cache Configuration Review

Analyze your cache setup and performance metrics.

```bash
# Analyze all cache drivers
php artisan dev:cache:analysis

# Focus on specific drivers
php artisan dev:cache:analysis --drivers=redis,file

# Get detailed recommendations
php artisan dev:cache:analysis --detailed --recommendations
```

### Expected Output

```bash
💾 Cache Configuration Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
| Default Driver   | redis        | Excellent |
| Available Stores | redis, file  |           |

🔴 Redis Cache Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
| Memory Usage | 45.2 MB    |
| Hit Ratio    | 87.3%      |
| Key Count    | 1,247      |

💡 Performance Recommendations
• Cache hit ratio is good (>85%)
• Consider implementing cache warming for critical data
```

### Cache Analysis Features

- Multi-driver support (Redis, File, Database, Memcached)
- Hit ratio analysis
- Memory usage tracking
- Performance recommendations

## ⚙️ Queue Performance Monitoring

### Queue Health Analysis

Monitor queue performance and identify failed job patterns.

```bash
# Complete queue analysis
php artisan dev:queue:analysis

# Focus on failed jobs
php artisan dev:queue:analysis --failed-jobs

# Analyze slow job patterns
php artisan dev:queue:analysis --slow-jobs
```

### Expected Output

```bash
⚙️ Queue Configuration
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
| Default Connection | redis        | Excellent |
| Failed Job Driver  | database     | Good      |
| Max Tries          | 3            |           |

📊 Queue Statistics
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
| Pending Jobs   | 12          |
| Failed Jobs    | 3           |

❌ Failed Jobs Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Exception Patterns:
• TimeoutException: 2 times
• ConnectionException: 1 time

💡 Queue Optimization Recommendations
• Monitor queue worker memory usage
• Implement proper job retry logic
• Consider job batching for related tasks
```

## 🔄 Automation & Monitoring

### Daily Performance Scripts

Create automated performance monitoring workflows:

```bash
#!/bin/bash
# daily-performance-check.sh

echo "=== Daily Performance Report ==="
echo "Date: $(date)"

# Memory analysis
php artisan dev:performance:memory --format=json > storage/reports/memory-$(date +%Y%m%d).json

# Cache analysis
php artisan dev:cache:analysis --detailed

# Queue health check
php artisan dev:queue:analysis --failed-jobs

# Generate summary
MEMORY_USAGE=$(php artisan dev:performance:memory --format=json | jq -r '.data.memory.usage_percentage')
echo "Memory Usage: ${MEMORY_USAGE}%"
```

### CI/CD Performance Gates

Integrate performance checks into your deployment pipeline:

```bash
#!/bin/bash
# performance-gates.sh

# Memory usage gate
MEMORY_USAGE=$(php artisan dev:performance:memory --format=json | jq -r '.data.memory.usage_percentage')
if [ "${MEMORY_USAGE%.*}" -gt 80 ]; then
  echo "❌ Memory usage too high: ${MEMORY_USAGE}%"
  exit 1
fi

# Failed jobs gate
FAILED_JOBS=$(php artisan dev:queue:analysis --format=json | jq -r '.data.failed_jobs.total_failed // 0')
if [ "$FAILED_JOBS" -gt 10 ]; then
  echo "❌ Too many failed jobs: $FAILED_JOBS"
  exit 1
fi

echo "✅ Performance gates passed"
```

## 📈 Integration with Monitoring Tools

### Prometheus Metrics Export

Export performance metrics for Prometheus monitoring:

```bash
# Export memory metrics
php artisan dev:performance:memory --format=json | jq -r '
  "# Memory metrics",
  "laravel_memory_usage_bytes " + (.data.memory.current_usage | gsub("[^0-9.]"; "") | tonumber * 1024 * 1024 | tostring),
  "laravel_memory_peak_bytes " + (.data.memory.peak_usage | gsub("[^0-9.]"; "") | tonumber * 1024 * 1024 | tostring),
  "laravel_memory_usage_percentage " + (.data.memory.usage_percentage | tostring)
'
```

### Grafana Dashboard Data

Generate structured data for Grafana dashboards:

```bash
{
  "memory": $(php artisan dev:performance:memory --format=json),
  "cache": $(php artisan dev:cache:analysis --format=json),
  "queue": $(php artisan dev:queue:analysis --format=json),
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
} | jq '.'
```

## 🎯 Best Practices

### Regular Monitoring Schedule

1. **Daily**: Memory usage and failed jobs
2. **Weekly**: Slow query analysis and cache performance
3. **Monthly**: Comprehensive performance review

### Performance Thresholds

- **Memory Usage**: < 80% of limit
- **Query Time**: < 1000ms for most queries
- **Cache Hit Ratio**: > 85%
- **Failed Jobs**: < 5% of total jobs

### Optimization Tips

- Use `--format=json` for automated monitoring
- Set up alerts based on performance thresholds
- Combine with existing monitoring solutions
- Regular performance baseline reviews

## 🔗 Related Commands

- [`dev:about+`](Commands-Reference#devabout) - Application overview with performance metrics
- [`dev:sql:trace`](Commands-Reference#devsqltrace) - SQL query tracing
- [`dev:sql:duplicates`](Commands-Reference#devsqlduplicates) - N+1 query detection
- [`dev:providers:timeline`](Commands-Reference#devproviderstimeline) - Service provider performance

## 📚 Additional Resources

- [Examples](Examples) - Practical usage examples
- [Export & Automation](Export-Automation) - CI/CD integration patterns
- [Output Formats](Output-Formats) - Data export options

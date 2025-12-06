# Study Case 06: CronJob

## 🎯 Tujuan Pembelajaran

Memahami scheduled jobs di Kubernetes:

- **CronJob** - Scheduled jobs dengan cron syntax
- **Job** - One-time task execution
- **Job History** - successfulJobsHistoryLimit & failedJobsHistoryLimit
- **Concurrency Policy** - Bagaimana handle overlapping jobs

## 📚 Konsep

### CronJob

CronJob membuat Jobs secara scheduled berdasarkan cron syntax.

### Cron Syntax

```
┌───────────── minute (0 - 59)
│ ┌───────────── hour (0 - 23)
│ │ ┌───────────── day of month (1 - 31)
│ │ │ ┌───────────── month (1 - 12)
│ │ │ │ ┌───────────── day of week (0 - 6) (Sunday to Saturday)
│ │ │ │ │
* * * * *
```

Examples:

- `*/5 * * * *` - Every 5 minutes
- `0 * * * *` - Every hour
- `0 0 * * *` - Every day at midnight
- `0 0 * * 0` - Every Sunday at midnight

### Concurrency Policy

- **Allow** - Allow concurrent jobs (default)
- **Forbid** - Skip new job if previous still running
- **Replace** - Replace currently running job

## 🚀 Deploy

### 1. Deploy CronJobs

```bash
kubectl apply -f study-cases/06-cronjob/
```

### 2. Cek Status

```bash
# List cronjobs
kubectl get cronjobs

# List jobs
kubectl get jobs

# List pods
kubectl get pods
```

## 🧪 Testing

### Watch CronJobs

```bash
# Watch cronjobs
kubectl get cronjobs -w

# Watch jobs
kubectl get jobs -w

# Watch pods
kubectl get pods -w
```

### Manual Trigger

```bash
# Create job from cronjob
kubectl create job --from=cronjob/report-generator manual-report-1

# Watch job
kubectl get jobs -w

# Check logs
kubectl logs job/manual-report-1
```

### Check Job Logs

```bash
# Get job pods
kubectl get pods -l job-name=<job-name>

# View logs
kubectl logs <pod-name>

# Or directly from job
kubectl logs job/<job-name>
```

## 📊 Monitoring

### CronJob Details

```bash
kubectl describe cronjob report-generator
```

### Job History

```bash
# List all jobs
kubectl get jobs

# Jobs from specific cronjob
kubectl get jobs -l cronjob=report-generator

# Sort by creation time
kubectl get jobs --sort-by=.metadata.creationTimestamp
```

### Last Schedule Time

```bash
kubectl get cronjob report-generator -o jsonpath='{.status.lastScheduleTime}'
```

### Active Jobs

```bash
kubectl get cronjob report-generator -o jsonpath='{.status.active}'
```

## 🔍 Explore

### Different Schedules

Edit `report-generator.yaml`:

```yaml
# Every minute
schedule: "*/1 * * * *"

# Every 5 minutes
schedule: "*/5 * * * *"

# Every hour
schedule: "0 * * * *"

# Every day at 2 AM
schedule: "0 2 * * *"
```

### Concurrency Policy

Edit `report-generator.yaml`:

```yaml
spec:
  concurrencyPolicy: Forbid # Skip if previous job still running
```

Test dengan job yang lama:

```yaml
containers:
  - name: report-generator
    command:
      - /bin/sh
      - -c
      - |
        echo "Starting long job..."
        sleep 300  # 5 minutes
        echo "Job completed"
```

### Job History Limits

```yaml
spec:
  successfulJobsHistoryLimit: 5 # Keep 5 successful jobs
  failedJobsHistoryLimit: 3 # Keep 3 failed jobs
```

### Suspend CronJob

```bash
# Suspend
kubectl patch cronjob report-generator -p '{"spec":{"suspend":true}}'

# Resume
kubectl patch cronjob report-generator -p '{"spec":{"suspend":false}}'
```

## 🧪 Test Scenarios

### Scenario 1: Successful Job

```bash
kubectl apply -f study-cases/06-cronjob/report-generator.yaml
kubectl get jobs -w
kubectl logs job/<job-name>
```

### Scenario 2: Failed Job

Edit `backup-job.yaml`, buat command yang fail:

```yaml
command:
  - /bin/sh
  - -c
  - exit 1 # Force fail
```

Apply dan watch:

```bash
kubectl apply -f study-cases/06-cronjob/backup-job.yaml
kubectl get jobs -w
```

Job akan retry sesuai `backoffLimit`.

### Scenario 3: Long Running Job

Edit schedule jadi `*/1 * * * *` (every minute) dan command jadi sleep 120 (2 minutes).

Dengan `concurrencyPolicy: Forbid`, job kedua akan di-skip.

## 🧹 Cleanup

```bash
kubectl delete -f study-cases/06-cronjob/

# Delete all jobs
kubectl delete jobs --all
```

## 🐛 Troubleshooting

### CronJob Not Running

```bash
# Cek cronjob
kubectl describe cronjob <cronjob-name>

# Cek schedule
kubectl get cronjob <cronjob-name> -o yaml | grep schedule

# Cek suspend status
kubectl get cronjob <cronjob-name> -o jsonpath='{.spec.suspend}'
```

### Job Failed

```bash
# Cek job status
kubectl describe job <job-name>

# Cek pod logs
kubectl logs job/<job-name>

# Cek events
kubectl get events --sort-by=.metadata.creationTimestamp | grep <job-name>
```

### Too Many Jobs

```bash
# Delete old jobs
kubectl delete jobs --field-selector status.successful=1

# Or delete all
kubectl delete jobs --all
```

### Job Stuck

```bash
# Delete job
kubectl delete job <job-name>

# Force delete
kubectl delete job <job-name> --force --grace-period=0
```

## 📝 Key Takeaways

1. **CronJob** untuk scheduled tasks
2. **Cron syntax** sama dengan Linux cron
3. **Concurrency policy** control overlapping jobs
4. **Job history limits** prevent too many old jobs
5. **Manual trigger** dengan `kubectl create job --from=cronjob`

## 🎓 Next Steps

Lanjut ke **07-monitoring** untuk belajar metrics & logging dengan Prometheus.

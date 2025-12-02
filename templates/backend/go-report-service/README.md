# Go Report Service

A lightweight, stateless Go service designed for CPU-intensive report generation and autoscaling tests in Kubernetes.

## Features

- Pure Go standard library (no external dependencies)
- CPU-intensive workload simulation
- Statistical computations (sum, average, max, min)
- Request logging with duration tracking
- Production-ready Docker image

## API Endpoints

### GET /health

Health check endpoint.

**Response:**

```json
{
  "status": "ok"
}
```

### POST /report

Generate a report with CPU-intensive computation.

**Request:**

```json
{
  "items": [10, 20, 30, 40, 50],
  "iterations": 1000000
}
```

**Response:**

```json
{
  "sum": 150,
  "average": 30,
  "max": 50,
  "min": 10,
  "count": 5,
  "duration_ms": 245
}
```

## Usage

### Local Development

```bash
go run .
```

### Docker Build & Run

```bash
docker build -t go-report-service:latest .
docker run -p 8080:8080 go-report-service:latest
```

### Example Requests

**Health Check:**

```bash
curl http://localhost:8080/health
```

**Generate Report (Light Load):**

```bash
curl -X POST http://localhost:8080/report \
  -H "Content-Type: application/json" \
  -d '{
    "items": [1, 2, 3, 4, 5],
    "iterations": 100000
  }'
```

**Generate Report (Heavy Load):**

```bash
curl -X POST http://localhost:8080/report \
  -H "Content-Type: application/json" \
  -d '{
    "items": [10, 20, 30, 40, 50, 60, 70, 80, 90, 100],
    "iterations": 5000000
  }'
```

## Kubernetes Autoscaling

This service is designed for testing Horizontal Pod Autoscaler (HPA) in Kubernetes.

### Key Characteristics:

- **CPU-Intensive**: The `iterations` parameter controls CPU load
- **Stateless**: No database or persistent storage required
- **Predictable Load**: Consistent CPU usage per request based on iterations
- **Observable**: Logs request duration for monitoring

### Autoscaling Strategy:

1. Deploy with resource limits (e.g., 100m-500m CPU)
2. Configure HPA based on CPU utilization (e.g., target 70%)
3. Send concurrent requests with varying `iterations` values
4. Monitor pod scaling behavior

### Example Load Test:

```bash
# Generate sustained load
for i in {1..100}; do
  curl -X POST http://localhost:8080/report \
    -H "Content-Type: application/json" \
    -d '{"items": [1,2,3,4,5], "iterations": 3000000}' &
done
```

### Recommended Iterations Values:

- **Light**: 100,000 - 500,000 (~10-50ms)
- **Medium**: 1,000,000 - 3,000,000 (~100-300ms)
- **Heavy**: 5,000,000+ (~500ms+)

Adjust based on your cluster's CPU resources and desired scaling behavior.

# Quick Start Guide

## Local Development

1. **Install dependencies:**

   ```bash
   pnpm install
   ```

2. **Set up environment variables:**

   ```bash
   cp .env.example .env
   ```

   Edit `.env` and set your API base URL:

   ```
   VITE_API_BASE_URL=http://localhost:8080
   ```

3. **Run development server:**
   ```bash
   pnpm dev
   ```
   App runs at: http://localhost:3000

## Docker

### Build Image

```bash
docker build -t react-user-ui:latest .
```

### Run Container

```bash
docker run -p 8080:80 react-user-ui:latest
```

App runs at: http://localhost:8080

## Kubernetes

### Deploy to Kubernetes

```bash
kubectl apply -f k8s-deployment.yaml
```

### Check Status

```bash
kubectl get pods -l app=react-user-ui
kubectl get svc react-user-ui
```

### Access Application

```bash
kubectl port-forward svc/react-user-ui 8080:80
```

App runs at: http://localhost:8080

## Testing the Application

1. Navigate to `/login`
2. Enter credentials (backend must be running)
3. After successful login, you'll be redirected to `/profile`
4. Update your name and avatar URL
5. Click "Update Profile" to save changes

## Backend API Requirements

The app expects these endpoints:

- `POST /api/login` - Authentication
- `GET /api/profile` - Fetch user profile (requires Bearer token)
- `PUT /api/profile` - Update user profile (requires Bearer token)

See README.md for detailed API specifications.

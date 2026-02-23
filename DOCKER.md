# Docker Setup for Todo Application

## Files Added
- **Dockerfile** - Defines the container image for your todo app
- **docker-compose.yml** - Orchestration file to easily run the application with volumes
- **.dockerignore** - Specifies files to exclude from the Docker build context

## Quick Start

### Option 1: Using Docker Compose (Recommended)
```bash
# Build and start the application
docker-compose up -d

# View logs
docker-compose logs -f

# Stop the application
docker-compose down
```

### Option 2: Using Docker CLI

```bash
# Build the image
docker build -t todo-app:latest .

# Run the container
docker run -d \
  --name todo-app \
  -p 3000:3000 \
  -v $(pwd)/todos.json:/app/todos.json \
  -v $(pwd)/users.json:/app/users.json \
  -v $(pwd)/sessions.json:/app/sessions.json \
  todo-app:latest

# View logs
docker logs -f todo-app

# Stop the container
docker stop todo-app
docker rm todo-app
```

## Docker Configuration Details

### Dockerfile
- **Base Image**: node:18-alpine (lightweight Node.js image)
- **Port**: 3000 (exposed)
- **Health Check**: Configured to verify app is running
- **Production Mode**: Only installs production dependencies

### docker-compose.yml
- **Service**: todo-app
- **Port Mapping**: localhost:3000 → container:3000
- **Volumes**: Mounts JSON data files to persist data
- **Restart Policy**: Container auto-restarts on failure
- **Network**: Creates isolated todo-network

## Accessing the Application
Once running, access the app at: **http://localhost:3000**

## Notes
- Data files (todos.json, users.json, sessions.json) are mounted as volumes to persist data between container restarts
- The application runs in production mode inside the container
- Container includes health checks to monitor application status

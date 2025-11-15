# Node 22 Alpine Monorepo - Fastify Hello World

A simple NPM monorepo using Node.js 22 Alpine with Fastify and TypeScript.

## Features

- TypeScript compilation (TS -> JS, targeting ES5)
- NPM workspaces for monorepo management
- Multi-stage Docker build for optimized production images
- Fastify web server with type safety

## Structure

```
node-22-alpine-mono-repo-v1/
├── packages/
│   ├── shared/          # Shared TypeScript utilities
│   │   ├── src/         # TypeScript source
│   │   └── dist/        # Compiled JavaScript (ES5)
│   └── server/          # Fastify server
│       ├── src/         # TypeScript source
│       └── dist/        # Compiled JavaScript (ES5)
├── Dockerfile           # Multi-stage build
├── docker-compose.yml
├── tsconfig.json        # Base TypeScript config
└── package.json         # Root workspace config
```

## Local Development

### Install dependencies
```bash
npm install
```

### Build TypeScript
```bash
npm run build
```

### Run the server
```bash
npm run dev
```

The server will be available at `http://localhost:3000`

## Docker

### Build and run with Docker
```bash
docker build -t fastify-monorepo .
docker run -p 3000:3000 fastify-monorepo
```

### Using Docker Compose
```bash
docker-compose up
```

## API Endpoints

- `GET /` - Hello World with timestamp
- `GET /health` - Health check endpoint

## Packages

- **@mono/shared**: Shared utilities used across packages
- **@mono/server**: Fastify server application

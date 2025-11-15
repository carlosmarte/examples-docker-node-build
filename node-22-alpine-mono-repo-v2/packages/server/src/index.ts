import Fastify from 'fastify';
import { getGreeting, getTimestamp } from '@mono/shared';

const fastify = Fastify({
  logger: true
});

// Hello World route
fastify.get('/', async () => {
  return {
    message: getGreeting(),
    timestamp: getTimestamp(),
    environment: process.env.NODE_ENV || 'development'
  };
});

// Health check route
fastify.get('/health', async () => {
  return { status: 'ok', timestamp: getTimestamp() };
});

// Start server
const start = async (): Promise<void> => {
  try {
    const port = parseInt(process.env.PORT || '3000', 10);
    const host = process.env.HOST || '0.0.0.0';

    await fastify.listen({ port, host });
    console.log(`Server listening on ${host}:${port}`);
  } catch (err) {
    fastify.log.error(err);
    process.exit(1);
  }
};

start();

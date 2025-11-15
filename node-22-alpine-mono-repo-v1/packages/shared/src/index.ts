export function getGreeting(name: string = 'World'): string {
  return `Hello, ${name}!`;
}

export function getTimestamp(): string {
  return new Date().toISOString();
}

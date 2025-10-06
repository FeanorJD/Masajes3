#!/bin/bash
if [ -d "client" ]; then
  echo "Building from client directory..."
  cd client && npx vite build --outDir ../dist/public --emptyOutDir
else
  echo "Client directory not found, building from root..."
  npx vite build --config vite.config.vercel.ts
fi

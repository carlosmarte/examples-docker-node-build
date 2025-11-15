#!/bin/sh
set -e

echo "Installing packages independently..."

# Find all workspace packages based on root package.json
WORKSPACE_DIRS=$(find packages -maxdepth 1 -mindepth 1 -type d | sort)

for dir in $WORKSPACE_DIRS; do
  if [ -f "$dir/package.json" ]; then
    echo ""
    echo "Processing $dir..."

    # Add workspaces: [] to the package.json if it doesn't exist
    # Using node to safely modify JSON
    node -e "
      const fs = require('fs');
      const path = '$dir/package.json';
      const pkg = JSON.parse(fs.readFileSync(path, 'utf8'));

      // Add empty workspaces array if not present
      if (!pkg.workspaces) {
        pkg.workspaces = [];
      }

      fs.writeFileSync(path, JSON.stringify(pkg, null, 2) + '\n');
      console.log('  ✓ Added workspaces: [] to $dir/package.json');
    "

    # Install dependencies in the package directory
    if [ "$NODE_ENV" = "production" ]; then
      echo "  Installing production dependencies in $dir..."
      cd "$dir"
      npm install --omit=dev
      cd - > /dev/null
      echo "  ✓ Installed production dependencies for $dir"
    else
      echo "  Installing all dependencies in $dir..."
      cd "$dir"
      npm install
      cd - > /dev/null
      echo "  ✓ Installed dependencies for $dir"
    fi
  fi
done

echo ""
echo "✓ All packages installed successfully!"

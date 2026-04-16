#!/bin/bash
# Patch zod-prisma-types to use rmSync instead of deprecated rmdirSync
FILE="node_modules/zod-prisma-types/dist/classes/directoryHelper.js"
if [ -f "$FILE" ]; then
  # Works on both macOS and Linux
  sed -i 's/fs_1.default.rmdirSync(path, { recursive: true });/fs_1.default.rmSync(path, { recursive: true, force: true });/' "$FILE" 2>/dev/null || \
  sed -i '' 's/fs_1.default.rmdirSync(path, { recursive: true });/fs_1.default.rmSync(path, { recursive: true, force: true });/' "$FILE"
  echo "Patched zod-prisma-types directoryHelper.js"
else
  echo "zod-prisma-types not found, skipping patch"
fi

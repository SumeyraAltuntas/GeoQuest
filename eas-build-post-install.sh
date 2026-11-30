#!/bin/bash
# Fix EACCES error: patch @expo/image-utils to use /tmp instead of .expo/web
CACHE_FILE="node_modules/@expo/image-utils/build/Cache.js"
if [ -f "$CACHE_FILE" ]; then
  sed -i 's|".expo", "web"|"/tmp", "expo-image-cache"|g' "$CACHE_FILE"
  mkdir -p /tmp/expo-image-cache
  echo "✅ Patched image-utils cache to /tmp/expo-image-cache"
else
  echo "⚠️ Cache.js not found"
fi

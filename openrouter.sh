#!/bin/bash
# Usage: ./openrouter.sh <image_file>
# Automatically detects macOS/Linux and converts the image to base64

if [ -z "$1" ]; then
  echo "Usage: $0 <image_file>"
  echo ""
  echo "Examples:"
  echo "  $0 photo.jpg"
  echo "  $0 screenshot.png"
  exit 1
fi

IMAGE_FILE="$1"

# Check if file exists
if [ ! -f "$IMAGE_FILE" ]; then
  echo "Error: File '$IMAGE_FILE' not found."
  exit 1
fi

# Get file extension
FILENAME=$(basename "$IMAGE_FILE")
EXTENSION=${FILENAME##*.}
EXTENSION_LOWER=$(echo "$EXTENSION" | tr '[:upper:]' '[:lower:]')

# Determine MIME type based on extension
case "$EXTENSION_LOWER" in
  jpg|jpeg)
    MIME_TYPE="image/jpeg"
    ;;
  png)
    MIME_TYPE="image/png"
    ;;
  *)
    echo "Error: Unsupported file type '$EXTENSION'. Use JPG or PNG."
    exit 1
    ;;
esac

# Detect OS and encode image to base64
if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS (BSD base64 - no -w option, outputs with newlines)
  BASE64_CONTENT=$(base64 -i "$IMAGE_FILE" | tr -d '\n')
else
  # Linux (GNU base64 - use -w 0 to disable wrapping)
  BASE64_CONTENT=$(base64 -w 0 -i "$IMAGE_FILE")
fi

# Validate base64
if [ -z "$BASE64_CONTENT" ]; then
  echo "Error: Failed to encode image to base64."
  exit 1
fi

curl https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "google/gemini-2.5-flash-image",
    "messages": [
      {
        "role": "user",
        "content": [
          {"type": "text", "text": "Describe what is in this image"},
          {"type": "image_url", "image_url": {"url": "data:'$MIME_TYPE';base64,'$BASE64_CONTENT'"}}
        ]
      }
    ],
    "modalities": ["image", "text"]
  }'

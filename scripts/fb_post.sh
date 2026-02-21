#!/usr/bin/env bash
# Post to a Facebook Page via the Graph API (Meta Business Suite).
# Usage:
#   fb_post.sh --message "caption text"
#   fb_post.sh --message "caption text" --image /path/to/image.jpg
#
# Required env vars:
#   FB_PAGE_ID        – numeric Page ID
#   FB_PAGE_TOKEN     – long-lived Page Access Token

set -euo pipefail

MESSAGE=""
IMAGE=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --message) MESSAGE="$2"; shift 2 ;;
    --image)   IMAGE="$2";   shift 2 ;;
    *) echo "Unknown arg: $1" >&2; exit 1 ;;
  esac
done

if [[ -z "$MESSAGE" ]]; then
  echo "Error: --message is required" >&2
  exit 1
fi

if [[ -z "${FB_PAGE_ID:-}" || -z "${FB_PAGE_TOKEN:-}" ]]; then
  echo "Error: FB_PAGE_ID and FB_PAGE_TOKEN env vars must be set." >&2
  echo "Set them in ~/.openclaw/credentials/facebook.env" >&2
  exit 1
fi

API="https://graph.facebook.com/v22.0"

if [[ -n "$IMAGE" ]]; then
  # Photo post
  if [[ ! -f "$IMAGE" ]]; then
    echo "Error: image file not found: $IMAGE" >&2
    exit 1
  fi
  RESPONSE=$(curl -s -X POST "$API/${FB_PAGE_ID}/photos" \
    -F "message=${MESSAGE}" \
    -F "source=@${IMAGE}" \
    -F "access_token=${FB_PAGE_TOKEN}")
else
  # Text-only post
  RESPONSE=$(curl -s -X POST "$API/${FB_PAGE_ID}/feed" \
    -F "message=${MESSAGE}" \
    -F "access_token=${FB_PAGE_TOKEN}")
fi

# Check for errors
if echo "$RESPONSE" | grep -q '"error"'; then
  echo "Facebook API error:" >&2
  echo "$RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$RESPONSE" >&2
  exit 1
fi

POST_ID=$(echo "$RESPONSE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('post_id', d.get('id', 'unknown')))" 2>/dev/null || echo "unknown")
echo "Posted successfully. Post ID: $POST_ID"

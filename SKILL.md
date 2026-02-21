---
name: facebook-poster
description: "Post content to a Facebook Page via Meta Business Suite (Graph API). Use when a user wants to post to Facebook, publish a poster or image to their Facebook Page, create a Facebook post, share content on Facebook, or asks to 'post this on Facebook.' Also triggers on 'Meta Business Suite,' 'FB post,' or 'publish to Facebook.' Handles image+caption posts, text-only posts, and caption generation with user confirmation before posting."
---

# Facebook Poster

Post images and text to a Facebook Page using the Meta Graph API.

## Prerequisites

Two env vars must exist in `~/.openclaw/credentials/facebook.env`:

```
FB_PAGE_ID=123456789
FB_PAGE_TOKEN=EAAxxxxxxx...
```

If missing, guide the user through setup (see [references/setup-guide.md](references/setup-guide.md)).

Source the credentials before calling the script:

```bash
source ~/.openclaw/credentials/facebook.env
```

## Workflow

### 1. Receive Content
The user sends an image (poster, graphic, photo) and/or text in chat. If an image is attached, save it to a temporary path.

### 2. Generate Caption
If the user hasn't provided a caption:
- Analyze the image content and context
- Generate a platform-appropriate Facebook caption
- Keep it concise, engaging, and aligned with the page's tone
- Include relevant hashtags if appropriate
- Include a call-to-action when suitable

### 3. Confirm with User
**Always confirm before posting.** Present the caption and ask:

> Here's the caption I've drafted for your Facebook post:
>
> "[caption text]"
>
> Want me to post this, or would you like to change anything?

Wait for explicit approval. Never post without confirmation.

### 4. Post to Facebook

**Image post:**
```bash
source ~/.openclaw/credentials/facebook.env
scripts/fb_post.sh --message "caption text" --image /path/to/image.jpg
```

**Text-only post:**
```bash
source ~/.openclaw/credentials/facebook.env
scripts/fb_post.sh --message "caption text"
```

### 5. Confirm Success
Report the result back to the user with the Post ID.

## Error Handling

- If credentials are missing, walk through [references/setup-guide.md](references/setup-guide.md)
- If the token is expired, instruct the user to generate a new long-lived token in Meta Business Suite
- If the API returns an error, show the error message and suggest fixes

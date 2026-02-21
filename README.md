# Facebook Poster — OpenClaw Skill

Post to your Facebook Page directly from WhatsApp. Send your OpenClaw bot a poster or image, it generates a caption, confirms it with you, and publishes to your Facebook Page via the Meta Graph API.

## How It Works

```
WhatsApp Group Chat → Send poster to bot → Bot drafts caption → You approve → Posted to Facebook Page
```

1. **Send** — Drop a poster or image in your WhatsApp chat with OpenClaw and say "post this on Facebook"
2. **Caption** — The bot analyzes the image and generates a platform-appropriate caption with hashtags and a call-to-action
3. **Confirm** — The bot sends the draft caption back to you for approval. Edit it or approve as-is
4. **Publish** — On approval, the bot posts the image and caption to your Facebook Page through the Meta Graph API
5. **Done** — The bot confirms the post went live with the Post ID

## Installation

Copy the skill folder into your OpenClaw skills directory:

```bash
cp -r facebook-poster ~/.openclaw/skills/
```

Verify it's detected:

```bash
openclaw skills list | grep facebook
```

## Setup

You need a **Page ID** and **Page Access Token** from Meta Business Suite.

### 1. Get Your Page ID

- Go to [Meta Business Suite](https://business.facebook.com) → **Settings** → **Business info**
- Or: Facebook Page → **About** → **Page transparency** → Page ID

### 2. Create a Meta App

1. Go to [developers.facebook.com/apps](https://developers.facebook.com/apps/)
2. **Create App** → choose **Business** type
3. Name it (e.g., "OpenClaw Poster") and link to your Business
4. Under **Add Products**, add **Facebook Login for Business**

### 3. Generate a Page Access Token

1. Go to [Graph API Explorer](https://developers.facebook.com/tools/explorer/)
2. Select your App
3. Click **Get Token** → **Get Page Access Token**
4. Select your Page
5. Grant permissions: `pages_manage_posts`, `pages_read_engagement`

**For a permanent token** (recommended), exchange the short-lived token:

```bash
# Step 1: Exchange for long-lived user token
curl -s "https://graph.facebook.com/v22.0/oauth/access_token?\
grant_type=fb_exchange_token&\
client_id=YOUR_APP_ID&\
client_secret=YOUR_APP_SECRET&\
fb_exchange_token=SHORT_LIVED_TOKEN"

# Step 2: Get permanent page token
curl -s "https://graph.facebook.com/v22.0/me/accounts?access_token=LONG_LIVED_USER_TOKEN"
```

### 4. Save Credentials

```bash
mkdir -p ~/.openclaw/credentials
cat > ~/.openclaw/credentials/facebook.env << 'EOF'
FB_PAGE_ID=your_page_id
FB_PAGE_TOKEN=your_page_access_token
EOF
chmod 600 ~/.openclaw/credentials/facebook.env
```

### 5. Test

```bash
source ~/.openclaw/credentials/facebook.env
curl -s "https://graph.facebook.com/v22.0/${FB_PAGE_ID}?fields=name&access_token=${FB_PAGE_TOKEN}"
```

You should see your page name in the response.

## File Structure

```
facebook-poster/
├── SKILL.md                    # Skill instructions for OpenClaw
├── scripts/
│   └── fb_post.sh              # Graph API posting script (image + text)
└── references/
    └── setup-guide.md          # Detailed token setup walkthrough
```

## Usage Examples

**From WhatsApp:**
- *"Post this on Facebook"* (with image attached)
- *"Publish this poster to our page"*
- *"Create a Facebook post for this"*

**What the bot says back:**
> Here's the caption I've drafted for your Facebook post:
>
> "Join us this Saturday for our community cleanup event! Together we can make a difference. #Community #Volunteer #GetInvolved"
>
> Want me to post this, or would you like to change anything?

## Requirements

- [OpenClaw](https://docs.openclaw.ai) with WhatsApp channel linked
- Meta App with `pages_manage_posts` permission
- Facebook Page managed via Meta Business Suite

## Troubleshooting

| Error | Fix |
|-------|-----|
| `Requires pages_manage_posts permission` | Re-authorize the app with correct permissions in Graph API Explorer |
| `Error validating access token` | Token expired — regenerate using the steps above |
| `FB_PAGE_ID and FB_PAGE_TOKEN env vars must be set` | Create `~/.openclaw/credentials/facebook.env` with your credentials |

## License

MIT

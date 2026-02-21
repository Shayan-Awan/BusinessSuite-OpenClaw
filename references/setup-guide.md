# Facebook Page API Setup via Meta Business Suite

## Step 1: Get Your Page ID

1. Go to your Facebook Page
2. Click **About** → scroll to **Page transparency**
3. Your **Page ID** is the numeric ID listed there
4. Or: go to Meta Business Suite → Settings → Business info — the Page ID is shown there

## Step 2: Create a Meta App (if you don't have one)

1. Go to https://developers.facebook.com/apps/
2. Click **Create App** → choose **Business** type
3. Name it (e.g., "OpenClaw Poster") and link it to your Business
4. Under **Add Products**, add **Facebook Login for Business**

## Step 3: Generate a Page Access Token

### Quick method (short-lived, good for testing):
1. Go to https://developers.facebook.com/tools/explorer/
2. Select your App
3. Click **Get Token** → **Get Page Access Token**
4. Select your Page
5. Grant permissions: `pages_manage_posts`, `pages_read_engagement`
6. Copy the token

### Long-lived token (recommended for production):
1. Get the short-lived token above
2. Exchange it for a long-lived token:

```bash
curl -s "https://graph.facebook.com/v22.0/oauth/access_token?\
grant_type=fb_exchange_token&\
client_id=YOUR_APP_ID&\
client_secret=YOUR_APP_SECRET&\
fb_exchange_token=SHORT_LIVED_TOKEN"
```

3. Then get the permanent page token:

```bash
curl -s "https://graph.facebook.com/v22.0/me/accounts?access_token=LONG_LIVED_USER_TOKEN"
```

The `access_token` in the response for your page is a **permanent** page token (it won't expire).

## Step 4: Save Credentials

```bash
mkdir -p ~/.openclaw/credentials
cat > ~/.openclaw/credentials/facebook.env << 'EOF'
FB_PAGE_ID=YOUR_PAGE_ID_HERE
FB_PAGE_TOKEN=YOUR_PAGE_TOKEN_HERE
EOF
chmod 600 ~/.openclaw/credentials/facebook.env
```

## Step 5: Test

```bash
source ~/.openclaw/credentials/facebook.env
curl -s "https://graph.facebook.com/v22.0/${FB_PAGE_ID}?fields=name&access_token=${FB_PAGE_TOKEN}"
```

You should see your page name in the response.

## Required Permissions

- `pages_manage_posts` — publish posts
- `pages_read_engagement` — read post metrics (optional)

## Troubleshooting

- **"(#200) Requires pages_manage_posts permission"** — Re-authorize the app with correct permissions
- **"Error validating access token"** — Token expired, regenerate it
- **"(#100) The parameter url is required"** — Image file path issue, check the file exists

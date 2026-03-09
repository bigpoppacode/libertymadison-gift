#!/bin/bash
set -e

PROJ_DIR="$(cd "$(dirname "$0")" && pwd)"
IMG_DIR="$PROJ_DIR/public/images"

echo "🎙️ Setting up Liberty Madison gift site..."
echo ""

# Step 1: Install dependencies
echo "📦 Installing dependencies..."
cd "$PROJ_DIR"
npm install
echo "✅ Dependencies installed"
echo ""

# Step 2: Hero cutout (background removal)
echo "🖼️ Removing background from hero photo..."
cd "$IMG_DIR"
rembg i libertymadison-1.jpg hero-cutout.png
echo "✅ hero-cutout.png created"
echo ""

# Step 3: OG image (1280x720 social sharing image)
echo "🎨 Creating OG image..."
FONT="/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
FONT_REG="/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"

ffmpeg -y \
  -f lavfi -i "color=c=0x08080A:s=1280x720:d=1" \
  -i "$IMG_DIR/hero-cutout.png" \
  -filter_complex "\
    [1:v]scale=-1:680[photo];\
    [0:v][photo]overlay=x=W-overlay_w+60:y=(H-overlay_h)/2+20[bg];\
    [bg]drawtext=fontfile=${FONT}:text='LIBERTY':fontcolor=0x00C9FF:fontsize=100:x=60:y=200[t1];\
    [t1]drawtext=fontfile=${FONT}:text='MADISON':fontcolor=0x00C9FF:fontsize=100:x=60:y=310[t2];\
    [t2]drawbox=x=60:y=430:w=360:h=2:color=0x00C9FF@0.6:t=fill[line];\
    [line]drawtext=fontfile=${FONT_REG}:text='Tech . Press . PropTech':fontcolor=0x8A8A94:fontsize=26:x=60:y=455[out]\
  " \
  -map "[out]" -frames:v 1 -update 1 "$IMG_DIR/og-image.png"

echo "✅ og-image.png created"
echo ""

# Step 4: Start server
echo "🚀 Starting server..."
cd "$PROJ_DIR"
node server.js &
SERVER_PID=$!
echo "✅ Server running on http://localhost:31004 (PID: $SERVER_PID)"
echo ""

# Step 5: Git setup
echo "📦 Setting up Git..."
cd "$PROJ_DIR"
git init
git add -A
git commit -m "Initial build — premium dark luxury site for Liberty Madison"
git remote add origin git@github.com:bigpoppacode/liberty-madison-gift.git
git branch -M main
git push -u origin main
echo "✅ Pushed to GitHub"
echo ""

# Step 6: Notify
echo "📣 Sending notification..."
openclaw gateway wake --text 'Done: Liberty Madison gift site complete (004)' --mode now
echo ""

echo "🎙️ Liberty Madison gift site complete!"
echo "Visit: http://localhost:31004"

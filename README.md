# Tony + Co Catering Website Preview

This is a preview setup for the Tony + Co Catering website that your client can access.

## 🚀 Quick Start (Choose One)

### Option 1: Simple Start (Recommended)
```bash
# Mac/Linux
./start.sh

# Windows
start.bat
```

### Option 2: Python Server (Most Compatible)
```bash
python3 serve.py
```

### Option 3: Docker Container (Advanced)
```bash
./deploy.sh
```

## 📱 Client Access

Once running, share one of these URLs with your client:

- **Same Network:** `http://[YOUR-IP]:8080`
- **Local Only:** `http://localhost:8080`

### Finding Your IP Address:
- **Mac:** `ipconfig getifaddr en0`
- **Windows:** `ipconfig` (look for IPv4 Address)
- **Linux:** `hostname -I`

## 🌐 Remote Client Access (Different Network)

For clients not on your network:

### Option 1: ngrok (Easiest)
1. Install ngrok: https://ngrok.com
2. Run: `ngrok http 8080`
3. Share the https URL ngrok provides

### Option 2: Cloud Deployment
Deploy to:
- **Netlify:** Drag & drop the folder
- **Vercel:** Connect your Git repository  
- **GitHub Pages:** Push to a GitHub repo
- **DigitalOcean App Platform:** Quick deploy

### Option 3: Temporary File Sharing
- Zip the entire folder
- Upload to WeTransfer, Dropbox, or Google Drive
- Client downloads and runs locally

## 🛠 Container Management

```bash
# Start the website
python3 serve.py

# Stop the server
# Press Ctrl+C in the terminal

# Docker alternative
docker-compose up -d      # Start
docker-compose down       # Stop
docker-compose logs -f    # View logs
```

## 📂 Website Structure

```
├── index.html          # Homepage
├── about.html          # About page  
├── services.html       # Services page
├── booking.html        # Booking page
├── contact.html        # Contact page
├── gallery-*.html      # Gallery pages (1-3)
├── assets/            # Images, videos, CSS, JS
├── serve.py           # Python web server
├── start.sh           # Auto-start script (Mac/Linux)
├── start.bat          # Auto-start script (Windows)
└── Dockerfile         # Docker setup (optional)
```

## ✨ Features Working

✅ All pages load correctly  
✅ Navigation between pages  
✅ Responsive design (mobile/desktop)  
✅ Image gallery with lightbox  
✅ Video player  
✅ Contact forms (display only)  
✅ Favicon on all pages  

## 🔧 Making Changes

1. Edit any `.html` file
2. Refresh the browser to see changes
3. No restart needed (Python server)

## 🎯 Next Steps for Production

- [ ] Replace placeholder images in `/assets/img/`
- [ ] Add real content to pages
- [ ] Configure contact form backend
- [ ] Set up proper domain and hosting
- [ ] Add Google Analytics
- [ ] Optimize images for web

## 🆘 Troubleshooting

**Port 8080 already in use:**
- Stop other web servers
- Or edit `serve.py` to use a different port

**Can't access from other devices:**
- Check firewall settings
- Ensure devices are on same network
- Try the IP address instead of localhost

**Python not found:**
- Install Python from https://python.org
- Make sure it's added to PATH

## Original Build Notes

Replace these files with your real assets (keep names):
- /assets/img/logo.png
- /assets/img/hero.jpg
- /assets/video/feature.mp4 (MP4, H.264) + /assets/img/video-poster.jpg
- Gallery (39): /assets/img/gallery/g01.jpg … g39.jpg

Layout:
- Sticky header (black) + footer (black)
- Sections alternate TEAL and BLACK on all pages
- Buttons = gold with black text; links = white with teal→gold underline on hover

Gallery:
- 3 pages (13 per page) with lazy-load + lightbox

#!/usr/bin/env python3
"""
Simple HTTP server for Tony + Co Catering website preview
"""

import http.server
import socketserver
import os
import sys
import socket

def get_local_ip():
    """Get the local IP address"""
    try:
        # Connect to a remote address to determine local IP
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        s.connect(("8.8.8.8", 80))
        local_ip = s.getsockname()[0]
        s.close()
        return local_ip
    except:
        return "localhost"

def main():
    PORT = 8080
    
    # Change to the directory containing the HTML files
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    
    # Custom handler to serve .html files without extension
    class CustomHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
        def end_headers(self):
            self.send_header('Cache-Control', 'no-cache, no-store, must-revalidate')
            self.send_header('Pragma', 'no-cache')
            self.send_header('Expires', '0')
            super().end_headers()
            
        def do_GET(self):
            # Handle requests without .html extension
            if not self.path.endswith('/') and '.' not in os.path.basename(self.path):
                # Check if .html file exists
                html_path = self.path + '.html'
                if os.path.exists('.' + html_path):
                    self.path = html_path
            
            # Handle root path
            if self.path == '/':
                self.path = '/index.html'
                
            super().do_GET()
    
    try:
        with socketserver.TCPServer(("", PORT), CustomHTTPRequestHandler) as httpd:
            local_ip = get_local_ip()
            
            print("🚀 Tony + Co Catering Website is now running!")
            print("=" * 50)
            print(f"🌐 Local URL:    http://localhost:{PORT}")
            print(f"📱 Network URL:  http://{local_ip}:{PORT}")
            print("=" * 50)
            print("📋 Share the Network URL with your client for preview")
            print("⌨️  Press Ctrl+C to stop the server")
            print("=" * 50)
            
            httpd.serve_forever()
            
    except KeyboardInterrupt:
        print("\n🛑 Server stopped by user")
        sys.exit(0)
    except OSError as e:
        if e.errno == 48:  # Address already in use
            print(f"❌ Port {PORT} is already in use.")
            print("Try stopping other web servers or use a different port.")
        else:
            print(f"❌ Error starting server: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()

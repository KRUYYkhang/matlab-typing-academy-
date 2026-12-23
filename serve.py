"""Serves this folder on your own computer only. Used by start.bat. Stop it with Ctrl+C."""
import functools
import http.server
import pathlib
import sys
import webbrowser


class Handler(http.server.SimpleHTTPRequestHandler):
    # Some Windows computers label .js files wrongly, and then the browser refuses them.
    extensions_map = {
        **http.server.SimpleHTTPRequestHandler.extensions_map,
        ".js": "text/javascript", ".json": "application/json", ".svg": "image/svg+xml",
        ".woff2": "font/woff2", ".m": "text/plain; charset=utf-8",
    }

    def end_headers(self):
        self.send_header("Cache-Control", "no-store")  # always show the newest files
        super().end_headers()

    def log_message(self, *args):
        pass


PORT = 8123
handler = functools.partial(Handler, directory=str(pathlib.Path(__file__).parent))
try:
    server = http.server.ThreadingHTTPServer(("127.0.0.1", PORT), handler)
except OSError:
    sys.exit(f"Port {PORT} is busy. The site may already be running: http://localhost:{PORT}")
print(f"MATLAB Typing Academy is running at http://localhost:{PORT}\nKeep this window open. Press Ctrl+C to stop.")
if "--no-browser" not in sys.argv:
    webbrowser.open(f"http://localhost:{PORT}")
try:
    server.serve_forever()
except KeyboardInterrupt:
    pass

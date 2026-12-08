#!/usr/bin/env python3
"""
Simple HTTP server with CORS headers for testing DuckDB WASM locally.

Usage:
    python3 serve.py 8000

Open http://localhost:8000/sql-webapp.html in your browser.
"""

import sys
from http.server import HTTPServer, SimpleHTTPRequestHandler


class CORSRequestHandler(SimpleHTTPRequestHandler):
    """
    HTTP request handler with CORS headers and proper WASM content type.
    """
    def end_headers(self):
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "GET, HEAD, OPTIONS")
        self.send_header("Access-Control-Allow-Headers", "*")
        self.send_header("Cross-Origin-Opener-Policy", "same-origin")
        self.send_header("Cross-Origin-Embedder-Policy", "require-corp")
        super().end_headers()

    def do_OPTIONS(self):
        self.send_response(200)
        self.end_headers()

    def guess_type(self, path):
        mimetype = super().guess_type(path)
        return "application/wasm" if path.endswith(".wasm") else mimetype


if __name__ == "__main__":
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 8000
    server = HTTPServer(("0.0.0.0", port), CORSRequestHandler)

    print(f"Serving at http://localhost:{port}")
    print(f"Open http://localhost:{port}/sql-webapp.html in your browser")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nShutting down...")
        server.shutdown()

pass

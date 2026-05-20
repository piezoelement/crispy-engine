from flask import Flask, request
import json

app = Flask(__name__)

@app.route('/')
@app.route('/<path:path>')
def show_headers(path=''):
    headers = dict(request.headers)
    
    response = {
        "message": "Request received successfully",
        "path": f"/{path}" if path else "/",
        "X-Forwarded-For": request.headers.get('X-Forwarded-For', 'NOT SET'),
        "X-Real-IP": request.headers.get('X-Real-IP', 'NOT SET'),
        "Remote-Addr": request.remote_addr,
        "all_headers": headers
    }
    
    return json.dumps(response, indent=2), 200, {'Content-Type': 'application/json'}

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)

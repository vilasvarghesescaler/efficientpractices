# (Simplified representation of the app.py content)
from flask import Flask, request
import subprocess

app = Flask(__name__)

@app.route('/ping', methods=['GET'])
def ping():
    cmd = request.args.get('cmd') # Reads data sent by the user
    if cmd:
        # Allows Python to execute OS commands
        result = subprocess.check_output(cmd, shell=True, text=True)
        return result
    return "No command provided"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)

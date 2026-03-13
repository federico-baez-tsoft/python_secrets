from flask import Flask
import os

app = Flask(__name__)

# Hardcoded secret
JWT_SECRET = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.fake.jwt.token'

@app.route('/')
def hello():
    return f'Hello! JWT: {JWT_SECRET}'

if __name__ == '__main__':
    app.run(debug=True)
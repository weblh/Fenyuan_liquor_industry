import base64
import hashlib
import hmac
import json
import time
import urllib.error
import urllib.request

secret_str = "FenyuanLiquor2026SecretKeyForJwtAuth"
# jjwt 0.9.1: signWith(alg, String) treats the string as Base64
secret = base64.b64decode(secret_str)


def b64url(data: bytes) -> bytes:
    return base64.urlsafe_b64encode(data).rstrip(b"=")


now = int(time.time())
header = b64url(b'{"alg":"HS512","typ":"JWT"}')
payload = b64url(
    json.dumps(
        {"userId": 1, "username": "admin", "sub": "admin", "iat": now, "exp": now + 7200},
        separators=(",", ":"),
    ).encode()
)
signing_input = header + b"." + payload
sig = b64url(hmac.new(secret, signing_input, hashlib.sha512).digest())
token = (signing_input + b"." + sig).decode()
print(token)

req = urllib.request.Request(
    "http://127.0.0.1:6002/api/auth/info",
    headers={"Authorization": "Bearer " + token},
)
try:
    print(urllib.request.urlopen(req, timeout=5).read().decode())
except urllib.error.HTTPError as e:
    print(e.read().decode())

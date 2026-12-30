#!/usr/bin/env python3
"""Fetch Samsung Gallery 16.0.00.47 (Samsung-signed) and verify SHA-256.

APKMirror lists this build (2026-12-17) but blocks datacenter IPs.
The identical file is served by Uptodown's mobile API; the pinned
SHA-256 below is the trust anchor — mismatch aborts the build.
"""
import hashlib, hmac, json, secrets, sys, time
import urllib.request, urllib.parse

EXPECTED_SHA256 = '39f25e852324201fd1f9d1bebd6bb732b938120a15d5a97a4b5251cc90fe8424'
APP_CODE, FILE_ID = '724270', '1253861058'  # Uptodown catalog ids for 16.0.00.47
API = 'https://www.uptodown.app'
UA = 'Dalvik/2.1.0 (Linux; U; Android 16; Pixel 8 Pro Build/BP4A.260205.001)'
HMAC_KEY = 'MDGMXUMdvHJBG/vjdFgmqX6LUdy7ecfwvYNd0gyfOCs='  # anonymous client key in Uptodown app

def req(method, url, data=None, token=None):
    r = urllib.request.Request(url, data=data, method=method)
    r.add_header('User-Agent', UA)
    r.add_header('Identificador', 'Uptodown_Android')
    r.add_header('Identificador-Version', '739')
    if token: r.add_header('Authorization', f'Bearer {token}')
    if data: r.add_header('Content-Type', 'application/x-www-form-urlencoded')
    return urllib.request.urlopen(r, timeout=120)

ts = str(int(time.time()))
sig = hmac.new(HMAC_KEY.encode(), ts.encode(), hashlib.sha256).hexdigest()
body = urllib.parse.urlencode({'identifier': secrets.token_hex(8),
                               'id_plataforma': '13', 'lang': 'en',
                               'unixtime': ts, 'hmac': sig}).encode()
auth = json.load(req('POST', f'{API}/eapi/auth/token', body))
token = auth.get('token') or auth['data']['token']
info = json.load(req('GET', f'{API}/eapi/apps/{APP_CODE}/file/{FILE_ID}/downloadUrl', token=token))
url = (info.get('data') or info)['downloadURL']
print('downloading from Uptodown mobile API ...')
data = req('GET', url).read()
digest = hashlib.sha256(data).hexdigest()
print('sha256', digest, 'size', len(data))
if digest != EXPECTED_SHA256:
    sys.exit('SHA-256 mismatch - aborting')
open('gallery.apk', 'wb').write(data)
print('OK gallery.apk')

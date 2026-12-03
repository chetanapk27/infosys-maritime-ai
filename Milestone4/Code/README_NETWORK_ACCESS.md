# Access FreightQuote AI from teammates’ devices

## What was changed
- Docker Compose now publishes port 8000 explicitly on `0.0.0.0`, rather than relying on an implicit host bind.
- The API and frontend use same-origin relative URLs, so a teammate’s browser calls the server they opened; it does not call their own `localhost`.
- The Uvicorn entrypoint already binds to `0.0.0.0:8000` inside the container.
- Additional narrow-screen CSS improves phone and small-tablet layout.

## A. Teammates on the same Wi-Fi / LAN
1. Start the app on the host laptop with Docker Compose.
2. Find that laptop’s private IPv4 address. On Windows, open Command Prompt and run `ipconfig`; use the IPv4 address of the Wi-Fi adapter (for example, `192.168.1.25`). Do not use `127.0.0.1` or `localhost`.
3. On the host laptop, open `http://localhost:8000/api/health` and confirm it returns JSON with `ok: true`.
4. On a teammate’s laptop or phone connected to the same Wi-Fi, open `http://HOST-LAN-IP:8000` (replace `HOST-LAN-IP` with the actual address).
5. If it does not connect, allow inbound TCP port 8000 for Docker Desktop / the app in Windows Defender Firewall on the host laptop. Set the network profile to Private only if this is a trusted network.
6. Make sure the Wi-Fi router does not have client/AP isolation enabled. Guest Wi-Fi commonly blocks device-to-device traffic.

## B. Teammates on different networks
A private LAN address such as `192.168.x.x` is not reachable from the public internet. For teammates outside the same network, deploy the app to a cloud VM or hosting provider with a public HTTPS URL, configure a domain/reverse proxy and TLS, and secure access with strong individual accounts. Do not expose port 8000 directly to the public internet and do not use router port-forwarding as a shortcut for an app containing user and operational data.

## C. Mobile browser notes
- The app is responsive and can be opened in a current Chrome, Edge, or Safari browser.
- Normal app screens and typed chat input work over the LAN URL.
- Browser microphone / speech recognition generally requires HTTPS on phones. On a plain `http://192.168...` LAN URL, microphone access may be blocked even while the rest of the app works. For microphone use on mobile, deploy behind HTTPS.

## D. Quick diagnostics
- `http://HOST-LAN-IP:8000/api/health` from teammate device: tests network reachability and app health.
- If the health URL fails, investigate Docker port publishing, host firewall, Wi-Fi isolation, and whether both devices are on the same LAN.
- If health works but the app page fails, inspect browser developer tools and confirm `/static/app.js` and `/static/style.css` load without 404 errors.
- If the page loads but login fails, check the server logs and confirm the account exists and is active.

## Security note
The app currently uses HTTP for a local-network development setup. Use HTTPS and a properly secured deployment before allowing access over untrusted networks or the public internet.

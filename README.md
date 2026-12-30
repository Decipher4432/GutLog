# GutLog

A local-first food and symptom log for people managing celiac disease or
food allergies. Log every meal, snack, and drink, log symptoms when they
hit, and tap a symptom to see everything eaten in the 48 hours before it.

**Your data never leaves your network.** No accounts, no cloud, no
telemetry, no ads. One Python file (standard library only), one SQLite
database file, one small Docker container.

## Features

- Meal / snack / drink logging with source (home, restaurant, packaged)
  and gluten confidence (safe / unsure / suspected exposure)
- One-tap symptom logging with severity (symptom list is configurable)
- 48-hour lookback: tap a symptom, see what preceded it
- Offline queue: entries made away from home sync when you reconnect
- CSV export for doctor visits
- Phone-friendly page; add it to your home screen like an app

## Run it

```yaml
services:
  gutlog:
    image: ghcr.io/decipher4432/gutlog:latest
    container_name: gutlog
    restart: unless-stopped
    ports:
      - "4010:8080"
    volumes:
      - gutlog-data:/data
volumes:
  gutlog-data:
```

Then open `http://<your-server>:4010`.

Or without Docker: `python3 app.py` (set `GUTLOG_DB` and `PORT` if needed).

## Security note

GutLog has no login. Run it on your LAN or over a VPN like Tailscale.
Do not port-forward it to the internet.

## Configuration

Edit the `SYMPTOMS` list at the top of `app.py` to add symptoms; the UI
picks them up automatically.

## License

MIT. Not a medical device; it records what you tell it, nothing more.

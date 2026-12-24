# raspberry-pi-shellinabox

Access a Raspberry Pi terminal from a web browser, using
[Shell In A Box](https://github.com/shellinabox/shellinabox) — a web-based
AJAX terminal emulator.

Instead of opening an SSH client such as PuTTY or PowerShell, you can control
the Pi from any laptop or mobile device that has a browser and can reach the
Pi on your network.

> **Security warning:** Shell In A Box gives anyone who can sign in a full
> shell on your Pi. Keep it on your local network or behind a VPN. Never
> port-forward it to the public internet, use a strong unique password for
> the Pi account, and prefer SSH with key authentication where possible.

## 1. Install Shell In A Box

On Raspberry Pi OS (Bookworm or later):

```bash
sudo apt update
sudo apt install shellinabox
```

The package pulls in OpenSSL and generates a self-signed certificate at
`/var/lib/shellinabox/certificate.pem`, which encrypts the HTTPS connection.
Because the certificate is self-signed, your browser will warn about it the
first time you connect — that is expected on a local network.

> Older guides told you to install `libssl0.9.8` separately. That package is
> long obsolete; do not install it on a current Raspberry Pi OS.

## 2. Enable and start the service

```bash
sudo systemctl enable --now shellinabox
sudo systemctl status shellinabox
```

## 3. Configuration (optional)

The defaults work for most people. The listening port is **4200**. To change
settings, edit `/etc/default/shellinabox`:

```bash
sudo nano /etc/default/shellinabox
```

```ini
# Should shellinaboxd start automatically
SHELLINABOX_DAEMON_START=1

# TCP port that shellinaboxd's web server listens on
SHELLINABOX_PORT=4200

# Any optional arguments (e.g. extra service definitions). Make sure that
# argument is quoted.
SHELLINABOX_ARGS="--no-beep"
```

Restart the service after changing the configuration:

```bash
sudo systemctl restart shellinabox
```

## 4. Connect

Find the Pi's IP address (`hostname -I` on the Pi), then open in your
browser:

```text
https://<raspberry-pi-IP-address>:4200
```

Accept the self-signed certificate warning:

![Accepting the HTTPS certificate](./raspberry-pi-shellinabox-https-accept.png)

Sign in with your Raspberry Pi username and password:

![Signing in](./raspberry-pi-shellinabox-log-in.png)

You now have a terminal in the browser. 🎉

![Logged in](./raspberry-pi-shellinabox-logged-in.png)

## Troubleshooting

- **Page does not load:** check the service is running
  (`systemctl status shellinabox`) and that you used `https://`, not
  `http://`, with port `4200`.
- **Certificate warning every time:** expected with a self-signed
  certificate. For a warning-free setup on your own domain, put Shell In A
  Box behind a reverse proxy with a real certificate, or use a VPN.
- **Login fails:** Shell In A Box authenticates against the Pi's system
  accounts. Make sure the account has a password set (`passwd`) and is not
  locked.

## License

MIT — see [LICENSE](./LICENSE).

# curl Proxy Cheatsheet — HTTP, SOCKS5, Geo-Targeting, Sticky IPs

Every curl proxy flag you actually need, with real-world examples. Test any proxy setup in one line before wiring it into code.

## Basics

```bash
# HTTP proxy with auth
curl -x http://USER:PASS@residentialboson.quantumproxies.io:9000 https://ipinfo.io/json

# Same, credentials separated (avoids escaping special chars in the URL)
curl -x residentialboson.quantumproxies.io:9000 -U "USER:PASS" https://ipinfo.io/json

# SOCKS5 (remote DNS resolution — usually what you want)
curl -x socks5h://USER:PASS@residentialboson.quantumproxies.io:12000 https://ipinfo.io/json
```

> `socks5h://` resolves DNS **through the proxy**; plain `socks5://` resolves locally and leaks your queries.

## Geo-targeting (flags live in the username)

```bash
# exit from Germany
curl -x http://USER-country-de:PASS@residentialboson.quantumproxies.io:9000 https://ipinfo.io/json

# exit from Los Angeles specifically
curl -x http://USER-country-us-state-california-city-losangeles:PASS@residentialboson.quantumproxies.io:10000 https://ipinfo.io/json
```

## Sticky sessions

```bash
# same IP for 10 minutes: sticky port 10000 + session id
curl -x "http://USER-country-us-session-t3st-lifetime-10:PASS@residentialboson.quantumproxies.io:10000" https://ipinfo.io/json
# run it twice — the IP doesn't change until the lifetime expires
```

## Debugging

```bash
# show the CONNECT handshake + headers
curl -v -x http://USER:PASS@residentialboson.quantumproxies.io:9000 https://example.com -o /dev/null

# measure time through the proxy
curl -x http://USER:PASS@residentialboson.quantumproxies.io:9000 -w "%{time_total}s %{http_code}\n" -o /dev/null -s https://example.com

# retry on failure with a fresh rotating IP
curl --retry 3 --retry-delay 1 -x http://USER:PASS@residentialboson.quantumproxies.io:9000 https://example.com
```

All lines are in `examples.sh` as functions you can source.

## Where the proxies come from

Examples use [QuantumProxies](https://quantumproxies.io/cheap-proxies) — residential bandwidth billed per GB (no subscriptions), 195+ countries, HTTP on `:9000`/`:10000` and SOCKS5 on `:12000`. Credentials: [app.quantumproxies.io](https://app.quantumproxies.io/register).

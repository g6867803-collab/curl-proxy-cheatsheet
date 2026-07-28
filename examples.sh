#!/usr/bin/env bash
# curl proxy cheatsheet — source this file, set QP_USER / QP_PASS, then call the functions.
# Example:
#   export QP_USER=your_username QP_PASS=your_password
#   source examples.sh
#   qp_ip            # rotating exit
#   qp_ip de         # German exit
#   qp_sticky        # sticky 10-minute session
#   qp_socks5        # SOCKS5 with remote DNS

GATEWAY="residentialboson.quantumproxies.io"

qp_ip() {  # qp_ip [country]
  local flags=""
  [ -n "$1" ] && flags="-country-$1"
  curl -s -x "http://${QP_USER}${flags}:${QP_PASS}@${GATEWAY}:9000" https://ipinfo.io/json
}

qp_sticky() {  # same IP for 10 minutes
  curl -s -x "http://${QP_USER}-country-us-session-t3st-lifetime-10:${QP_PASS}@${GATEWAY}:10000" https://ipinfo.io/json
}

qp_socks5() {  # socks5h = DNS resolved through the proxy
  curl -s -x "socks5h://${QP_USER}:${QP_PASS}@${GATEWAY}:12000" https://ipinfo.io/json
}

qp_timing() {  # qp_timing <url> — latency + status through the proxy
  curl -s -x "http://${QP_USER}:${QP_PASS}@${GATEWAY}:9000" \
    -w "%{time_total}s %{http_code}\n" -o /dev/null "$1"
}

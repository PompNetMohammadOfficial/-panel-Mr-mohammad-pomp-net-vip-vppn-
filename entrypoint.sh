#!/bin/bash
# POMP NET MOHAMMAD 3x-ui entrypoint: seed DB on first start, run x-ui + caddy on $PORT
set -euo pipefail
umask 077
DB=/etc/x-ui/x-ui.db
export XUI_DB_FOLDER=/etc/x-ui
mkdir -p /etc/x-ui
export PORT="${PORT:-8080}"
DOMAIN="${RAILWAY_PUBLIC_DOMAIN:-localhost}"
U="${XUI_USERNAME:-admin}"
P="${XUI_PASSWORD:-}"

rnd() { head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n' | cut -c1-"$1"; }
# Persisted secret, overridable by env: keyfile envvalue length
secret() { local f=/etc/x-ui/superjinx-$1 v="${2:-}"
  if [ -n "$v" ]; then printf '%s' "$v" > "$f"; elif [ ! -s "$f" ]; then rnd "$3" > "$f"; fi
  tr -cd 'A-Za-z0-9_-' < "$f"; }
q() { sqlite3 "$DB" "$1"; }
set_kv() { # key value (value must not contain single quotes)
  if [ "$(q "SELECT COUNT(*) FROM settings WHERE key='$1';")" = "0" ]; then
    q "INSERT INTO settings(key,value) VALUES('$1','$2');"
  else
    q "UPDATE settings SET value='$2' WHERE key='$1';"
  fi
}
set_default_kv() {
  if [ "$(q "SELECT COUNT(*) FROM settings WHERE key='$1';")" = "0" ]; then
    q "INSERT INTO settings(key,value) VALUES('$1','$2');"
  fi
}

GENPW=0
if [ -z "$P" ] && [ ! -s "$DB" ]; then P=$(rnd 32); GENPW=1; fi

# Back up an existing database before any schema migration.
if [ -s "$DB" ]; then
  mkdir -p /etc/x-ui/backups
  BACKUP="/etc/x-ui/backups/x-ui-$(date -u +%Y%m%dT%H%M%SZ).db"
  sqlite3 "$DB" ".backup '$BACKUP'"
  [ "$(sqlite3 "$BACKUP" 'PRAGMA integrity_check;')" = "ok" ] || { echo "ERROR: database backup integrity check failed" >&2; exit 1; }
  ls -1t /etc/x-ui/backups/x-ui-*.db 2>/dev/null | tail -n +6 | xargs -r rm -f
fi

# Migration failures must stop startup; never continue with a partially migrated database.
/app/x-ui migrate
[ -s "$DB" ] || { echo "ERROR: panel database was not created" >&2; exit 1; }
[ "$(sqlite3 "$DB" 'PRAGMA integrity_check;')" = "ok" ] || { echo "ERROR: panel database integrity check failed" >&2; exit 1; }

dbv() { q "SELECT value FROM settings WHERE key='$1' LIMIT 1;" 2>/dev/null || true; }
clean_path() { local v="$1"; v="${v#/}"; v="${v%/}"; [[ "$v" =~ ^[A-Za-z0-9._~-]+$ ]] || return 1; printf '%s' "$v"; }

# Reuse paths already stored in the user's database/volume. Explicit env vars override them.
OLD_PANEL_PATH="$(dbv webBasePath)"
OLD_SUB_PATH="$(dbv subPath)"
OLD_SUB_JSON_PATH="$(dbv subJsonPath)"
OLD_SUB_CLASH_PATH="$(dbv subClashPath)"
PANEL_PATH="$(secret panelpath "${XUI_PANEL_PATH:-${OLD_PANEL_PATH:-pompnetpanel}}" 16)"
SUB_PATH="$(secret subpath "${XUI_SUB_PATH:-${OLD_SUB_PATH:-/sub/}}" 12)"
PANEL_PATH="$(clean_path "$PANEL_PATH")" || { echo "ERROR: invalid panel path" >&2; exit 1; }
SUB_PATH="$(clean_path "$SUB_PATH")" || { echo "ERROR: invalid subscription path" >&2; exit 1; }
SUB_JSON_PATH="$(clean_path "${SUB_JSON_PATH:-${OLD_SUB_JSON_PATH:-/$SUB_PATH-json/}}")"
SUB_CLASH_PATH="$(clean_path "${SUB_CLASH_PATH:-${OLD_SUB_CLASH_PATH:-/$SUB_PATH-clash/}}")"
SUB_PORT="$(dbv subPort)"; [[ "$SUB_PORT" =~ ^[0-9]+$ ]] || SUB_PORT=2096
PANEL_PORT="$(dbv webPort)"; [[ "$PANEL_PORT" =~ ^[0-9]+$ ]] || PANEL_PORT=2053

OLD_WS_PATH="$(q "SELECT json_extract(stream_settings,'$.wsSettings.path') FROM inbounds WHERE tag='inbound-jinx-ws' LIMIT 1;" 2>/dev/null || true)"
OLD_XHTTP_PATH="$(q "SELECT json_extract(stream_settings,'$.xhttpSettings.path') FROM inbounds WHERE tag='inbound-jinx-xhttp' LIMIT 1;" 2>/dev/null || true)"
WS_PATH="${WS_PATH:-${OLD_WS_PATH:-/pomp-ws}}"
XHTTP_PATH="${XHTTP_PATH:-${OLD_XHTTP_PATH:-/pomp-xhttp}}"
WS_PORT="$(q "SELECT port FROM inbounds WHERE tag='inbound-jinx-ws' LIMIT 1;" 2>/dev/null || true)"
XHTTP_PORT="$(q "SELECT port FROM inbounds WHERE tag='inbound-jinx-xhttp' LIMIT 1;" 2>/dev/null || true)"
[[ "$WS_PORT" =~ ^[0-9]+$ ]] || WS_PORT=10001
[[ "$XHTTP_PORT" =~ ^[0-9]+$ ]] || XHTTP_PORT=10002
export PANEL_PATH SUB_PATH SUB_JSON_PATH SUB_CLASH_PATH SUB_PORT PANEL_PORT WS_PATH XHTTP_PATH WS_PORT XHTTP_PORT

# Always: panel/sub listen locally behind caddy; sub URL follows Railway domain
/app/x-ui setting -port "$PANEL_PORT" -listenIP 127.0.0.1 -webBasePath "/$PANEL_PATH/" >/dev/null
set_default_kv subEnable true
set_default_kv subListen 127.0.0.1
set_kv subPort "$SUB_PORT"
set_kv subPath "/$SUB_PATH/"
set_kv subJsonPath "/$SUB_JSON_PATH/"
set_kv subClashPath "/$SUB_CLASH_PATH/"
set_kv subURI "https://$DOMAIN/$SUB_PATH/"
set_kv subJsonURI "https://$DOMAIN/$SUB_JSON_PATH/"
set_kv subClashURI "https://$DOMAIN/$SUB_CLASH_PATH/"
set_kv subDomain "$DOMAIN"

if [ -n "$P" ]; then   # first boot (random pw) or XUI_PASSWORD set
  /app/x-ui setting -username "$U" -password "$P" >/dev/null
  [ "$GENPW" = "1" ] && echo "==> Panel login: $U / $P  (shown once; set XUI_PASSWORD to override)"
elif [ -n "${XUI_USERNAME:-}" ]; then
  /app/x-ui setting -username "$U" >/dev/null
fi

if [ "$(q "SELECT COUNT(*) FROM inbounds WHERE tag IN ('inbound-jinx-ws','inbound-jinx-xhttp');")" = "0" ]; then
  UUID=$(cat /proc/sys/kernel/random/uuid)
  SUBID=$(rnd 32)            # 128-bit, not brute-forceable
  NOW=$(($(date +%s) * 1000))
  CL() { printf '{"id":"%s","flow":"","email":"%s","limitIp":0,"totalGB":0,"expiryTime":0,"enable":true,"tgId":0,"subId":"%s","comment":"POMP NET MOHAMMAD","reset":0,"created_at":%s,"updated_at":%s}' "$UUID" "$1" "$SUBID" "$NOW" "$NOW"; }
  EXT="[{\"forceTls\":\"tls\",\"dest\":\"$DOMAIN\",\"port\":443,\"remark\":\"\"}]"
  SNIFF='{"enabled":true,"destOverride":["http","tls","quic"],"metadataOnly":false,"routeOnly":true}'
  SOCK='"sockopt":{"tcpFastOpen":true,"tcpNoDelay":true,"tcpKeepAliveIdle":30,"tcpKeepAliveInterval":15}'
  WS="{\"network\":\"ws\",\"security\":\"none\",\"externalProxy\":$EXT,\"wsSettings\":{\"acceptProxyProtocol\":false,\"path\":\"$WS_PATH\",\"host\":\"\",\"headers\":{},\"heartbeatPeriod\":30},$SOCK}"
  XH="{\"network\":\"xhttp\",\"security\":\"none\",\"externalProxy\":$EXT,\"xhttpSettings\":{\"path\":\"$XHTTP_PATH\",\"host\":\"\",\"headers\":{},\"mode\":\"auto\",\"noSSEHeader\":false,\"xPaddingBytes\":\"100-1000\",\"scMaxEachPostBytes\":\"1000000\",\"scMaxBufferedPosts\":30},$SOCK}"
  ins() { # port remark tag stream email
    q "INSERT INTO inbounds(user_id,up,down,total,all_time,remark,enable,expiry_time,traffic_reset,last_traffic_reset_time,listen,port,protocol,settings,stream_settings,tag,sniffing)
       VALUES(1,0,0,0,0,'$2',1,0,'never',0,'127.0.0.1',$1,'vless','{\"clients\":[$(CL "$5")],\"decryption\":\"none\",\"fallbacks\":[]}','$4','$3','$SNIFF');"
    local IID; IID=$(q "SELECT id FROM inbounds WHERE tag='$3';")
    q "INSERT INTO client_traffics(inbound_id,enable,email,up,down,all_time,expiry_time,total,reset,last_online) VALUES($IID,1,'$5',0,0,0,0,0,0,0);"
  }
  ins 10001 'POMP NET MOHAMMAD WS' inbound-jinx-ws "$WS" pompnet
  ins 10002 'POMP NET MOHAMMAD XHTTP' inbound-jinx-xhttp "$XH" pompnet-x
  # Printed ONCE (first seed only) – afterwards read it in the panel (client -> QR/info)
  echo "==> Seeded. Sub: https://$DOMAIN/$SUB_PATH/$SUBID"
fi

# Keep externalProxy host in sync with the current Railway domain (seed may have used "localhost")
if [ "$DOMAIN" != "localhost" ]; then
  q "UPDATE inbounds SET stream_settings=json_set(stream_settings,'\$.externalProxy[0].dest','$DOMAIN') WHERE tag IN ('inbound-jinx-ws','inbound-jinx-xhttp') AND json_valid(stream_settings) AND json_type(stream_settings,'\$.externalProxy[0]') IS NOT NULL;"
fi
rm -f /etc/x-ui/superjinx-subid   # old versions stored the sub id in plain text

echo "==> Panel: https://$DOMAIN/$PANEL_PATH/  (use the configured admin credentials)"

/app/x-ui &
XUI=$!
caddy run --config /etc/caddy/Caddyfile --adapter caddyfile &
CAD=$!
trap 'kill $XUI $CAD 2>/dev/null' TERM INT
wait -n || true
kill $XUI $CAD 2>/dev/null || true
exit 1

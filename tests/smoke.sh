set -e
apk add -q --no-cache curl jq >/dev/null 2>&1
sh -n /s/unirate-prices && echo syntax-ok
/s/unirate-prices USD eur GBP JPY usd
/s/unirate-prices -f beancount -d 2026-12-19 EUR USD CHF
/s/unirate-prices USD XX9 2>&1 || echo "rc=$?"
UNIRATE_API_KEY=bad /s/unirate-prices USD EUR 2>&1 || echo "rc=$?"
/s/unirate-prices USD 2>&1 || echo "rc=$?"

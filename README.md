# unirate-prices

Print market-price directives for [plain text accounting](https://plaintextaccounting.org) (Ledger, hledger, Beancount) from the [UniRate exchange-rate API](https://unirateapi.com). One POSIX shell script; needs `curl` and `jq`.

```sh
$ export UNIRATE_API_KEY=...          # free key at https://unirateapi.com
$ unirate-prices USD EUR GBP JPY >> prices.journal
P 2026-12-19 EUR 1.07046482 USD
P 2026-12-19 GBP 1.27869975 USD
P 2026-12-19 JPY 0.0061915 USD

$ unirate-prices -f beancount EUR USD CHF >> prices.beancount
2026-12-19 price USD 0.93417362 EUR
2026-12-19 price CHF 1.07633638 EUR
```

The first argument is the currency you report in; each following commodity gets one price line (1 commodity = rate × base). 170+ fiat currencies plus crypto are supported. Run it from cron to keep a daily price history:

```cron
15 18 * * 1-5  UNIRATE_API_KEY=... /usr/local/bin/unirate-prices USD EUR GBP >> ~/finance/prices.journal
```

Options: `-f ledger|hledger|beancount` (default `ledger`, which hledger reads too), `-d YYYY-MM-DD` to stamp a different date. Errors go to stderr and the exit status is non-zero, so a failed fetch never writes a bad line. Checked with hledger 1.25 (`bal -X USD --value=end`) and Ledger 3.2.

The free tier covers current rates; historical rates for back-filling are a paid feature ([docs](https://unirateapi.com/apidocs/)).

## Install

```sh
curl -fsSLo ~/bin/unirate-prices https://raw.githubusercontent.com/UniRate-API/unirate-prices/main/unirate-prices
chmod +x ~/bin/unirate-prices
```

## License

MIT

# BOS Bridge SDK — Automated TradingView & REST API Bridge for MT4 & MT5

[![Website](https://shields.io)](https://bos-bridge.co.ke)
[![MT4 & MT5](https://shields.io)](https://bos-bridge.co.ke)
[![REST API](https://shields.io)](https://bos-bridge.co.ke)

Official Python SDK, TradingView Pine Script v5 webhook templates, and MetaTrader 4 / MetaTrader 5 integration guides for **[BOS Bridge](https://bos-bridge.co.ke)** — an automated Break of Structure (BOS) multi-strategy execution engine covering **12 global assets** (`EURUSD`, `GBPUSD`, `USDJPY`, `AUDUSD`, `USDCAD`, `USDCHF`, `NZDUSD`, `EURJPY`, `GBPJPY`, `XAUUSD`, `XAGUSD`, and `BTCUSD`).

---

## Key Capabilities

* **One-Chart MT4 & MT5 Execution:** Drop `BOS_Follower_EA.ex4` (MT4) or `BOS_Follower_EA.ex5` (MT5) onto **one single chart** to trade and trail all 12 assets concurrently.
* **Multi-Broker Suffix & Cent-Account Normalization:** Automatically resolves `.m`, `.raw`, `pro`, and `c` (HFM Cent `USC`) symbols and calculates quote-adjusted `1%` lot sizing.
* **4 Dedicated Strategy Engines:**
  1. **H1/H4 Swing Execution (`24/5`):** Institutional BOS continuation & liquidity sweep reversals with 8-layer confluence scoring.
  2. **M5/M15 Intraday Scalping (`London & NY`):** `0.5x` risk cap, killzone spread protection, and hard `35-minute` time-stop.
  3. **Customizable Daily Target Hunter (`London & NY`):** Set your own daily dollar goal (`$83/day` default), protected by 3-stage trailing stops and high-water-mark profit floor ratchets.
  4. **High-Impact News Straddles (`T-30s`):** Automated OCO breakout straddles for NFP, CPI, FOMC, GDP & Rate Decisions.
* **Prop Firm Safe Mode:** Per-account toggle to auto-skip news releases and enforce strict daily drawdown caps.

---

## Quickstart: Python REST API Client

```python
import requests

API_KEY = "YOUR_BOS_BRIDGE_API_KEY"
BASE_URL = "https://bos-bridge.co.ke"
HEADERS = {"X-API-Key": API_KEY}

# 1. Fetch live public audited track record
stats = requests.get(f"{BASE_URL}/api/public/stats", timeout=10).json()
print("Track Record:", stats)

# 2. Fetch currently active positions (API Pro $49/30d)
active = requests.get(f"{BASE_URL}/api/v1/signals/active", headers=HEADERS, timeout=10).json()
print("Active Signals:", active)
```

Full runnable examples are included in [`examples/python_client.py`](examples/python_client.py) and [`examples/tradingview_pine_alert.pine`](examples/tradingview_pine_alert.pine).

---

## Getting Started

1. **Create an Account ($0 3-Day Free Trial):** Sign up at [bos-bridge.co.ke/signup](https://bos-bridge.co.ke).
2. **Connect MT4 or MT5 in 2 Minutes:** Follow [`guides/MT4_MT5_SETUP.md`](guides/MT4_MT5_SETUP.md) or view the [Live Interactive Docs](https://bos-bridge.co.ke).
3. **Developer API Pro ($49 / 30 Days):** Unlock `/api/v1/*` REST endpoints (`300 req/min`), custom TradingView `POST /tv` webhook routing, and multi-account keys.


---

## Free MT5 Indicator: 14-Day ADR Exhaustion & UTC Session Panel

Download [`indicators/BOS_ADR_Session_Panel.mq5`](indicators/BOS_ADR_Session_Panel.mq5) to display live 14-day Average Daily Range (ADR) % consumed (`< 65%` Fresh, `65–74%` Caution, `>= 75%` Exhausted), live UTC session (`Asian`, `London`, `New York`), and real-time spread directly on any MetaTrader 5 chart.

## Disclaimer
BOS Bridge provides automated trading software infrastructure and technical signal routing only, not financial or investment advice.
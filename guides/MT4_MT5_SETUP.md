# Connecting MetaTrader 4 (MT4) & MetaTrader 5 (MT5) to BOS Bridge

## Step 1: Whitelist BOS Bridge URL
1. Open **MetaTrader 4** or **MetaTrader 5**.
2. Go to **Tools -> Options -> Expert Advisors**.
3. Enable **Allow WebRequest for listed URL** and add:
   `https://bos-bridge.co.ke`

## Step 2: Install the Follower EA (One Chart Only)
* **For MT4:** Download `BOS_Follower_EA.ex4` from your [BOS Bridge Dashboard](https://bos-bridge.co.ke) and copy it into `File -> Open Data Folder -> MQL4\Experts\`.
* **For MT5:** Download `BOS_Follower_EA.ex5` from your [BOS Bridge Dashboard](https://bos-bridge.co.ke) and copy it into `File -> Open Data Folder -> MQL5\Experts\`.
* Right-click **Expert Advisors -> Refresh** in Navigator.

## Step 3: Attach & Configure Inputs
* Drag `BOS_Follower_EA` onto **one single chart** (e.g., `EURUSD,H1`). One instance automatically manages all 12 symbols.
* Paste your `ApiKey` from `/dashboard`, set `RiskPercent = 1.0`, and ensure **AlgoTrading** is green.
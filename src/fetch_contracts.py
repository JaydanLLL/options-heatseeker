import os

import requests
from dotenv import load_dotenv

# 1. load keys from .env
load_dotenv()
key_id = os.getenv("ALPACA_API_KEY_ID")
secret_key = os.getenv("ALPACA_API_SECRET_KEY")

# 2. build the headers
headers = {
    "APCA-API-KEY-ID": key_id,
    "APCA-API-SECRET-KEY": secret_key,
}

# 3. send the request
url = "https://paper-api.alpaca.markets/v2/options/contracts"

params = {
    "underlying_symbols": "SPY",
    "limit": 5,
}

response = requests.get(url, headers=headers, params=params)

# 4. print the status code
print(response.status_code)

# 5. print each contract's symbol and open interest
data = response.json()
contracts = data["option_contracts"]

for contract in contracts:
    print(contract["symbol"], contract["open_interest"])
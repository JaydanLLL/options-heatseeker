-- contract details
CREATE TABLE option_contracts (
    symbol TEXT PRIMARY KEY,
    underlying_symbol TEXT NOT NULL,
    expiration_date DATE NOT NULL,
    option_type TEXT NOT NULL CHECK (option_type IN ('call', 'put')),
    strike_price NUMERIC(12, 3) NOT NULL
);

-- daily measurement of open interest (at market close)
CREATE TABLE option_open_interest (
    symbol TEXT NOT NULL,
    oi_date DATE NOT NULL,
    open_interest INTEGER,
    loaded_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (symbol, oi_date),
    FOREIGN KEY (symbol) REFERENCES option_contracts (symbol)
);

-- daily stock prices at market close
CREATE TABLE stock_daily_prices (
    ticker TEXT NOT NULL,
    trade_date DATE NOT NULL,
    close_price NUMERIC(12, 4) NOT NULL,
    loaded_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (ticker, trade_date)
);
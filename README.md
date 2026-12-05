# mt4-bots-library

**MQL4 Trading Bots (Expert Advisors) & Indicators Archive**

This repository contains **95 unique MQL4 source files and documentation**, organized by type and trading category with descriptive filenames (28 exact byte-for-byte duplicate files from the original 123-file archive were removed after verification).

## Directory Structure

```text
.
├── README.md
├── Expert_Advisors/
│   ├── Grid_and_Martingale/       (12 EAs)
│   ├── Scalpers/                  (7 EAs)
│   ├── Trend_and_Session/         (4 EAs)
│   └── News_and_Neural/           (2 EAs)
├── Indicators/
│   ├── Trend_and_Moving_Averages/ (16 indicators)
│   ├── Oscillators_and_Momentum/  (18 indicators)
│   ├── Entry_Signals_and_Arrows/  (25 indicators)
│   ├── Support_Resistance_Pivots_and_Fibs/ (5 indicators)
│   └── Volume_Neural_and_Utilities/        (4 indicators)
├── Utilities_and_Data/            (1 utility)
└── Docs/                          (1 guide)
```

---

## 1. Expert Advisors (Trading Bots)

### `Expert_Advisors/Grid_and_Martingale/` (12 files)

| File Name | Original Name | Strategy & Key Details |
|---|---|---|
| `Stochastic_Grid_v1.5_fixed.mq4` | `Stochastic Grid_fixed.mq4` | Stochastic-filtered grid EA (`grid_size=35`, `profit_lock=0.6`, `k_period=110`); includes MetaTrader build warning fixes (`return(0)`, `OrderSelect` return checks). |
| `Stochastic_Grid_v1.5.mq4` | `Stochastic Grid_.mq4` | Earlier unpatched version of Stochastic Grid v1.5 without compiler warning fixes. |
| `Super_Combo_Martingale_EA_fixed.mq4` | `EA1_fixed.mq4` | "Super COMBO" grid/martingale EA (`Step=20`, `Max_Level=12`, separate `TakeProfit_OP1` and `TakeProfit_Marti`, broker time filter). |
| `FXPROMaker_MACD_Martingale_EA.mq4` | `EA(1).mq4` | FXPROMaker MACD-triggered (`iMACD(14,26,9)`) averaging/martingale EA with multi-step `Step1..Step7` and `TP1..TP7` levels. |
| `MACD_Martingale_EA_fix.mq4` | `EA_fix.mq4` | Patched variant of the MACD martingale EA fixing operator precedence on `(OrderSymbol() == Symbol() || BrokerMode == 3) && OrderMagicNumber() == Magic`. |
| `MACD_Martingale_EA_v4_fixed.mq4` | `EA_4.mq4` | Further patched MACD martingale EA adding `OrderSelect`/`OrderClose`/`OrderDelete` return status checks. |
| `MACD_Martingale_Custom_EA.mq4` | `myea_.mq4` | Customizable MACD martingale EA with configurable MACD periods, separate `BuyLots`/`SellLots`, `BuyRisk`/`SellRisk`, and `Multiplier1`. |
| `Sell_Only_Grid_Martingale_EA_fix.mq4` | `sell_fix.mq4` | Sell-side grid/martingale EA (`LotExp=1.357`, `PipStep=25.0`, `MaxTrades=10`) with timeout and drawdown stop-out closing. |
| `STEC_Averaging_Grid_EA_v5.mq4` | `EA STEC AVG BACKUP v5.mq4` | STEC Group averaging EA (2014) with compound lot sizing (`Use_Compound`, `Ketahanan`), ECN support, and candle-based pip-step. |
| `Happy_Thaipop_Martingale_EA_fixed.mq4` | `Happy thaipop_fixed.mq4` | M1 martingale EA (`MultiLotsFactor=1.22`, `StepLots=3.0`) combining `iCCI`, `iBands`, and EMA signals. |
| `Rebound_Technique_Grid_EA_v1.32b_fixed.mq4` | `Rebound Technique v.132b_fixed.mq4` | Rebound Technique pending-stop/averaging EA (`StopDistance=20.0`, `FirstOrderIsLong`). Note: contains a hardcoded expiry check (`2016.03.25`). |
| `Pending_Grid_Martingale_EA_v11.mq4` | `TEST-KK1 V11 SON.mq4` | Pending order grid EA supporting `BuyLimit`, `BuyStop`, `SellLimit`, `SellStop`, optional martingale (`MartingaleFactor=2.0`), and equity target. |

### `Expert_Advisors/Scalpers/` (7 files)

| File Name | Original Name | Strategy & Key Details |
|---|---|---|
| `TT_Scalper_EA_fixed.mq4` | `demEA_fixed.mq4` | "TT scalper ea" price-velocity tick scalper (`MinPriceShot=6` pips within `cSeconds=14`s, `RiskPercent=10.0`, `TrailingStop=3`). |
| `TT_Scalper_EA_unlabeled.mq4` | `EA2.mq4` | Same tick-velocity scalper logic as `TT_Scalper_EA_fixed.mq4` with an empty strategy label string. |
| `FxUnicorn_LWMA_Scalper_EA_v1_fixed.mq4` | `EA1.mq4` | "Fxunicorn EA V.1" scalper using 3-period LWMA high/low channel breakouts (`TakeProfit=20`, `StopLoss=50`), with `OrderSelect` return checks. |
| `FxUnicorn_LWMA_Scalper_EA_v1.mq4` | `EA21.mq4` | Unpatched version of `FxUnicorn_LWMA_Scalper_EA_v1_fixed.mq4` without `OrderSelect` status variables. |
| `NFX_ND_Scalper_EA_v3.2.mq4` | `NFX-ND-V3.2_.mq4` | NFX-ND v3.2 high/low MA breakout scalper with `Max_Spread`, `Trailing_Stop`, and `Friday_Filter`. |
| `FxIndo_MultiIndicator_Scalper_EA.mq4` | `Scalper_.mq4` | FxIndo scalper supporting selectable signal modes (`1=MA, 2=Bollinger Bands, 3=Envelopes`), spread filter, and partial close. |
| `Profit_v12_H4_Breakout_EA.mq4` | `EA2(1).mq4` | "EA Profit V12 (Protrader)" H4 previous-candle high/low `BUYSTOP`/`SELLSTOP` breakout EA with tick-volume filter (`iVolume <= 3`). |

### `Expert_Advisors/Trend_and_Session/` (4 files)

| File Name | Original Name | Strategy & Key Details |
|---|---|---|
| `D1_20_50_EMA_Trend_EA.mq4` | `D1 20 EMA & 50 EMA_.mq4` | Daily 20/50 EMA trend EA confirmed with `iCCI`, `iRSI`, and `iWPR`, plus multi-mode trailing stop. |
| `SUN_Stochastic_MA_EA.mq4` | `SUN EA_.mq4` | Dual-direction EA combining `iStochastic` (LWMA) and `iMA` filters, order spacing, time filter, and Friday close. |
| `Tokyo_GBPUSD_H1_Session_EA_v17a.mq4` | `Tokyo_GBPUSD_v17a_.mq4` | GBPUSD H1 Tokyo-session EA using `iFractals`, `iMA`, and range highs/lows with TP1/TP2/TP3 management (imports `stdlib.ex4`, `kernel32.dll`). |
| `Jeans2_All_MultiStrategy_EA.mq4` | `Jeans2_All_.mq4` | Large multi-module EA using `iATR`, `iEnvelopes`, `iForce`, `iMA`, and `iSAR` with equity target shutdown and account-type scaling. |

### `Expert_Advisors/News_and_Neural/` (2 files)

| File Name | Original Name | Strategy & Key Details |
|---|---|---|
| `Gold_Miner_News_EA_fixed.mq4` | `Gold Miner EA_fixed.mq4` | News straddle EA placing pending orders (`Pending_Distane_Pips=500`) `PlaceOrderBeforNews=5` minutes before USD/EUR/etc. news via `iCustom("FFCal_04")`. |
| `MetaNeural_NN_EA_v218_rev2.mq4` | `MetaNeural_EA_v218-rev2.mq4` | Neural-network-driven EA (`RiskTolerance`, `MaxDurationMinutes=60`, `ExitOpposite`); requires external `MT4NSAdapter.dll` and lock DLL. |

---

## 2. Indicators

### `Indicators/Trend_and_Moving_Averages/` (16 files)

| File Name | Original Name | Description |
|---|---|---|
| `Heiken_Ashi_Smoothed_Chart.mq4` | `chart_.mq4` | 4-buffer smoothed Heiken Ashi candles (`MaPeriod=21`, `MaPeriod2=8`). |
| `Heiken_Ashi_Smoothed_Alert.mq4` | `VSD_ind.mq4` | Smoothed Heiken Ashi candles with popup and sound alerts on direction change. |
| `Triangular_Moving_Average_TMA.mq4` | `ind9.mq4` | Triangular Moving Average (`Periods=7`) overlay. |
| `TMA_Centered_ATR_Bands.mq4` | `file96.mq4` | Multi-timeframe centered TMA channel with ATR bands (`HalfLength=61`, `ATRMultiplier=2.6`, `ATRPeriod=110`) and alerts. |
| `MA_Envelope_6Buffer.mq4` | `file49.mq4` | 6-buffer Open/High/Low Moving Average envelope bands (`MA_Period=10`, `Percent=0.3`). |
| `MA_Envelope_6Buffer_clean.mq4` | `file51.mq4` | Same 6-buffer MA envelope without empty copyright/link header lines. |
| `MESA_Adaptive_MA_MAMA_FAMA.mq4` | `file52.mq4` | John Ehlers' MESA Adaptive Moving Average (`#MAMA` & `#FAMA`, `FastLimit=0.5`, `SlowLimit=0.05`). |
| `KAMA_Envelopes_XAUUSD_Channel.mq4` | `file102.mq4` | Kaufman Adaptive MA (`kama_period=10`) combined with shifted SMMA `iEnvelopes` (`MAPeriod=16`, `MA_Deviation=0.07`). |
| `SMA70_HighLow_Channel_Alert.mq4` | `ind5.mq4` | 70-period SMA High/Low breakout band with LONG/SHORT popup, sound, and email alerts. |
| `Linear_Regression_Slope_Channel.mq4` | `file59.mq4` | Linear regression slope & standard error channel (`Rperiod=3`, `Draw4HowLongg=1500`). |
| `Linear_Regression_Slope_Channel_alt.mq4` | `file88.mq4` | Identical linear regression slope indicator with an added inline comment. |
| `Matrix_SDC_StdDev_Regression_Channel.mq4` | `matrix-sdc-indicator_.mq4` | Draws chart regression channel and standard-deviation channel objects (`STD_Rgres_width=1.618`, `STD_width=0.618`). |
| `Trend_Strength_MA.mq4` | `TrendStrength.mq4` | Single-buffer moving-average-based `TrendStrength` indicator. |
| `MTF_ZigZag_Dots.mq4` | `file62.mq4` | Higher-timeframe (`GrossPeriod=60`) `iCustom("ZigZag")` swing dot plotter. |
| `Fractal_Swing_ZigZag.mq4` | `file101.mq4` | Section-line ZigZag built from `Level=2` bar fractal highs/lows. |
| `Percentage_Trailing_Stop_Flip_Alert.mq4` | `file71.mq4` | Percentage trailing-stop trend-flip indicator (`nPips=0.004`) with buy/sell alerts. |

### `Indicators/Oscillators_and_Momentum/` (18 files)

| File Name | Original Name | Description |
|---|---|---|
| `Bossilator_MA_Trigger.mq4` | `Bossilator_.mq4` | Custom oscillator with trigger distance, `Boss_Level_1`/`2`, optional EMA3 smoothing, and chart counter/time labels. |
| `Super_Stochastic_Indicator.mq4` | `super-stochastic-indicator_.mq4` | `SUPER STOCH` (`30,10,10`) with multi-zone dashboard labels and MA method options. |
| `ZeroLag_Stochastic.mq4` | `ZeroLagStoch.mq4` | Zero-lag smoothed `iStochastic` oscillator. |
| `StepMA_Stochastic.mq4` | `ind13.mq4` | StepMA Stochastic oscillator (`PeriodWATR=10`, `Kwatr=1.0`). |
| `Fisher_Transform_Histogram.mq4` | `file99.mq4` | Ehlers Fisher Transform dual-color histogram (`period=10`). |
| `Fisher_Transform_Histogram_decompiled.mq4` | `ind.mq4` | Decompiled Fisher Transform histogram (`period=16`, short name `"2022"`). |
| `MTF_RSI_Threshold_Levels.mq4` | `ind1.mq4` | Multi-timeframe RSI (`TF_1=30`, `TF_2=60`) plotting upper/lower threshold bands (`60`/`40`). |
| `Dual_RSI_Cross_Arrows.mq4` | `ind7.mq4` | Fast (`7`) / Slow (`14`) RSI crossover chart arrows. |
| `Jurik_RSX_Oscillator.mq4` | `file94.mq4` | Smooth zero-lag Jurik-style RSX oscillator (`Len=14`). |
| `Dual_CCI_Oscillator.mq4` | `file66.mq4` | Dual-period Commodity Channel Index lines (`CCIPeriod1=14`, `CCIPeriod2=6`). |
| `Trend_CCI_Histogram.mq4` | `ind9(1).mq4` | 50-period CCI trend histogram highlighting sustained (>5 bar) positive/negative runs plus Turbo CCI line. |
| `LSMA_Trend_MACD_Histogram.mq4` | `ind11.mq4` | Least Squares Moving Average (`FastLsma=5`, `SlowLsma=34`) MACD-style oscillator and slope histogram. |
| `Bears_Bulls_Power_EMA.mq4` | `file61.mq4` | `BB_Power` histogram measuring average `(High - EMA) + (Low - EMA)` (`MyPeriod=13`). |
| `Bears_Bulls_Power_EMA_alt.mq4` | `file45.mq4` | Same `BB_Power` indicator with generic `ind(...)` short name. |
| `Schaff_Trend_Cycle.mq4` | `file69.mq4` | Schaff Trend Cycle (`MAShort=23`, `MALong=50`, `Cycle=10`) applying stochastic + EMA smoothing to MACD. |
| `T3_Forecast_Oscillator.mq4` | `ind3(1).mq4` | Chande Forecast Oscillator (`Regress=15`) with Tilson T3 signal line (`T3=3`, `B=0.7`). |
| `Dynamic_RSI_Stochastic_Tunnel.mq4` | `ind2.mq4` | Dynamic RSI + Stochastic Tunnel oscillator (`D1RSIPer=13`, `D2StochPer=8`, `D3tunnelPer=8`). |
| `Dynamic_RSI_Stochastic_Tunnel_alt.mq4` | `file93.mq4` | Identical Dynamic RSI-Stochastic Tunnel with decompiler copyright string. |

### `Indicators/Entry_Signals_and_Arrows/` (25 files)

| File Name | Original Name | Description |
|---|---|---|
| `FSP_Conservative_Entry.mq4` | `FSP Conservative Entry_.mq4` | FSP suite: conservative entry oscillator using `iHighest`/`iLowest`/`iMAOnArray`. |
| `FSP_Conservative_Trend.mq4` | `FSP Conservative Trend_.mq4` | FSP suite: higher-timeframe trend filter calling `iCustom("FSP Conservative Entry")`. |
| `FSP_Fast_Trend.mq4` | `FSP Fast Trend_.mq4` | FSP suite: fast trend indicator calling `iCustom("FSP Conservative Entry")`. |
| `FSP_HTF_Trend.mq4` | `FSP HTF Trend_.mq4` | FSP suite: HTF trend indicator calling `iCustom("FSP Fast Entry")`. |
| `FSP_Medium_Aggressive_Entry.mq4` | `FSP Medium Aggressive Entry_.mq4` | FSP suite: medium-aggressive entry indicator using `iBandsOnArray`/`iMAOnArray`. |
| `FSP_Ultra_Aggressive_Entry.mq4` | `FSP Ultra Aggressive Entry_.mq4` | FSP suite: ultra-aggressive entry indicator using `iBandsOnArray`/`iMAOnArray`. |
| `FSP_Ultra_Conservative_Entry.mq4` | `FSP Ultra Conservative Entry_.mq4` | FSP suite: ultra-conservative entry indicator using `iBandsOnArray`/`iMAOnArray`. |
| `Ganns_Signal_Bars_v4.mq4` | `Ganns Signal Bars_v4_.mq4` | 8-buffer `TrendBars` multi-state signal bar indicator using `iCCI`. |
| `Spider_ADX_Cross_Indicator_2.mq4` | `Spider Indicator 2_.mq4` | ADX +DI/-DI crossover chart arrows (`ADXbars=14`). |
| `ADX_Cross_Arrows.mq4` | `file42.mq4` | ADX +DI/-DI crossover arrows (same logic as `Spider_ADX_Cross_Indicator_2.mq4`, without empty header properties). |
| `ADX_Cross_Arrows_with_Alerts.mq4` | `file90.mq4` | ADX +DI/-DI crossover arrows with `SoundON` and `EmailON` alerts. |
| `SilverTrend_Signal_Arrows.mq4` | `SilverTrend_ind.mq4` | Classic SilverTrend breakout buy/sell arrow indicator (`RISK=3`, `SSP=9`). |
| `SilverTrend_Signal_Arrows_alt.mq4` | `file82.mq4` | Identical SilverTrend arrow indicator (minor trailing whitespace difference). |
| `MTF_RSI_Signal_Arrows_EnumTF.mq4` | `file89.mq4` | Multi-timeframe RSI (>55 / <45) signal arrows using `ENUM_TIMEFRAMES TF` and alerts. |
| `MTF_RSI_Signal_Arrows.mq4` | `ind8.mq4` | Same MTF RSI signal arrows using `int TF` for older MT4 builds. |
| `Multi_Indicator_MA_RSI_BB_Arrows.mq4` | `ind10.mq4` | Composite buy/sell signal arrows combining EMA(18/44), RSI(21), Bollinger Bands(15, 0.8), and Bulls/Bears Power(50). |
| `Multi_Indicator_MA_RSI_BB_Arrows_clean.mq4` | `file91.mq4` | Same composite MA+RSI+BB+Bulls/Bears indicator without decompiler hash comment. |
| `Price_HighLow_Reversal_Arrows.mq4` | `Entry.mq4` | "Entry Indicator" plotting reversal arrows at rolling high/low extremes. |
| `Donchian_Channel_Entry_Signal.mq4` | `Entry_Signal.mq4` | "Entry Signal" plotting breakout arrows against a 9-bar Donchian channel (`80%` threshold) with ATR-like spacing. |
| `Profit_Bot_Swing_Alert_Arrows.mq4` | `PROFIT BOT_.mq4` | Swing high/low alternating signal arrows (`24`-bar window) with sound alerts. |
| `BO_BB_HighLow_Alert_Arrows.mq4` | `file98.mq4` | 24-bar `iHighest`/`iLowest` breakout signal arrows (`BB_Alert` / `BO_Alert`) with sound & email alerts. |
| `Dual_Period_HighLow_Arrows.mq4` | `ind12.mq4` | Dual-period (`dist1=14`, `dist2=21`) swing high/low arrow markers. |
| `Hourly_Breakout_Entry_SL_TP_Levels.mq4` | `file92.mq4` | Plots bull/bear entry, stop-loss (`100` pts), and take-profit (`250` pts) levels relative to `TimeFrame=60` bar prices. |
| `Candlestick_Pattern_Detector.mq4` | `ind6.mq4` | Detects and labels classic candlestick patterns (`Hammer`, `IHammer`, `Hang`, `MStar`, `LMarubozu`, etc.). |
| `Median_Close_Reversal_Histogram.mq4` | `Divergence_ind.mq4` | Price-bar histogram highlighting candles whose close reverses across the bar median `(High+Low)/2` after a new high/low. |

### `Indicators/Support_Resistance_Pivots_and_Fibs/` (5 files)

| File Name | Original Name | Description |
|---|---|---|
| `Daily_Fibonacci_Levels.mq4` | `fibo_ind.mq4` | Draws previous-day high/low/open/close and Fibonacci retracement/extension target lines (`tp1..tp3`). |
| `Daily_Fibonacci_Levels_alt.mq4` | `file63.mq4` | Variant of `Daily_Fibonacci_Levels.mq4` with minor property/style differences. |
| `Daily_Pivot_Points.mq4` | `ind11(1).mq4` | Standard daily Pivot Point (`P`, `S1..S3`, `R1..R3`) buffers and chart labels. |
| `Pivot_RS_Levels.mq4` | `Pivot_RS.mq4` | Configurable pivot/support/resistance levels (`Formula` selector). |
| `Fractal_Support_Resistance_Lines.mq4` | `file100.mq4` | Horizontal Support and Resistance lines anchored to `iFractals`. |

### `Indicators/Volume_Neural_and_Utilities/` (4 files)

| File Name | Original Name | Description |
|---|---|---|
| `Volume_Moving_Average.mq4` | `file8.mq4` | Plots tick `Volume` alongside an `nPeriod=5` average volume line. |
| `Profit_Target_Calculator_v0.2.mq4` | `ProfitCalc_.mq4` | `PROFIC-CALC VERSION 0.2` chart overlay drawing profit target lines and active trade summaries for long/short/hedged positions. |
| `Profit_Target_Calculator_v0.2_clean.mq4` | `ind2(1).mq4` | Same `PROFIC-CALC VERSION 0.2` overlay without decompiler hash comment. |
| `MetaNeural_NN_Indicator_v2b.mq4` | `metaneural_nn_indicator_v2b.mq4` | Neural network prediction indicator (`barsCount=500`, `TotalInputNetwork=20`); uses `MT4NSAdapter.dll`. |

---

## 3. Utilities, Data & Documentation

| Category / File Name | Original Name | Description |
|---|---|---|
| `Utilities_and_Data/DataCollector_v2a_CSV_Exporter.mq4` | `DataCollectorV2a.mq4` | Exports OHLC and optional `iCustom` indicator series (`TotalBars=5000`, `TotalInputNetwork=5`, `PredictedBars=3`) to `export.csv` for neural network training. |
| `Docs/Decompile_Expert_Advisor_Guide.txt` | `decompile an Expert advisor.txt` | Text guide outlining dynamic/static analysis steps for `.ex4` files using `x32dbg` and `IDA Pro`. |

---

## 4. Removed Exact Duplicates

The following **28 files** from the original archive were exact byte-for-byte duplicates (verified via SHA-256) of the canonical files listed above and were removed:

| Removed Duplicate File | Identical To (Canonical File) |
|---|---|
| `EA.mq4` | `Expert_Advisors/Grid_and_Martingale/Stochastic_Grid_v1.5_fixed.mq4` |
| `EA3.mq4`, `EA7.mq4`, `EA9.mq4` | `Expert_Advisors/Grid_and_Martingale/Super_Combo_Martingale_EA_fixed.mq4` |
| `EA_fix2.mq4` | `Expert_Advisors/Grid_and_Martingale/MACD_Martingale_EA_v4_fixed.mq4` |
| `EA5.mq4` | `Expert_Advisors/Scalpers/TT_Scalper_EA_unlabeled.mq4` |
| `EA8.mq4`, `demEA_fixed(1).mq4` | `Expert_Advisors/Scalpers/TT_Scalper_EA_fixed.mq4` |
| `EA4.mq4` | `Expert_Advisors/News_and_Neural/Gold_Miner_News_EA_fixed.mq4` |
| `FSP Fast Trend_(1).mq4` | `Indicators/Entry_Signals_and_Arrows/FSP_Fast_Trend.mq4` |
| `file87.mq4` | `Indicators/Entry_Signals_and_Arrows/ADX_Cross_Arrows.mq4` |
| `file84.mq4` | `Indicators/Oscillators_and_Momentum/Bears_Bulls_Power_EMA_alt.mq4` |
| `file48.mq4`, `file97.mq4` | `Indicators/Trend_and_Moving_Averages/Triangular_Moving_Average_TMA.mq4` |
| `file72.mq4` | `Indicators/Trend_and_Moving_Averages/MA_Envelope_6Buffer_clean.mq4` |
| `file57.mq4`, `file81.mq4`, `ind3.mq4` | `Indicators/Oscillators_and_Momentum/MTF_RSI_Threshold_Levels.mq4` |
| `file78.mq4` | `Indicators/Trend_and_Moving_Averages/MTF_ZigZag_Dots.mq4` |
| `file68.mq4` | `Indicators/Entry_Signals_and_Arrows/Candlestick_Pattern_Detector.mq4` |
| `file76.mq4` | `Indicators/Oscillators_and_Momentum/StepMA_Stochastic.mq4` |
| `file83.mq4` | `Indicators/Support_Resistance_Pivots_and_Fibs/Daily_Pivot_Points.mq4` |
| `file85.mq4` | `Indicators/Entry_Signals_and_Arrows/Dual_Period_HighLow_Arrows.mq4` |
| `file86.mq4` | `Indicators/Oscillators_and_Momentum/LSMA_Trend_MACD_Histogram.mq4` |
| `ind10(1).mq4` | `Indicators/Oscillators_and_Momentum/Jurik_RSX_Oscillator.mq4` |
| `file95.mq4` | `Indicators/Entry_Signals_and_Arrows/MTF_RSI_Signal_Arrows.mq4` |
| `ind12(1).mq4` | `Indicators/Trend_and_Moving_Averages/TMA_Centered_ATR_Bands.mq4` |
| `ind2(2).mq4` | `Indicators/Volume_Neural_and_Utilities/Profit_Target_Calculator_v0.2_clean.mq4` |

---

## Notes & Dependencies

- **External DLLs**: `MetaNeural_NN_EA_v218_rev2.mq4`, `MetaNeural_NN_Indicator_v2b.mq4`, and `Tokyo_GBPUSD_H1_Session_EA_v17a.mq4` import external DLLs (`MT4NSAdapter.dll`, `MQLLock_2422_MetaNeural_EA_v218-rev2.dll`, `kernel32.dll`).
- **Custom Indicator Calls (`iCustom`)**:
  - `Gold_Miner_News_EA_fixed.mq4` calls `FFCal_04` (news calendar indicator, not included).
  - `MTF_ZigZag_Dots.mq4` calls standard `ZigZag`.
  - `FSP_Conservative_Trend.mq4` and `FSP_Fast_Trend.mq4` call `FSP Conservative Entry` (rename or copy without underscores in MT4 `MQL4/Indicators/` if compiling/running together).
  - `FSP_HTF_Trend.mq4` calls `FSP Fast Entry` (not included in this archive).
- **Encoding**: Some `.mq4` files (e.g., `Stochastic_Grid_v1.5*.mq4`, `TT_Scalper_EA*.mq4`, `Tokyo_GBPUSD_H1_Session_EA_v17a.mq4`, `Super_Stochastic_Indicator.mq4`, `TMA_Centered_ATR_Bands.mq4`, `KAMA_Envelopes_XAUUSD_Channel.mq4`) are UTF-16 encoded (standard MetaEditor format).


#property copyright ""
#property link      ""

#property indicator_chart_window

extern string strLabelVersion = "--- PROFIC-CALC VERSION 0.2 ---";
extern string strLabelProfit1 = "--- PROFIT 1 PARAMETERS (PCNT WILL OVERRIDE) ---";
extern double dProfitBase = 0.0;
extern double dProfitBasePcnt = 0.0;
extern bool bUseEquityInsteadOfBalance = FALSE;
extern string strLabelProfit2 = "--- PROFIT 2 PARAMETERS (PCNT WILL OVERRIDE) ---";
extern bool bShowProfitStepTarget = TRUE;
extern double dProfitStep = 100.0;
extern double dProfitStepPcnt = 0.0;
extern string strLabelLines = "--- TARGET LINE OPTIONS ---";
extern bool bShowLong = TRUE;
extern color clrLong = DeepSkyBlue;
extern bool bShowShort = TRUE;
extern color clrShort = Fuchsia;
extern bool bShowHedged = TRUE;
extern color clrHedged = White;
extern int iLabelCandleLocation = 20;
extern string strLabelMagicNbr = "--- MAGIC NUMBER (-1 denotes all trades) ---";
extern int iMagicNbr = -1;
extern string strLabelActiveSummary = "--- ACTIVE TRADES SUMMARY DISPLAY ---";
extern bool bShowActiveTradesSummary = TRUE;
extern string strActiveTradesFont = "Arial Black";
extern double iActiveTradesFontSize = 14.0;
extern int xoff = 10;
extern int yoff = 15;
extern int corner = 1;
int Gi_228 = 0;
double Gd_232 = 0.0;
double Gd_240 = 0.0;
double Gd_248 = 0.0;
double Gd_256 = 0.0;
double Gd_264 = 0.0;
double Gd_272 = 0.0;
int Gi_unused_280 = 0;
double Gd_unused_284 = 0.0;
double Gd_unused_292 = 0.0;
double Gd_300 = 0.0;
double Gd_308 = 0.0;
double Gd_unused_316 = 0.0;
double Gd_unused_324 = 0.0;
int Gi_unused_332 = 0;
double Gd_unused_336 = 0.0;
double Gd_unused_344 = 0.0;
double Gd_352 = 0.0;
double Gd_360 = 0.0;
double Gd_unused_368 = 0.0;
double Gd_unused_376 = 0.0;
double Gd_384 = 0.0;

int init() {
   Gd_384 = AccountBalance();
   if (bUseEquityInsteadOfBalance == TRUE) Gd_384 = AccountEquity();
   if (dProfitBasePcnt != 0.0) {
      dProfitBase = NormalizeDouble(Gd_384 * (dProfitBasePcnt / 100.0), 2);
      dProfitBasePcnt = 0.0;
   }
   if (dProfitStepPcnt != 0.0) {
      dProfitStep = NormalizeDouble(Gd_384 * (dProfitStepPcnt / 100.0), 2);
      dProfitStepPcnt = 0.0;
   }
   Gd_248 = dProfitBase;
   Gd_256 = dProfitStep;
   Gd_300 = dProfitBase;
   Gd_308 = dProfitStep;
   Gd_352 = dProfitBase;
   Gd_360 = dProfitStep;
   if (strActiveTradesFont == "") strActiveTradesFont = "Arial";
   start();
   return (0);
}

int deinit() {
   ObjectDelete("pc_profit_base_long_line");
   ObjectDelete("pc_profit_base_long_label");
   ObjectDelete("pc_profit_step_long_line");
   ObjectDelete("pc_profit_step_long_label");
   ObjectDelete("pc_profit_base_short_line");
   ObjectDelete("pc_profit_base_short_label");
   ObjectDelete("pc_profit_step_short_line");
   ObjectDelete("pc_profit_step_short_label");
   ObjectDelete("pc_profit_base_hedged_line");
   ObjectDelete("pc_profit_base_hedged_label");
   ObjectDelete("pc_profit_step_hedged_line");
   ObjectDelete("pc_profit_step_hedged_label");
   ObjectDelete("longprofit");
   ObjectDelete("shortprofit");
   ObjectDelete("hedgeprofit");
   return (0);
}

int start() {
   f0_2(Symbol());
   return (0);
}

// E2864B6B86AB91B0A1316B05EC58429D
void f0_2(string A_symbol_0) {
   double Ld_188;
   double Ld_196;
   double Ld_204;
   double Ld_212;
   double Ld_220;
   double Ld_228;
   int count_8 = 0;
   double Ld_12 = 0.0;
   double Ld_20 = 0.0;
   double Ld_28 = 0.0;
   double Ld_36 = 0.0;
   int count_44 = 0;
   double Ld_48 = 0.0;
   double Ld_56 = 0.0;
   double Ld_64 = 0.0;
   double Ld_72 = 0.0;
   double lotsize_80 = MarketInfo(A_symbol_0, MODE_LOTSIZE);
   double ticksize_88 = MarketInfo(A_symbol_0, MODE_TICKSIZE);
   double tickvalue_96 = MarketInfo(A_symbol_0, MODE_TICKVALUE);
   double minlot_104 = MarketInfo(A_symbol_0, MODE_MINLOT);
   double point_112 = MarketInfo(A_symbol_0, MODE_POINT);
   double digits_120 = MarketInfo(A_symbol_0, MODE_DIGITS);
   double Ld_128 = MarketInfo(A_symbol_0, MODE_SPREAD) * point_112;
   double bid_136 = MarketInfo(A_symbol_0, MODE_BID);
   double ask_144 = MarketInfo(A_symbol_0, MODE_ASK);
   double Ld_unused_152 = 0.0;
   double Ld_unused_160 = 0.0;
   double Ld_unused_168 = 0.0;
   double Ld_unused_176 = 0.0;
   for (int pos_184 = 0; pos_184 < OrdersTotal(); pos_184++) {
      if (OrderSelect(pos_184, SELECT_BY_POS, MODE_TRADES) == FALSE) break;
      if (OrderSymbol() == A_symbol_0 && (OrderMagicNumber() == iMagicNbr || iMagicNbr == -1)) {
         if (OrderType() == OP_BUY) {
            count_8++;
            Ld_12 += OrderLots();
            Ld_20 += OrderProfit() + OrderSwap() + OrderCommission();
         }
         if (OrderType() == OP_SELL) {
            count_44++;
            Ld_48 += OrderLots();
            Ld_56 += OrderProfit() + OrderSwap() + OrderCommission();
         }
      }
   }
   if (count_8 > 0 && count_44 > 0) {
      Gi_228 = count_8 + count_44;
      Gd_232 = Ld_12 - Ld_48;
      Gd_240 = Ld_20 + Ld_56;
   } else {
      Gi_228 = 0;
      Gd_232 = 0.0;
      Gd_240 = 0.0;
   }
   if (count_8 == 0) {
      ObjectDelete("pc_profit_base_long_label");
      ObjectDelete("pc_profit_base_long_line");
      ObjectDelete("pc_profit_step_long_label");
      ObjectDelete("pc_profit_step_long_line");
   }
   if (count_44 == 0) {
      ObjectDelete("pc_profit_base_short_label");
      ObjectDelete("pc_profit_base_short_line");
      ObjectDelete("pc_profit_step_short_label");
      ObjectDelete("pc_profit_step_short_line");
   }
   if (count_8 == 0 || count_44 == 0) {
      ObjectDelete("pc_profit_base_hedged_label");
      ObjectDelete("pc_profit_base_hedged_line");
      ObjectDelete("pc_profit_step_hedged_label");
      ObjectDelete("pc_profit_step_hedged_line");
   }
   if (count_8 + count_44 > 0) {
      Ld_188 = 0.0;
      Ld_196 = 0.0;
      if (count_8 > 0) {
         Ld_188 = (Ld_20 - Gd_300) / (Ld_12 * tickvalue_96);
         Ld_196 = (Ld_20 - Gd_308) / (Ld_12 * tickvalue_96);
         Ld_28 = NormalizeDouble(bid_136 - Ld_188 * ticksize_88, digits_120);
         Ld_36 = NormalizeDouble(bid_136 - Ld_196 * ticksize_88, digits_120);
         if (bShowLong) {
            f0_1("pc_profit_base_long_label", StringConcatenate(" $ ", DoubleToStr(Gd_300, 2), " (", DoubleToStr(100.0 * (Gd_300 / Gd_384), 2), "%)"), Ld_28, clrLong);
            f0_3("pc_profit_base_long_line", Ld_28, clrLong, digits_120);
            if (bShowProfitStepTarget == TRUE) {
               f0_1("pc_profit_step_long_label", StringConcatenate(" $ ", DoubleToStr(Gd_308, 2), " (", DoubleToStr(100.0 * (Gd_308 / Gd_384), 2), "%)"), Ld_36, clrLong);
               f0_3("pc_profit_step_long_line", Ld_36, clrLong, digits_120);
            }
         }
      }
      Ld_204 = 0.0;
      Ld_212 = 0.0;
      if (count_44 > 0) {
         Ld_204 = (Ld_56 - Gd_352) / (Ld_48 * tickvalue_96);
         Ld_212 = (Ld_56 - Gd_360) / (Ld_48 * tickvalue_96);
         Ld_64 = NormalizeDouble(ask_144 + Ld_204 * ticksize_88, digits_120);
         Ld_72 = NormalizeDouble(ask_144 + Ld_212 * ticksize_88, digits_120);
         if (bShowShort) {
            f0_1("pc_profit_base_short_label", StringConcatenate(" $ ", DoubleToStr(Gd_352, 2), " (", DoubleToStr(100.0 * (Gd_352 / Gd_384), 2), "%)"), Ld_64, clrShort);
            f0_3("pc_profit_base_short_line", Ld_64, clrShort, digits_120);
            if (bShowProfitStepTarget == TRUE) {
               f0_1("pc_profit_step_short_label", StringConcatenate(" $ ", DoubleToStr(Gd_360, 2), " (", DoubleToStr(100.0 * (Gd_360 / Gd_384), 2), "% )"), Ld_72, clrShort);
               f0_3("pc_profit_step_short_line", Ld_72, clrShort, digits_120);
            }
         }
      }
      Ld_220 = 0.0;
      Ld_228 = 0.0;
      if (NormalizeDouble(Ld_12 - Ld_48, 2) != 0.0) {
         Ld_220 = (Ld_20 + Ld_56 - Gd_248) / (MathAbs(Ld_12 - Ld_48) * tickvalue_96);
         Ld_228 = (Ld_20 + Ld_56 - Gd_256) / (MathAbs(Ld_12 - Ld_48) * tickvalue_96);
         if (NormalizeDouble(Ld_12, 2) > NormalizeDouble(Ld_48, 2)) {
            Gd_264 = NormalizeDouble(bid_136 - Ld_220 * ticksize_88, digits_120);
            Gd_272 = NormalizeDouble(bid_136 - Ld_228 * ticksize_88, digits_120);
         } else {
            if (NormalizeDouble(Ld_48, 2) > NormalizeDouble(Ld_12, 2)) {
               Gd_264 = NormalizeDouble(ask_144 + Ld_220 * ticksize_88, digits_120);
               Gd_272 = NormalizeDouble(ask_144 + Ld_228 * ticksize_88, digits_120);
            }
         }
         if (bShowHedged) {
            if (Gd_264 != Ld_28 && Gd_264 != Ld_64) {
               f0_1("pc_profit_base_hedged_label", StringConcatenate(" $ ", DoubleToStr(Gd_248, 2), " (", DoubleToStr(100.0 * (Gd_248 / Gd_384), 2), "%)"), Gd_264, clrHedged);
               f0_3("pc_profit_base_hedged_line", Gd_264, clrHedged, digits_120);
            }
            if (bShowProfitStepTarget == TRUE && (Gd_272 != Ld_36 && Gd_272 != Ld_72)) {
               f0_1("pc_profit_step_hedged_label", StringConcatenate(" $ ", DoubleToStr(Gd_256, 2), " (", DoubleToStr(100.0 * (Gd_248 / Gd_384), 2), "%)"), Gd_272, clrHedged);
               f0_3("pc_profit_step_hedged_line", Gd_272, clrHedged, digits_120);
            }
         }
      } else {
         ObjectDelete("pc_profit_base_hedged_label");
         ObjectDelete("pc_profit_base_hedged_line");
         ObjectDelete("pc_profit_step_hedged_label");
         ObjectDelete("pc_profit_step_hedged_line");
      }
   }
   if (bShowActiveTradesSummary == TRUE) f0_0(Ld_20, Ld_12, Ld_56, Ld_48, Gd_240, Gd_232);
}

// CC0E6ACC657AB511326581BDF1677E0A
void f0_1(string A_name_0, string A_text_8, double A_price_16, color A_color_24) {
   if (A_price_16 != 0.0) {
      if (ObjectFind(A_name_0) != 0) {
         ObjectCreate(A_name_0, OBJ_TEXT, 0, Time[iLabelCandleLocation], A_price_16);
         ObjectSetText(A_name_0, A_text_8, 8, "Arial", A_color_24);
      } else {
         ObjectMove(A_name_0, 0, Time[iLabelCandleLocation], A_price_16);
         ObjectSetText(A_name_0, A_text_8, 8, "Arial", A_color_24);
      }
   }
}

// FFCAA643B493573EC6A0A6AFE59C37B8
void f0_3(string A_name_0, double A_price_8, color A_color_16, int Ai_20) {
   if (ObjectFind(A_name_0) != 0) {
      ObjectCreate(A_name_0, OBJ_HLINE, 0, Time[40], A_price_8);
      ObjectSet(A_name_0, OBJPROP_STYLE, STYLE_DASHDOTDOT);
      ObjectSet(A_name_0, OBJPROP_COLOR, A_color_16);
      ObjectSetText(A_name_0, DoubleToStr(A_price_8, Ai_20), 0);
      return;
   }
   ObjectMove(A_name_0, 0, Time[40], A_price_8);
   ObjectSetText(A_name_0, DoubleToStr(A_price_8, Ai_20), 0);
}

// 770371DFB3E7B80FD975C7480A8B5A54
void f0_0(double Ad_0, double Ad_8, double Ad_16, double Ad_24, double Ad_32, double Ad_40) {
   int Li_48 = 50;
   int Li_52 = iActiveTradesFontSize + 8.0;
   if (Ad_8 > 0.0 && bShowLong) {
      ObjectCreate("longprofit", OBJ_LABEL, 0, 0, 0);
      ObjectSet("longprofit", OBJPROP_CORNER, corner);
      ObjectSet("longprofit", OBJPROP_XDISTANCE, xoff);
      ObjectSet("longprofit", OBJPROP_YDISTANCE, yoff + Li_48);
      ObjectSet("longprofit", OBJPROP_BACK, FALSE);
      ObjectSetText("longprofit", StringConcatenate("$", DoubleToStr(Ad_0, 2), " (", DoubleToStr(Ad_8, 2), ")"), iActiveTradesFontSize, strActiveTradesFont, clrLong);
      Li_48 += Li_52;
   } else ObjectDelete("longprofit");
   if (Ad_24 > 0.0 && bShowShort) {
      ObjectCreate("shortprofit", OBJ_LABEL, 0, 0, 0);
      ObjectSet("shortprofit", OBJPROP_CORNER, corner);
      ObjectSet("shortprofit", OBJPROP_XDISTANCE, xoff);
      ObjectSet("shortprofit", OBJPROP_YDISTANCE, yoff + Li_48);
      ObjectSet("shortprofit", OBJPROP_BACK, FALSE);
      ObjectSetText("shortprofit", StringConcatenate("$", DoubleToStr(Ad_16, 2), " (", DoubleToStr(Ad_24, 2), ")"), iActiveTradesFontSize, strActiveTradesFont, clrShort);
      Li_48 += Li_52;
   } else ObjectDelete("shortprofit");
   if (Ad_24 > 0.0 && Ad_8 > 0.0 && bShowHedged) {
      ObjectCreate("hedgeprofit", OBJ_LABEL, 0, 0, 0);
      ObjectSet("hedgeprofit", OBJPROP_CORNER, corner);
      ObjectSet("hedgeprofit", OBJPROP_XDISTANCE, xoff);
      ObjectSet("hedgeprofit", OBJPROP_YDISTANCE, yoff + Li_48);
      ObjectSet("hedgeprofit", OBJPROP_BACK, FALSE);
      ObjectSetText("hedgeprofit", StringConcatenate("$", DoubleToStr(Ad_32, 2), " (", DoubleToStr(Ad_40, 2), ")"), iActiveTradesFontSize, strActiveTradesFont, clrHedged);
      return;
   }
   ObjectDelete("hedgeprofit");
}

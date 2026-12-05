
#property copyright ""
#property link      ""

//#include <stdlib.mqh>
#import "stdlib.ex4"
   string ErrorDescription(int a0); 
#import

extern int MagicNumber = 300030;
extern double Lots = 0.1;
bool Gi_88 = FALSE;
double Gd_92 = 0.02;
double Gd_100 = 3.0;
extern bool ActivateEA = FALSE;
extern int TakeProfit = 280;
extern int MinStopLoss = 160;
extern int Slippage = 3;
extern int MaxPositions = 8;
extern int DelayHours = 2;
extern string ts0 = "---TrailingStopLoss---";
extern string ts1 = " 1. None";
extern string ts2 = " 2. Standard at input";
extern string ts3 = " 3. Trail immediately";
extern int TSMethod = 2;
extern string ts12 = "Settings for Type 2";
extern double TrailingStop = 100.0;
string G_comment_184 = " Third Screen EA V.3.2";
double Gd_192;
int Gi_200;
int Gi_unused_204 = 0;

// E37F0136AA3FFAF149B351F6A4C948E9
int init() {
   Gd_192 = f0_18();
   return (0);
}

// 7CE0ADA5C2747E402EADA6F04C2C2887
int f0_8() {
   bool Li_ret_0 = TRUE;
   for (int pos_4 = 0; pos_4 < OrdersTotal(); pos_4++) {
      if (OrderSelect(pos_4, SELECT_BY_POS, MODE_TRADES) == FALSE) break;
      if (OrderSymbol() == Symbol())
         if (StringSubstr(TimeToStr(OrderOpenTime(), TIME_DATE|TIME_MINUTES), 0, 13) == StringSubstr(TimeToStr(Time[0], TIME_DATE|TIME_MINUTES), 0, 13)) Li_ret_0 = FALSE;
   }
   return (Li_ret_0);
}

// CB17DEBBAA4E3FCCC1627B748C11F14C
void f0_16() {
   double irsi_24 = iRSI(NULL, 0, 14, PRICE_CLOSE, 0);
   double ima_0 = iMA(NULL, PERIOD_D1, 50, 0, MODE_EMA, PRICE_CLOSE, 0);
   double ima_8 = iMA(NULL, PERIOD_D1, 20, 0, MODE_EMA, PRICE_CLOSE, 0);
   double iopen_16 = iOpen(NULL, PERIOD_D1, 0);
   double iclose_56 = iClose(NULL, 0, 1);
   double ihigh_64 = iHigh(NULL, 0, 1);
   double ilow_72 = iLow(NULL, 0, 1);
   double iwpr_32 = iWPR(NULL, PERIOD_H1, 14, 0);
   double iwpr_40 = iWPR(NULL, PERIOD_H1, 14, 1);
   if (iopen_16 > ima_0 && iopen_16 > ima_8 && Bid > ima_0 && Bid > ima_8 && iwpr_32 < -80.0 && f0_4() && f0_10()) {
      Gi_200 = (Bid - Low[1]) / Gd_192;
      if (Gi_200 < MinStopLoss) Gi_200 = MinStopLoss;
      f0_15(0);
      return;
   }
   if (iopen_16 < ima_0 && iopen_16 < ima_8 && Ask < ima_0 && Ask < ima_8 && iwpr_32 > -20.0 && f0_4() && f0_2()) {
      Gi_200 = (High[1] - Ask) / Gd_192;
      if (Gi_200 < MinStopLoss) Gi_200 = MinStopLoss;
      f0_15(1);
      return;
   }
}

// 792CA38593D2232BE04E6146E4A427A1
void f0_7() {
   double icci_40 = iCCI(NULL, 0, 60, PRICE_CLOSE, 1);
   double icci_48 = iCCI(NULL, 0, 60, PRICE_CLOSE, 2);
   double irsi_32 = iRSI(NULL, 0, 14, PRICE_CLOSE, 0);
   for (int pos_88 = 0; pos_88 < OrdersTotal(); pos_88++) {
      if (OrderSelect(pos_88, SELECT_BY_POS, MODE_TRADES) == FALSE) break;
      if (OrderSymbol() == Symbol()) {
         if (OrderMagicNumber() == MagicNumber) {
            if (OrderType() == OP_BUY) f0_14(0, OrderTicket(), OrderOpenPrice(), OrderStopLoss(), OrderTakeProfit());
            if (OrderType() == OP_SELL) f0_14(1, OrderTicket(), OrderOpenPrice(), OrderStopLoss(), OrderTakeProfit());
         }
      }
   }
}

// 8AA8C38D3F650D64561062D895FB0D72
void f0_9() {
   ObjectDelete("D1");
   ObjectDelete("H1");
   ObjectDelete("VER");
   ObjectDelete("EA");
   ObjectCreate("D1", OBJ_LABEL, 0, 0, 0);
   ObjectCreate("H1", OBJ_LABEL, 0, 0, 0);
   ObjectCreate("VER", OBJ_LABEL, 0, 0, 0);
   ObjectCreate("EA", OBJ_LABEL, 0, 0, 0);
   ObjectSet("VER", OBJPROP_CORNER, 1);
   ObjectSet("VER", OBJPROP_XDISTANCE, 5);
   ObjectSet("VER", OBJPROP_YDISTANCE, 15);
   ObjectSet("VER", OBJPROP_BACK, FALSE);
   ObjectSetText("VER", "V.3.2", 8, "Courier New", Black);
   ObjectSet("D1", OBJPROP_CORNER, 1);
   ObjectSet("D1", OBJPROP_XDISTANCE, 30);
   ObjectSet("D1_EMA", OBJPROP_YDISTANCE, 90);
   ObjectSet("D1_EMA", OBJPROP_BACK, FALSE);
   ObjectSetText("D1", "", 10, "Webdings", Black);
   ObjectSet("H1", OBJPROP_CORNER, 1);
   ObjectSet("H1", OBJPROP_XDISTANCE, 30);
   ObjectSet("H1", OBJPROP_YDISTANCE, 92);
   ObjectSet("H1", OBJPROP_BACK, FALSE);
   ObjectSetText("H1", "", 10, "Webdings", Black);
   ObjectSet("EA", OBJPROP_CORNER, 1);
   ObjectSet("EA", OBJPROP_XDISTANCE, 5);
   ObjectSet("EA", OBJPROP_YDISTANCE, 30);
   ObjectSet("EA", OBJPROP_BACK, FALSE);
   ObjectSetText("EA", "", 10, "Arial Black", Black);
   if (ActivateEA == TRUE) ObjectSetText("EA", "EA Enable", 10, "Arial Black", Green);
   if (ActivateEA == FALSE) ObjectSetText("EA", "EA Disable", 10, "Arial Black", Red);
}

// B9829B8287B3EEF5A6A1833AFB21CE79
void f0_13() {
   bool Li_80 = FALSE;
   bool Li_84 = FALSE;
   bool Li_88 = FALSE;
   double irsi_24 = iRSI(NULL, 0, 14, PRICE_CLOSE, 0);
   double ima_0 = iMA(NULL, PERIOD_D1, 50, 0, MODE_EMA, PRICE_CLOSE, 0);
   double ima_8 = iMA(NULL, PERIOD_D1, 20, 0, MODE_EMA, PRICE_CLOSE, 0);
   double iopen_16 = iOpen(NULL, PERIOD_D1, 0);
   double iclose_56 = iClose(NULL, 0, 1);
   double ihigh_64 = iHigh(NULL, 0, 1);
   double ilow_72 = iLow(NULL, 0, 1);
   double iwpr_32 = iWPR(NULL, PERIOD_H1, 14, 0);
   double iwpr_40 = iWPR(NULL, 0, 14, 1);
   f0_9();
   if (iopen_16 > ima_0 && iopen_16 > ima_8 && Bid > ima_0 && Bid > ima_8) {
      ObjectSetText("D1", "5", 30, "Webdings", Green);
      Li_80 = TRUE;
      Li_84 = FALSE;
      Li_88 = FALSE;
   }
   if (iopen_16 > ima_0 && iopen_16 > ima_8 && Bid > ima_0 && Bid < ima_8) {
      ObjectSetText("D1", "5", 30, "Webdings", Yellow);
      Li_80 = FALSE;
      Li_84 = FALSE;
      Li_88 = TRUE;
   }
   if (iopen_16 < ima_0 && iopen_16 < ima_8 && Ask < ima_0 && Ask < ima_8) {
      ObjectSetText("D1", "6", 30, "Webdings", Red);
      Li_80 = TRUE;
      Li_84 = TRUE;
      Li_88 = FALSE;
   }
   if (iopen_16 < ima_0 && iopen_16 < ima_8 && Ask < ima_0 && Ask > ima_8) {
      ObjectSetText("D1", "6", 30, "Webdings", Yellow);
      Li_80 = FALSE;
      Li_84 = FALSE;
      Li_88 = TRUE;
   }
   if ((iopen_16 > ima_0 && iopen_16 < ima_8) || (iopen_16 < ima_0 && iopen_16 > ima_8)) {
      ObjectSetText("D1", "r", 30, "Webdings", Yellow);
      Li_80 = FALSE;
      Li_84 = FALSE;
      Li_88 = TRUE;
   }
   if (Li_80 == TRUE && iwpr_32 < -80.0) ObjectSetText("H1", "5", 30, "Webdings", Green);
   if (Li_80 == TRUE && iwpr_32 > -20.0) ObjectSetText("H1", "r", 30, "Webdings", Yellow);
   if (Li_84 == TRUE && iwpr_32 > -20.0) ObjectSetText("H1", "6", 30, "Webdings", Red);
   if (Li_84 == TRUE && iwpr_32 < -80.0) ObjectSetText("H1", "r", 30, "Webdings", Yellow);
   if (Li_80 == TRUE && iwpr_32 > -80.0 && iwpr_32 < -20.0) ObjectSetText("H1", "5", 30, "Webdings", Yellow);
   if (Li_84 == TRUE && iwpr_32 > -80.0 && iwpr_32 < -20.0) ObjectSetText("H1", "6", 30, "Webdings", Yellow);
   if (Li_88 == TRUE) ObjectSetText("H1", "", 30, "Webdings", Yellow);
}

// EA2B2676C28C0DB26D39331A336C6B92
void start() {
   if (Bars < 100 || IsTradeAllowed() == FALSE) return;
   f0_13();
   if (ActivateEA != FALSE) {
      if (f0_3() < MaxPositions) {
         if (!(f0_8())) return;
         f0_16();
         return;
      }
      f0_7();
   }
}

// 3DF3F7092720CE955A21B3DEE7C169B5
int f0_4() {
   bool Li_ret_0 = TRUE;
   for (int pos_4 = 0; pos_4 < OrdersTotal(); pos_4++) {
      if (OrderSelect(pos_4, SELECT_BY_POS, MODE_TRADES) == FALSE) break;
      if (OrderSymbol() == Symbol())
         if (TimeHour(TimeCurrent() - OrderOpenTime()) < DelayHours) Li_ret_0 = FALSE;
   }
   return (Li_ret_0);
}

// 8DD80E63C4EB34E786ED34A52905BC53
int f0_10() {
   bool Li_ret_0 = TRUE;
   for (int pos_4 = 0; pos_4 < OrdersTotal(); pos_4++) {
      if (OrderSelect(pos_4, SELECT_BY_POS, MODE_TRADES) == FALSE) break;
      if (OrderSymbol() == Symbol())
         if (OrderType() == OP_SELL) Li_ret_0 = FALSE;
   }
   return (Li_ret_0);
}

// 28D2071E653461E5824B1812A6D15E2F
int f0_2() {
   bool Li_ret_0 = TRUE;
   for (int pos_4 = 0; pos_4 < OrdersTotal(); pos_4++) {
      if (OrderSelect(pos_4, SELECT_BY_POS, MODE_TRADES) == FALSE) break;
      if (OrderSymbol() == Symbol())
         if (OrderType() == OP_BUY) Li_ret_0 = FALSE;
   }
   return (Li_ret_0);
}

// C8AAC35318210C170F4CA27D94E95011
void f0_15(int Ai_0) {
   int ticket_4;
   int error_8;
   int ticket_12;
   double Ld_24;
   double Ld_32;
   RefreshRates();
   double lots_16 = f0_19();
   if (Ai_0 == 0) {
      ticket_4 = OrderSend(Symbol(), OP_BUY, lots_16, Ask, Slippage, 0, 0, G_comment_184, MagicNumber, 0, Green);
      if (ticket_4 > 0) {
         ticket_12 = ticket_4;
         OrderSelect(ticket_12, SELECT_BY_TICKET, MODE_TRADES);
         if (Gi_200 != 0 || TakeProfit != 0) {
            Ld_24 = 0;
            if (TakeProfit > 0) Ld_24 = f0_17(OrderOpenPrice(), TakeProfit);
            Ld_32 = 0;
            if (Gi_200 > 0) {
               Ld_32 = f0_11(Bid, Gi_200);
               Ld_32 = f0_12(0, Bid, Ld_32);
            }
            if (Digits > 0) {
               Ld_32 = NormalizeDouble(Ld_32, Digits);
               Ld_24 = NormalizeDouble(Ld_24, Digits);
            }
            f0_20(ticket_12, OrderOpenPrice(), Ld_32, Ld_24, LightGreen);
         }
      }
   } else {
      if (Ai_0 == 1) {
         ticket_4 = OrderSend(Symbol(), OP_SELL, lots_16, Bid, Slippage, 0, 0, G_comment_184, MagicNumber, 0, Red);
         if (ticket_4 > 0) {
            ticket_12 = ticket_4;
            OrderSelect(ticket_12, SELECT_BY_TICKET, MODE_TRADES);
            if (Gi_200 != 0 || TakeProfit != 0) {
               Ld_24 = 0;
               if (TakeProfit > 0) Ld_24 = f0_5(OrderOpenPrice(), TakeProfit);
               Ld_32 = 0;
               if (Gi_200 > 0) {
                  Ld_32 = f0_1(OrderOpenPrice(), Gi_200);
                  Ld_32 = f0_12(1, Ask, Ld_32);
               }
               if (Digits > 0) {
                  Ld_32 = NormalizeDouble(Ld_32, Digits);
                  Ld_24 = NormalizeDouble(Ld_24, Digits);
               }
               f0_20(ticket_12, OrderOpenPrice(), Ld_32, Ld_24, LightGreen);
            }
         }
      }
   }
   if (ticket_4 < 0) {
      error_8 = GetLastError();
      Print("OrderSend failed with error(" + error_8 + ") " + ErrorDescription(error_8) + " Lots:" + DoubleToStr(lots_16, 2));
   }
}

// F235F73FF9E6C9B0402F9856A41D6B1B
int f0_20(int A_ticket_0, double A_price_4, double A_price_12, double A_price_20, color A_color_28) {
   int error_36;
   int count_32 = 0;
   while (count_32 < 3) {
      if (OrderModify(A_ticket_0, A_price_4, A_price_12, A_price_20, 0, A_color_28)) count_32 = 3;
      else {
         error_36 = GetLastError();
         Print(count_32, " Error modifying order : (", error_36, ") " + ErrorDescription(error_36));
         if (error_36 > 0/* NO_ERROR */) count_32++;
      }
   }
   return (0);
}

// 3B4FF059E3EA91105A3BBDBF7628BC6B
int f0_3() {
   int count_0 = 0;
   int count_4 = 0;
   for (int pos_8 = 0; pos_8 < OrdersTotal(); pos_8++) {
      if (OrderSelect(pos_8, SELECT_BY_POS, MODE_TRADES) == FALSE) break;
      if (OrderSymbol() == Symbol()) {
         if (OrderMagicNumber() == MagicNumber) {
            if (OrderType() == OP_BUY) count_0++;
            if (OrderType() == OP_SELL) count_4++;
         }
      }
   }
   if (count_0 > 0) return (count_0);
   return (count_4);
}

// EBFE91FAEB07FF5788FD1001AD46AE29
double f0_19() {
   int hist_total_8 = OrdersHistoryTotal();
   int count_12 = 0;
   if (!Gi_88) return (Lots);
   double Ld_ret_0 = NormalizeDouble(AccountFreeMargin() * Gd_92 / 1000.0, 1);
   if (Gd_100 > 0.0) {
      for (int pos_16 = hist_total_8 - 1; pos_16 >= 0; pos_16--) {
         if (OrderSelect(pos_16, SELECT_BY_POS, MODE_HISTORY) == FALSE) {
            Print("Error in history!");
            break;
         }
         if (OrderSymbol() != Symbol() || OrderType() > OP_SELL) continue;
         if (OrderProfit() > 0.0) break;
         if (OrderProfit() < 0.0) count_12++;
      }
      if (count_12 > 1) Ld_ret_0 = NormalizeDouble(Ld_ret_0 - Ld_ret_0 * count_12 / Gd_100, 1);
   }
   if (Ld_ret_0 < 0.1) Ld_ret_0 = 0.1;
   return (Ld_ret_0);
}

// D1F1DB447EF654C1839D0A416E1B4F67
double f0_18() {
   double Ld_ret_0;
   if (Digits < 4) Ld_ret_0 = 0.01;
   else Ld_ret_0 = 0.0001;
   return (Ld_ret_0);
}

// A04259EF619300E271488B8ABD9DF8A9
double f0_11(double Ad_0, int Ai_8) {
   if (Ai_8 == 0) return (0);
   return (Ad_0 - Ai_8 * Gd_192);
}

// 0D578CA46072792DE50D5B9F5F5F8784
double f0_1(double Ad_0, int Ai_8) {
   if (Ai_8 == 0) return (0);
   return (Ad_0 + Ai_8 * Gd_192);
}

// CE75B31DDDC1519B313C4C612EF22D86
double f0_17(double Ad_0, int Ai_8) {
   if (Ai_8 == 0) return (0);
   return (Ad_0 + Ai_8 * Gd_192);
}

// 4347D7B92E8469B198EAA742F66BBE62
double f0_5(double Ad_0, int Ai_8) {
   if (Ai_8 == 0) return (0);
   return (Ad_0 - Ai_8 * Gd_192);
}

// AC59D19EB26D3BD7783A8B081A899F27
double f0_12(int Ai_0, double Ad_4, double Ad_12) {
   if (Ad_12 < 0.1) return (Ad_12);
   double Ld_20 = MarketInfo(Symbol(), MODE_STOPLEVEL);
   if (Digits == 3 || Digits == 5) Ld_20 /= 10.0;
   if (Ai_0 == 0)
      if (Ad_4 - Ad_12 < Ld_20 * Gd_192) Ad_12 = Ad_4 - Ld_20 * Gd_192;
   if (Ai_0 == 1)
      if (Ad_12 - Ad_4 < Ld_20 * Gd_192) Ad_12 = Ad_4 + Ld_20 * Gd_192;
   return (Ad_12);
}

// BB617BC252818B36E9A692DB7FF732AD
void f0_14(int Ai_0, int Ai_4, double Ad_8, double Ad_16, double Ad_24) {
   switch (TSMethod) {
   case 2:
      f0_6(Ai_0, Ai_4, Ad_8, Ad_16, Ad_24);
      return;
   case 3:
      f0_0(Ai_0, Ai_4, Ad_8, Ad_16, Ad_24);
      return;
      return;
   }
}

// 0B3A07A46F55103165E675CE86339A06
void f0_0(int Ai_0, int A_ticket_4, double A_price_8, double Ad_16, double A_price_24) {
   double Ld_36;
   double bid_44;
   double ask_52;
   double price_60;
   double price_68;
   int digits_32 = MarketInfo(Symbol(), MODE_DIGITS);
   if (Ai_0 == 0) {
      bid_44 = MarketInfo(Symbol(), MODE_BID);
      Ld_36 = Gi_200 * Gd_192;
      if (bid_44 - Ad_16 > Ld_36) {
         price_60 = bid_44 - Ld_36;
         if (digits_32 > 0) price_60 = NormalizeDouble(price_60, digits_32);
         price_60 = f0_12(0, bid_44, price_60);
         if (Ad_16 >= price_60) return;
         OrderModify(A_ticket_4, A_price_8, price_60, A_price_24, 0, LightGreen);
         return;
      }
   }
   if (Ai_0 == 1) {
      ask_52 = MarketInfo(Symbol(), MODE_ASK);
      Ld_36 = Gi_200 * Gd_192;
      if (Ad_16 - ask_52 > Ld_36) {
         price_68 = ask_52 + Ld_36;
         if (digits_32 > 0) price_68 = NormalizeDouble(price_68, digits_32);
         price_68 = f0_12(1, ask_52, price_68);
         if (Ad_16 > price_68) OrderModify(A_ticket_4, A_price_8, price_68, A_price_24, 0, DarkOrange);
      }
   }
}

// 6DF079A33054B81C37AB837A01C1162F
void f0_6(int Ai_0, int A_ticket_4, double A_price_8, double Ad_16, double A_price_24) {
   double bid_44;
   double ask_52;
   double price_60;
   double price_68;
   double Ld_36 = TrailingStop * Gd_192;
   int digits_32 = MarketInfo(Symbol(), MODE_DIGITS);
   if (Ai_0 == 0) {
      bid_44 = MarketInfo(Symbol(), MODE_BID);
      price_60 = bid_44 - Ld_36;
      if (digits_32 > 0) price_60 = NormalizeDouble(price_60, digits_32);
      price_60 = f0_12(0, bid_44, price_60);
      if (bid_44 - A_price_8 > Ld_36 && Ad_16 < price_60) OrderModify(A_ticket_4, A_price_8, price_60, A_price_24, 0, LightGreen);
   } else {
      if (Ai_0 == 1) {
         ask_52 = MarketInfo(Symbol(), MODE_ASK);
         Ld_36 = TrailingStop * Gd_192;
         price_68 = ask_52 + Ld_36;
         if (digits_32 > 0) price_68 = NormalizeDouble(price_68, digits_32);
         price_68 = f0_12(1, ask_52, price_68);
         if (A_price_8 - ask_52 > Ld_36 && Ad_16 > price_68) OrderModify(A_ticket_4, A_price_8, price_68, A_price_24, 0, DarkOrange);
      }
   }
}

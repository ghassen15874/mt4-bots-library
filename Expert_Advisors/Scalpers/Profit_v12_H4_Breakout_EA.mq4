
#property copyright ""
#property link      ""

extern string RunEAonTimeframe = "H4";
extern string Productskey = "V12P-CD12-OYTR-CVXZ-85KJ-RE66";
extern string Products = "EA Profit V12 (Protrader)";
extern int MagicNumber = 2558;
extern string SettingOrder = "SettingOrder";
extern int RangePoint = 0;
extern int AddPoint = 3;
extern double LotSize = 0.01;
extern int TakeProfit = 40;
extern int StopLoss = 20;
extern int TrailingStop = 2;
extern string MoneyManagement = "AutoMoneyManagement";
extern bool AutoMoneyManagement = FALSE;
extern double PercentToRisk = 1.0;
extern double PercentSafety = 50.0;
bool Gi_168 = TRUE;
int Gi_172 = 0;
int Gi_176 = 0;


int init() {
   return (0);
}


int deinit() {
   return (0);
}


int start() {
   double Ld_28;
   double Ld_36;
   f0_4();
   if (Productskey != "V12P-CD12-OYTR-CVXZ-85KJ-RE66") Comment("\n ERROR :: Invalid Productskey !");
   if (Productskey != "V12P-CD12-OYTR-CVXZ-85KJ-RE66") return (0);
   if (Period() != PERIOD_H4) Comment("\n ERROR :: Invalid Timeframe, Please Switch to H4 !");
   if (Period() != PERIOD_H4) return (0);
   double Ld_0 = PercentToRisk / 1000.0;
   if (AutoMoneyManagement) LotSize = NormalizeDouble(AccountBalance() * Ld_0 / PercentSafety / MarketInfo(Symbol(), MODE_TICKVALUE), 2);
   double Ld_8 = MarketInfo(Symbol(), MODE_STOPLEVEL) * f0_2();
   double ivolume_16 = iVolume(NULL, 0, 0);
   int Li_24 = TimeCurrent() + 59 * Period();
   if (High[1] - Ask < Ld_8) Ld_28 = Ask + RangePoint * f0_2();
   else Ld_28 = High[1] + AddPoint * f0_2();
   if (Bid - Low[1] < Ld_8) Ld_36 = Bid - RangePoint * f0_2();
   else Ld_36 = Low[1] - AddPoint * f0_2();
   if (OrdersTotal() == 0) {
      if (ivolume_16 <= 3.0) {
         f0_3(Symbol(), OP_BUYSTOP, LotSize, Ld_28, Ld_28 - StopLoss * f0_2(), Ld_28 + TakeProfit * f0_2(), "_Buy_", MagicNumber, Li_24, Navy);
         f0_3(Symbol(), OP_SELLSTOP, LotSize, Ld_36, Ld_36 + StopLoss * f0_2(), Ld_36 - TakeProfit * f0_2(), "_Sell_", MagicNumber, Li_24, Crimson);
      }
   }
   if (OrdersTotal() == 2) {
      for (int pos_44 = 0; pos_44 < OrdersTotal(); pos_44++) {
         OrderSelect(pos_44, SELECT_BY_POS, MODE_TRADES);
         if (OrderSymbol() == Symbol()) {
            if (OrderMagicNumber() == MagicNumber) {
               if (Gi_168) {
                  if (OrderType() == OP_BUY) f0_5(OP_SELLSTOP, MagicNumber);
                  if (OrderType() == OP_SELL) f0_5(OP_BUYSTOP, MagicNumber);
               }
            }
         }
      }
   }
   if (OrdersTotal() > 0) {
      if (Gi_172 > 0) f0_0();
      if (TrailingStop > 0) f0_1();
   }
   return (0);
}


void f0_3(string A_symbol_0, int A_cmd_8, double A_lots_12, double A_price_20, double A_price_28, double A_price_36, string A_comment_44, int A_magic_52, int A_datetime_56, color A_color_60) {
   int ticket_64 = OrderSend(A_symbol_0, A_cmd_8, A_lots_12, A_price_20, 2, A_price_28, A_price_36, A_comment_44, A_magic_52, A_datetime_56, A_color_60);
   if (ticket_64 > 0) {
      if (OrderSelect(ticket_64, SELECT_BY_TICKET, MODE_TRADES)) OrderPrint();
   } else Print("Cannot send order because of : ", GetLastError());
}


void f0_5(int A_cmd_0, int A_magic_4) {
   for (int pos_8 = 0; pos_8 < OrdersTotal(); pos_8++) {
      OrderSelect(pos_8, SELECT_BY_POS, MODE_TRADES);
      if (OrderType() == A_cmd_0)
         if (OrderMagicNumber() == A_magic_4) OrderDelete(OrderTicket(), CLR_NONE);
   }
}


double f0_2() {
   double Ld_ret_0;
   if (Digits == 5 || Digits == 3) Ld_ret_0 = 10.0 * Point;
   else Ld_ret_0 = Point;
   return (Ld_ret_0);
}


void f0_0() {
   for (int pos_0 = 0; pos_0 < OrdersTotal(); pos_0++) {
      OrderSelect(pos_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
         if (OrderType() == OP_BUY) {
            if (Bid - OrderOpenPrice() > f0_2() * Gi_172) {
               if (OrderStopLoss() < OrderOpenPrice()) {
                  OrderModify(OrderTicket(), OrderOpenPrice(), OrderOpenPrice() + f0_2() * Gi_176, OrderTakeProfit(), 0, CLR_NONE);
                  return;
               }
            }
         }
         if (OrderType() == OP_SELL) {
            if (OrderOpenPrice() - Ask > f0_2() * Gi_172) {
               if (OrderStopLoss() > OrderOpenPrice()) {
                  OrderModify(OrderTicket(), OrderOpenPrice(), OrderOpenPrice() - f0_2() * Gi_176, OrderTakeProfit(), 0, CLR_NONE);
                  return;
               }
            }
         }
      }
   }
}


void f0_1() {
   for (int pos_0 = 0; pos_0 < OrdersTotal(); pos_0++) {
      OrderSelect(pos_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
         if (OrderType() == OP_BUY) {
            if (Bid - OrderOpenPrice() > f0_2() * TrailingStop) {
               if (OrderStopLoss() < Bid - f0_2() * TrailingStop || OrderStopLoss() == 0.0) {
                  OrderModify(OrderTicket(), OrderOpenPrice(), Bid - f0_2() * TrailingStop, OrderTakeProfit(), 0, CLR_NONE);
                  return;
               }
            }
         }
         if (OrderType() == OP_SELL) {
            if (OrderOpenPrice() - Ask > f0_2() * TrailingStop) {
               if (OrderStopLoss() > Ask + f0_2() * TrailingStop || OrderStopLoss() == 0.0) {
                  OrderModify(OrderTicket(), OrderOpenPrice(), Ask + f0_2() * TrailingStop, OrderTakeProfit(), 0, CLR_NONE);
                  return;
               }
            }
         }
      }
   }
}


void f0_4() {
   ObjectCreate("EAname", OBJ_LABEL, 0, 0, 0);
   ObjectSet("EAname", OBJPROP_CORNER, 1);
   ObjectSet("EAname", OBJPROP_XDISTANCE, 20);
   ObjectSet("EAname", OBJPROP_YDISTANCE, 20);
   ObjectSetText("EAname", "EA Profit V12 (Protrader)" + "(" + Symbol() + ")", 30, "Browallia New", Gold);
   ObjectCreate("klc20", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc20", "Forex Server :: " + AccountServer(), 16, "Browallia New", Gold);
   ObjectSet("klc20", OBJPROP_CORNER, 1);
   ObjectSet("klc20", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc20", OBJPROP_YDISTANCE, 60);
   ObjectCreate("klc32", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc32", "AccountNumber :: " + AccountNumber(), 16, "Browallia New", Gold);
   ObjectSet("klc32", OBJPROP_CORNER, 1);
   ObjectSet("klc32", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc32", OBJPROP_YDISTANCE, 80);
   ObjectCreate("klc21", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc21", "Lots :: " + DoubleToStr(LotSize, 2), 16, "Browallia New", Gold);
   ObjectSet("klc21", OBJPROP_CORNER, 1);
   ObjectSet("klc21", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc21", OBJPROP_YDISTANCE, 100);
   ObjectCreate("klc22", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc22", "Balance :: " + DoubleToStr(AccountBalance(), 2), 16, "Browallia New", Gold);
   ObjectSet("klc22", OBJPROP_CORNER, 1);
   ObjectSet("klc22", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc22", OBJPROP_YDISTANCE, 120);
   ObjectCreate("klc23", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc23", "Equity :: " + DoubleToStr(AccountEquity(), 2), 16, "Browallia New", Gold);
   ObjectSet("klc23", OBJPROP_CORNER, 1);
   ObjectSet("klc23", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc23", OBJPROP_YDISTANCE, 140);
   ObjectCreate("klc24", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc24", "TotalProfit :: " + DoubleToStr(AccountProfit(), 2), 16, "Browallia New", Gold);
   ObjectSet("klc24", OBJPROP_CORNER, 1);
   ObjectSet("klc24", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc24", OBJPROP_YDISTANCE, 160);
   ObjectCreate("klc27", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc27", "OrdersTotal :: " + OrdersTotal(), 16, "Browallia New", Gold);
   ObjectSet("klc27", OBJPROP_CORNER, 1);
   ObjectSet("klc27", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc27", OBJPROP_YDISTANCE, 180);
   ObjectCreate("klc29", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc29", "DayOfWeek :: " + DayOfWeek(), 16, "Browallia New", Gold);
   ObjectSet("klc29", OBJPROP_CORNER, 1);
   ObjectSet("klc29", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc29", OBJPROP_YDISTANCE, 200);
   ObjectCreate("klc26", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc26", "Timeserver :: " + TimeToStr(TimeCurrent(), TIME_DATE|TIME_MINUTES), 16, "Browallia New", Gold);
   ObjectSet("klc26", OBJPROP_CORNER, 1);
   ObjectSet("klc26", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc26", OBJPROP_YDISTANCE, 220);
   ObjectCreate("klc30", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc30", "EA Expireyear :: " + 2018, 16, "Browallia New", Gold);
   ObjectSet("klc30", OBJPROP_CORNER, 1);
   ObjectSet("klc30", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc30", OBJPROP_YDISTANCE, 240);
   ObjectCreate("klc31", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc31", "EA Productskey :: " + Productskey, 16, "Browallia New", Gold);
   ObjectSet("klc31", OBJPROP_CORNER, 1);
   ObjectSet("klc31", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc31", OBJPROP_YDISTANCE, 260);
   ObjectCreate("klc19", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc19", "_________________", 90, "Tahoma", Red);
   ObjectSet("klc19", OBJPROP_CORNER, 1);
   ObjectSet("klc19", OBJPROP_XDISTANCE, 1200);
   ObjectSet("klc19", OBJPROP_YDISTANCE, 270);
   ObjectCreate("klc18", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc18", "_________________", 90, "Tahoma", White);
   ObjectSet("klc18", OBJPROP_CORNER, 1);
   ObjectSet("klc18", OBJPROP_XDISTANCE, 1200);
   ObjectSet("klc18", OBJPROP_YDISTANCE, 280);
   ObjectCreate("klc17", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc17", "_________________", 90, "Tahoma", Blue);
   ObjectSet("klc17", OBJPROP_CORNER, 1);
   ObjectSet("klc17", OBJPROP_XDISTANCE, 1200);
   ObjectSet("klc17", OBJPROP_YDISTANCE, 290);
   ObjectCreate("klc16", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc16", "_________________", 90, "Tahoma", Blue);
   ObjectSet("klc16", OBJPROP_CORNER, 1);
   ObjectSet("klc16", OBJPROP_XDISTANCE, 1200);
   ObjectSet("klc16", OBJPROP_YDISTANCE, 295);
   ObjectCreate("klc15", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc15", "_________________", 90, "Tahoma", White);
   ObjectSet("klc15", OBJPROP_CORNER, 1);
   ObjectSet("klc15", OBJPROP_XDISTANCE, 1200);
   ObjectSet("klc15", OBJPROP_YDISTANCE, 305);
   ObjectCreate("klc14", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc14", "_________________", 90, "Tahoma", Red);
   ObjectSet("klc14", OBJPROP_CORNER, 1);
   ObjectSet("klc14", OBJPROP_XDISTANCE, 1200);
   ObjectSet("klc14", OBJPROP_YDISTANCE, 315);
   ObjectCreate("klc13", OBJ_LABEL, 0, 0, 0);
   ObjectSetText("klc13", "THAILAND", 50, "Tahoma", Red);
   ObjectSet("klc13", OBJPROP_CORNER, 1);
   ObjectSet("klc13", OBJPROP_XDISTANCE, 10);
   ObjectSet("klc13", OBJPROP_YDISTANCE, 330);
}

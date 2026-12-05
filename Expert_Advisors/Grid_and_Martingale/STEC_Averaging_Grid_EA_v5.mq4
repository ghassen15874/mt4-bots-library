/*

*/
#property copyright "Copyright © 2014, Alice_AS - STEC Group"
#property link      "https://www.facebook.com/groups/stec.group/"

//#include <stdlib.mqh>
#import "stdlib.ex4"
   string ErrorDescription(int a0); // DA69CBAFF4D38B87377667EEC549DE5A
#import

string Gs_76 = "EA STEC AVERAGING BACKUP v5";
extern string Setting_______________0 = "--------------------------";
extern bool EA_OFF_AfterClear = FALSE;
extern bool BrokerIsECN = FALSE;
extern int MagicNumber = 123123123;
string Gs_104 = "avg backup v5";
extern string Setting_______________1 = "---------- Lot Management";
extern bool Use_Compound = TRUE;
extern double Ketahanan = 50000.0;
extern double Manual_LotSize = 0.01;
extern string Setting_______________2a = "---------- PipStep + TimeFilter";
extern bool UsePipStepWithCandle = TRUE;
extern double PipStepTime1 = 20.0;
extern string Start1 = "00:00";
extern string End1 = "12:00";
extern double PipStepTime2 = 20.0;
extern string Start2 = "12:00";
extern string End2 = "23:59";
extern string Setting_______________2b = "---------- Averaging";
extern bool UsePyramiding = TRUE;
extern double Multiply = 1.6;
extern int MaxLevels = 20;
extern string Setting_______________3 = "---------- SL & TP Management";
extern bool Accumulative_BuySell_Profit = FALSE;
extern int TakeProfit_in_Pips = 1000;
extern double TargetPercent_PerTrade = 0.5;
extern double TargetPercent_PerDay = 3.0;
int Gi_256 = 0;
int Gi_260 = 2;
int Gi_264 = 10;
double Gd_268 = 0.0;
double Gd_276;
double Gd_284;
double Gd_292;
double Gd_300;
string Gs_308;
string Gs_316;
string Gs_324;
string Gs_332;
int Gi_344;
int Gi_372;
int Gi_380;
string Gs_384;
double Gd_392;
double Gd_400;
string Gs_416;
string Gs_424;
string Gs_432;
string Gs_440;
string Gs_448;
string Gs_456;
double Gd_464;
double Gd_472;
double Gd_480;
bool Gi_488;
bool Gi_492;
int Gi_496;
int Gi_500;
int Gi_504;

// E37F0136AA3FFAF149B351F6A4C948E9
int init() {
   if (Digits == 3 || Digits == 5) Gd_268 = 10.0 * Point;
   if (Digits == 2 || Digits == 4) Gd_268 = Point;
   Gi_264 *= Gd_268;
   ObjectsDeleteAll(WindowOnDropped(), OBJ_LABEL);
   Gs_308 = TimeToStr(TimeCurrent(), TIME_DATE);
   return (0);
}

// 52D46093050F38C27267BCE42543EF60
int deinit() {
   return (0);
}

// EA2B2676C28C0DB26D39331A336C6B92
int start() {
   string Lsa_0[256];
   int Li_12;
   double Ld_16;
   double Ld_24;
   int Li_64;
   int Li_68;
   double Ld_72;
   double Ld_80;
   double Ld_108;
   int Li_140;
   for (int Li_4 = 0; Li_4 < 256; Li_4++) Lsa_0[Li_4] = CharToStr(Li_4);
   int Li_8 = StrToInteger(Lsa_0[38] + Lsa_0[85] + Lsa_0[112] + Lsa_0[121] + Lsa_0[32] + Lsa_0[82] + Lsa_0[105] + Lsa_0[103] + Lsa_0[104] + Lsa_0[116] + Lsa_0[32] + Lsa_0[169] +
      Lsa_0[32] + Lsa_0[75] + Lsa_0[97] + Lsa_0[122] + Lsa_0[97] + Lsa_0[111] + Lsa_0[111] + Lsa_0[32] + Lsa_0[50] + Lsa_0[48] + Lsa_0[49] + Lsa_0[49] + Lsa_0[32]);
   Comment(Gs_76, " - facebook.com/groups/stec.group/");
   Gs_316 = TimeToStr(TimeCurrent(), TIME_DATE);
   if (Gs_308 != Gs_316) init();
   Gi_488 = f0_8();
   Gi_492 = f0_21();
   Gi_496 = f0_28();
   Gi_500 = f0_24();
   Gi_504 = f0_7();
   RefreshRates();
   int Li_44 = TimeCurrent();
   double Ld_48 = 0;
   double Ld_56 = 0;
   for (Gi_380 = 0; Gi_380 < OrdersTotal(); Gi_380++) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol() && OrderType() == OP_BUY && OrderMagicNumber() == MagicNumber) {
         Ld_48 += OrderProfit() + OrderSwap() + OrderCommission();
         Ld_72 = (Bid - OrderOpenPrice()) / Gd_268;
         Li_64++;
      }
   }
   for (Gi_380 = 0; Gi_380 < OrdersTotal(); Gi_380++) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol() && OrderType() == OP_SELL && OrderMagicNumber() == MagicNumber) {
         Ld_56 += OrderProfit() + OrderSwap() + OrderCommission();
         Ld_80 = (OrderOpenPrice() - Ask) / Gd_268;
         Li_68++;
      }
   }
   Gd_480 = AccountBalance() - f0_14(4);
   Gd_472 = TargetPercent_PerDay / 100.0 * Gd_480;
   Gd_464 = TargetPercent_PerTrade / 100.0 * AccountBalance();
   bool Li_88 = FALSE;
   if (Ld_48 + Ld_56 + f0_14(4) >= Gd_472) Li_88 = TRUE;
   Gs_416 = TimeToStr(TimeCurrent(), TIME_DATE) + " " + Start1;
   Gs_432 = TimeToStr(TimeCurrent(), TIME_DATE) + " " + End1;
   Gs_440 = TimeToStr(TimeCurrent(), TIME_DATE) + " " + Start2;
   Gs_448 = TimeToStr(TimeCurrent(), TIME_DATE) + " " + End2;
   bool Li_92 = FALSE;
   if (TimeCurrent() >= StrToTime(Gs_416) && TimeCurrent() < StrToTime(Gs_432) || TimeCurrent() >= StrToTime(Gs_440) && TimeCurrent() < StrToTime(Gs_448)) Li_92 = TRUE;
   bool Li_96 = FALSE;
   bool Li_100 = FALSE;
   if ((!EA_OFF_AfterClear) && Li_92 && (!Li_88) && DayOfWeek() >= 1 && DayOfWeek() <= 5) {
      if ((!Gi_488) && (!Gi_496)) Li_96 = TRUE;
      if ((!Gi_492) && (!Gi_500)) Li_100 = TRUE;
   }
   int Li_104 = MarketInfo(Symbol(), MODE_LOTSIZE) / 10000.0;
   if (Use_Compound) Ld_108 = AccountFreeMargin() / Li_104 / Ketahanan;
   else Ld_108 = Manual_LotSize;
   double Ld_116 = f0_1(Ld_108);
   string Ls_124 = "1";
   string Ls_132 = "1";
   if (Li_96) {
      if (TakeProfit_in_Pips > 0) Ld_24 = NormalizeDouble(Ask + TakeProfit_in_Pips * Gd_268, Digits);
      else Ld_24 = 0;
      if (Gi_256 > 0) Ld_16 = NormalizeDouble(Ask - Gi_256 * Gd_268, Digits);
      else Ld_16 = 0;
      Li_12 = f0_4(OP_BUY, Ls_124, Ld_116, Ask, Ld_16, Ld_24, MagicNumber, Green);
   }
   if (Li_100) {
      if (TakeProfit_in_Pips > 0) Ld_24 = NormalizeDouble(Bid - TakeProfit_in_Pips * Gd_268, Digits);
      else Ld_24 = 0;
      if (Gi_256 > 0) Ld_16 = NormalizeDouble(Bid + Gi_256 * Gd_268, Digits);
      else Ld_16 = 0;
      Li_12 = f0_4(OP_SELL, Ls_132, Ld_116, Bid, Ld_16, Ld_24, MagicNumber, Gold);
   }
   if (!UsePyramiding) {
      if (!UsePipStepWithCandle) {
         if (Gi_488) f0_12();
         if (Gi_492) f0_18();
      }
      if (UsePipStepWithCandle) {
         if (Gi_488) f0_17();
         if (Gi_492) f0_23();
      }
   }
   if (UsePyramiding) {
      if (!UsePipStepWithCandle) {
         if (Gi_488 && Ld_48 < 0.0) f0_25();
         if (Gi_492 && Ld_56 < 0.0) f0_3();
      }
      if (UsePipStepWithCandle) {
         if (Gi_488 && Ld_48 < 0.0) f0_6();
         if (Gi_492 && Ld_56 < 0.0) f0_16();
      }
   }
   if (Gi_504 && Li_88) {
      f0_26();
      Print(Symbol(), " || --------------------------------> Jam Kena Target (Broker Time) : ", TimeToStr(TimeCurrent()), ":", TimeSeconds(TimeCurrent()), "  : ", DoubleToStr(Ld_48 +
         Ld_56 + f0_14(4), 2), " $");
   }
   if (!Accumulative_BuySell_Profit) {
      if (!UsePyramiding) {
         if (Li_64 > 1 && Ld_48 >= Gd_464) {
            f0_0();
            Print(Symbol(), " ||------------------------------> Kena Target PerTrade BUY : ", DoubleToStr(Ld_48, 2), " $");
         }
         if (Li_68 > 1 && Ld_56 >= Gd_464) {
            f0_13();
            Print(Symbol(), " ||------------------------------> Kena Target PerTrade SELL : ", DoubleToStr(Ld_56, 2), " $");
         }
      }
      if (UsePyramiding) {
         if (Li_64 > 1 && Ld_48 >= Gd_464) {
            f0_10();
            Print(Symbol(), " ||------------------------------> Kena Target PerTrade BUY : ", DoubleToStr(Ld_48, 2), " $");
         }
         if (Li_68 > 1 && Ld_56 >= Gd_464) {
            f0_9();
            Print(Symbol(), " ||------------------------------> Kena Target PerTrade SELL : ", DoubleToStr(Ld_56, 2), " $");
         }
      }
   }
   if (Accumulative_BuySell_Profit) {
      if (Ld_48 + Ld_56 >= Gd_464) {
         f0_26();
         Print(Symbol(), " ||------------------------------> Kena Target PerTrade BUYSELL : ", DoubleToStr(Ld_48 + Ld_56, 2), " $");
      }
   }
   if (Li_88 || (!Li_92)) Li_140 = 16777215;
   else Li_140 = 65280;
   f0_19(1, "-------------------------------------", "", Li_140, 10, 0);
   f0_19(2, "Today\'s Starting Balance", DoubleToStr(Gd_480, 2) + " $", Li_140, 8, 0);
   f0_19(3, "TargetProfit_PerTrade", DoubleToStr(TargetPercent_PerTrade, 2) + " % [ " + DoubleToStr(Gd_464, 2) + " $ ]", Li_140, 8, 0);
   f0_19(4, "TargetProfit_PerDay", DoubleToStr(TargetPercent_PerDay, 2) + " % [ " + DoubleToStr(Gd_472, 2) + " $ ]", Li_140, 8, 0);
   f0_19(6, "Profit Buy in $$$$", DoubleToStr(Ld_48, 2) + " $", Li_140, 8, 0);
   f0_19(7, "Profit Sell in $$$$", DoubleToStr(Ld_56, 2) + " $", Li_140, 8, 0);
   f0_19(9, "TotalBUY", Li_64, Li_140, 8, 0);
   f0_19(10, "TotalSELL", Li_68, Li_140, 8, 0);
   f0_19(11, "Profit ALL in $$$$", DoubleToStr(Ld_48 + Ld_56, 2) + " $", Li_140, 8, 0);
   f0_19(13, "Today\'s Closed Profit", DoubleToStr(f0_14(4), 2) + " $", Li_140, 8, 0);
   f0_19(15, "BALANCE", DoubleToStr(AccountBalance(), 2), Li_140, 12, 0);
   f0_19(16, "EQUITY", DoubleToStr(AccountEquity(), 2), Li_140, 12, 0);
   f0_19(17, "-------------------------------------", "", Li_140, 10, 0);
   if (!IsTesting()) f0_19(18, "Time (Computer)", TimeToStr(TimeLocal()) + ":" + TimeSeconds(TimeLocal()), Li_140, 8, 0);
   f0_19(19, "Time (Broker)", TimeToStr(TimeCurrent()) + ":" + TimeSeconds(TimeCurrent()), Li_140, 8, 0);
   f0_19(20, "Time Filter", Start1 + " - " + End1 + " & " + Start2 + " - " + End2, Li_140, 8, 0);
   f0_2();
   f0_11();
   f0_15();
   if (!EA_OFF_AfterClear) f0_19(0, "EA ON / OFF", "[ON]", Li_140, 8, 1);
   if (EA_OFF_AfterClear) f0_19(0, "EA ON / OFF", "[OFF] Setelah menyelesaikan Orders (jika ada)", Li_140, 8, 1);
   double Ld_144 = NormalizeDouble(MarketInfo(Symbol(), MODE_SPREAD), 0);
   f0_19(1, "CurrentSpread", DoubleToStr(Ld_144, 0), Li_140, 8, 1);
   if (Use_Compound) f0_19(2, "Gunakan Ketahanan", DoubleToStr(Ketahanan, 0), Li_140, 8, 1);
   else f0_19(2, "Gunakan Ketahanan", "FALSE", Li_140, 8, 1);
   f0_19(3, "LotSize", DoubleToStr(Ld_116, 2), Li_140, 8, 1);
   f0_19(4, "PipStep", DoubleToStr(f0_5(), 0), Li_140, 8, 1);
   f0_19(5, "Multiply", DoubleToStr(Multiply, 1), Li_140, 8, 1);
   f0_19(6, "MaxLevels", DoubleToStr(MaxLevels, 0), Li_140, 8, 1);
   if (UsePipStepWithCandle) f0_19(7, "UsePipStepWithCandle", "TRUE", Li_140, 8, 1);
   else f0_19(7, "UsePipStepWithCandle", "FALSE", Li_140, 8, 1);
   if (UsePyramiding) f0_19(8, "UsePyramiding", "TRUE", Li_140, 8, 1);
   else f0_19(8, "UsePyramiding", "FALSE", Li_140, 8, 1);
   if (Accumulative_BuySell_Profit) f0_19(9, "Accumulative_BuySell_Profit", "TRUE", Li_140, 8, 1);
   else f0_19(9, "Accumulative_BuySell_Profit", "FALSE", Li_140, 8, 1);
   f0_19(10, "HighestEquity | | HighestLot", DoubleToStr(Gd_276, 2) + " | | " + DoubleToStr(Gd_300, 2) + "", Li_140, 8, 1);
   f0_19(11, "MaxFloating | |  MaxDD %", DoubleToStr(Gd_292, 2) + " | | " + DoubleToStr(Gd_284, 2), Li_140, 8, 1);
   if (!Li_92) f0_20(12, "________TIME FILTER IS ON,,,,,,,,,,, EA OFF", 65280, 11, 1);
   else f0_20(12, " ", 65280, 10, 1);
   if (Li_88) {
      f0_20(13, "________HITTING DAILY TARGET, EA OFF", 65280, 10, 1);
      f0_19(15, "Today\'s Starting Balance", DoubleToStr(Gd_480, 2) + " $", 65280, 10, 1);
      f0_19(16, "Today\'s Target", DoubleToStr(TargetPercent_PerDay, 2) + " % [ " + DoubleToStr(Gd_472, 2) + " $ ]", 65280, 10, 1);
      f0_19(17, "Today\'s Closed Profit", DoubleToStr(f0_14(4), 2) + " $", 65280, 10, 1);
      f0_19(18, "Hitting Target at", f0_22(1), 65280, 10, 1);
   }
   return (0);
}

// 218CA041B505D633A10322175B0AEDC1
int f0_4(int Ai_0, string As_4, double Ad_12, double Ad_20, double Ad_28, double Ad_36, int Ai_44, color Ai_48) {
   int Li_56;
   bool Li_60;
   int Li_64;
   string Ls_68;
   int Li_52 = 0;
   if (!BrokerIsECN) Li_56 = OrderSend(Symbol(), Ai_0, Ad_12, Ad_20, Gi_264, Ad_28, Ad_36, As_4, Ai_44, Li_52, Ai_48);
   if (BrokerIsECN) {
      Li_56 = OrderSend(Symbol(), Ai_0, Ad_12, Ad_20, Gi_264, 0, 0, As_4, Ai_44, Li_52, Ai_48);
      if (Li_56 > 0) {
         if (Ad_36 > 0.0 && Ad_28 > 0.0) {
            while (IsTradeContextBusy()) Sleep(100);
            Li_60 = OrderModify(Li_56, OrderOpenPrice(), Ad_28, Ad_36, OrderExpiration(), CLR_NONE);
            if (!Li_60) {
               Li_64 = GetLastError();
               Print(Symbol(), " ||=========================> ECN SL/TP  order modify failed with error(", Li_64, "): ", ErrorDescription(Li_64));
            }
         }
         if (Ad_36 != 0.0 && Ad_28 == 0.0) {
            while (IsTradeContextBusy()) Sleep(100);
            Li_60 = OrderModify(Li_56, OrderOpenPrice(), OrderStopLoss(), Ad_36, OrderExpiration(), CLR_NONE);
            if (!Li_60) {
               Li_64 = GetLastError();
               Print(Symbol(), " ||=========================> ECN TP  order modify failed with error(", Li_64, "): ", ErrorDescription(Li_64));
            }
         }
         if (Ad_36 == 0.0 && Ad_28 != 0.0) {
            while (IsTradeContextBusy()) Sleep(100);
            Li_60 = OrderModify(Li_56, OrderOpenPrice(), Ad_28, OrderTakeProfit(), OrderExpiration(), CLR_NONE);
            if (!Li_60) {
               Li_64 = GetLastError();
               Print(Symbol(), " ||=========================> ECN SL  order modify failed with error(", Li_64, "): ", ErrorDescription(Li_64));
            }
         }
      }
   }
   if (Li_56 < 0) {
      if (Ai_0 == OP_BUY) Ls_68 = "OP_BUY 1";
      if (Ai_0 == OP_SELL) Ls_68 = "OP_SELL 1";
      Li_64 = GetLastError();
      Print(Symbol(), " ||=========================> ", Ls_68, " order send error(", Li_64, "): ", ErrorDescription(Li_64));
      return (0);
   }
   return (1);
}

// 48AF1614E381F59F0E79A2ED18CCF233
int f0_7() {
   Gi_344 = -1;
   if (OrdersTotal() == 0) return (0);
   for (int Li_0 = OrdersTotal() - 1; Li_0 >= 0; Li_0--) {
      if (OrderSelect(Li_0, SELECT_BY_POS)) {
         if (OrderSymbol() == Symbol()) {
            if (OrderMagicNumber() == MagicNumber || OrderMagicNumber() == MagicNumber) {
               Gi_344 = OrderTicket();
               return (1);
            }
         }
      }
   }
   return (0);
}

// 4AE17D1D17CF98314072F88BF6794957
int f0_8() {
   Gi_344 = -1;
   if (OrdersTotal() == 0) return (0);
   for (int Li_0 = OrdersTotal() - 1; Li_0 >= 0; Li_0--) {
      if (OrderSelect(Li_0, SELECT_BY_POS)) {
         if (OrderSymbol() == Symbol() && OrderType() == OP_BUY && OrderMagicNumber() == MagicNumber) {
            Gi_344 = OrderTicket();
            return (1);
         }
      }
   }
   return (0);
}

// A9B14762F3A74A0445BBBD6F9F823967
int f0_21() {
   Gi_344 = -1;
   if (OrdersTotal() == 0) return (0);
   for (int Li_0 = OrdersTotal() - 1; Li_0 >= 0; Li_0--) {
      if (OrderSelect(Li_0, SELECT_BY_POS)) {
         if (OrderSymbol() == Symbol() && OrderType() == OP_SELL && OrderMagicNumber() == MagicNumber) {
            Gi_344 = OrderTicket();
            return (1);
         }
      }
   }
   return (0);
}

// D86264E8220D83DA3BAB8F8D989FA28C
int f0_28() {
   Gi_344 = -1;
   if (OrdersTotal() == 0) return (0);
   for (int Li_0 = OrdersTotal() - 1; Li_0 >= 0; Li_0--) {
      if (OrderSelect(Li_0, SELECT_BY_POS)) {
         if (OrderSymbol() == Symbol() && OrderType() == OP_BUYLIMIT && OrderMagicNumber() == MagicNumber) {
            Gi_344 = OrderTicket();
            return (1);
         }
      }
   }
   return (0);
}

// C20B416573C8807EEB21DA1BEE4CFAD8
int f0_24() {
   Gi_344 = -1;
   if (OrdersTotal() == 0) return (0);
   for (int Li_0 = OrdersTotal() - 1; Li_0 >= 0; Li_0--) {
      if (OrderSelect(Li_0, SELECT_BY_POS)) {
         if (OrderSymbol() == Symbol() && OrderType() == OP_SELLLIMIT && OrderMagicNumber() == MagicNumber) {
            Gi_344 = OrderTicket();
            return (1);
         }
      }
   }
   return (0);
}

// 0B7AB66B37CD397DA9C847431BBBB72F
double f0_1(double Ad_0) {
   double Ld_8 = MarketInfo(Symbol(), MODE_MAXLOT);
   double Ld_16 = MarketInfo(Symbol(), MODE_MINLOT);
   double Ld_24 = MarketInfo(Symbol(), MODE_LOTSTEP);
   double Ld_32 = Ld_24 * NormalizeDouble(Ad_0 / Ld_24, 0);
   Ld_32 = MathMax(MathMin(Ld_8, Ld_32), Ld_16);
   return (Ld_32);
}

// C5A7E99141EEEFCB0510E8BEB7152151
int f0_26() {
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_BUY || OrderType() == OP_SELL) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_BUY || OrderType() == OP_SELL) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() != OP_BUY && OrderType() != OP_SELL) OrderDelete(OrderTicket());
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() != OP_BUY && OrderType() != OP_SELL) OrderDelete(OrderTicket());
      }
   }
   return (0);
}

// 0AC38DED06A18C8F910057B418986349
int f0_0() {
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_BUY) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_BUY) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   return (0);
}

// 6B2DAB81DA1AB5766348C361A45190CF
int f0_13() {
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_SELL) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_SELL) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   return (0);
}

// 5A22CB8C696F50CA5DA6544E65B295B6
int f0_10() {
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_BUY) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_BUY) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_SELL && OrderProfit() > 0.0) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_SELL && OrderProfit() > 0.0) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   return (0);
}

// 528CFD26BCE95AFF200D671A2E195620
int f0_9() {
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_SELL) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_SELL) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_BUY && OrderProfit() > 0.0) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   for (Gi_380 = OrdersTotal(); Gi_380 >= 0; Gi_380--) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
            if (OrderType() == OP_BUY && OrderProfit() > 0.0) OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 5, CLR_NONE);
      }
   }
   return (0);
}

// 96F19B1C040861D9445A3D533595F984
void f0_17() {
   int Li_12;
   double Ld_20;
   double Ld_28;
   int Li_36;
   double Ld_40;
   double Ld_60;
   int Li_68;
   int Li_0 = 0;
   int Li_4 = 0;
   int Li_8 = 0;
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_20 = OrderOpenPrice();
            Ld_28 = OrderLots();
            Li_36 = OrderOpenTime();
            Gs_384 = OrderComment();
            Li_12 = OrderMagicNumber();
            Li_4++;
         }
      }
   }
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_40 += OrderProfit();
            Li_8++;
         }
      }
   }
   string Ls_48 = Gs_104;
   int Li_56 = (Ld_20 - Close[1]) / Gd_268;
   if ((!Accumulative_BuySell_Profit) && Li_4 > 0 && Li_36 < Time[0] && Li_56 >= f0_5() && Li_4 < MaxLevels) {
      ObjectCreate("textpo1" + Time[0], OBJ_TEXT, 0, Time[0] - 60 * (1 * Period()), Low[1] - 5.0 * Gd_268);
      ObjectSetText("textpo1" + Time[0], "" + Li_56 + "p", 7, "Arial", Red);
      Ld_60 = Ask;
      if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_60 + TakeProfit_in_Pips * Gd_268, Digits);
      else Gd_392 = 0;
      if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_60 - Gi_256 * Gd_268, Digits);
      else Gd_400 = 0;
      Gi_372 = f0_4(OP_BUY, Ls_48, f0_1(Multiply * Ld_28), Ld_60, Gd_400, Gd_392, Li_12, Blue);
      for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
         OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
         if (OrderSymbol() == Symbol())
            if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) Li_68++;
      }
      if (Li_8 < Li_68 && Ld_40 > 0.0) f0_13();
   } else {
      if (Accumulative_BuySell_Profit && Li_4 > 0 && Li_8 <= Li_4 && Li_36 < Time[0] && Li_56 >= f0_5() && Li_4 < MaxLevels) {
         ObjectCreate("textpo1" + Time[0], OBJ_TEXT, 0, Time[0] - 60 * (1 * Period()), Low[1] - 5.0 * Gd_268);
         ObjectSetText("textpo1" + Time[0], "" + Li_56 + "p", 7, "Arial", Red);
         Ld_60 = Ask;
         if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_60 + TakeProfit_in_Pips * Gd_268, Digits);
         else Gd_392 = 0;
         if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_60 - Gi_256 * Gd_268, Digits);
         else Gd_400 = 0;
         Gi_372 = f0_4(OP_BUY, Ls_48, f0_1(Multiply * Ld_28), Ld_60, Gd_400, Gd_392, Li_12, Blue);
         for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
            OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
            if (OrderSymbol() == Symbol())
               if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) Li_68++;
         }
         if (Li_8 < Li_68 && Ld_40 > 0.0) f0_13();
      }
   }
}

// ACF9DE775DBBEE1B10B1A428ABB1E0B0
void f0_23() {
   int Li_16;
   double Ld_20;
   int Li_28;
   double Ld_32;
   double Ld_40;
   double Ld_48;
   double Ld_68;
   int Li_76;
   int Li_0 = 0;
   int Li_4 = 0;
   int Li_8 = 0;
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_20 = OrderOpenPrice();
            Li_28 = OrderOpenTime();
            Ld_32 = OrderLots();
            Ld_40 = OrderTakeProfit();
            Gs_384 = OrderComment();
            Li_16 = OrderMagicNumber();
            Li_8++;
         }
      }
   }
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_48 += OrderProfit();
            Li_4++;
         }
      }
   }
   string Ls_56 = Gs_104;
   int Li_64 = (Close[1] - Ld_20) / Gd_268;
   if ((!Accumulative_BuySell_Profit) && Li_8 > 0 && Li_28 < Time[0] && Li_64 >= f0_5() && Li_8 < MaxLevels) {
      ObjectCreate("textpo2" + Time[0], OBJ_TEXT, 0, Time[0] - 60 * (1 * Period()), High[1] + 5.0 * Gd_268);
      ObjectSetText("textpo2" + Time[0], "" + Li_64 + "p", 7, "Arial", Lime);
      Ld_68 = Bid;
      if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_68 - TakeProfit_in_Pips * Gd_268, Digits);
      else Gd_392 = 0;
      if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_68 + Gi_256 * Gd_268, Digits);
      else Gd_400 = 0;
      Gi_372 = f0_4(OP_SELL, Ls_56, f0_1(Multiply * Ld_32), Ld_68, Gd_400, Gd_392, Li_16, Red);
      for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
         OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
         if (OrderSymbol() == Symbol())
            if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) Li_76++;
      }
      if (Li_4 < Li_76 && Ld_48 > 0.0) f0_0();
   } else {
      if (Accumulative_BuySell_Profit && Li_8 > 0 && Li_4 <= Li_8 && Li_28 < Time[0] && Li_64 >= f0_5() && Li_8 < MaxLevels) {
         ObjectCreate("textpo2" + Time[0], OBJ_TEXT, 0, Time[0] - 60 * (1 * Period()), High[1] + 5.0 * Gd_268);
         ObjectSetText("textpo2" + Time[0], "" + Li_64 + "p", 7, "Arial", Lime);
         Ld_68 = Bid;
         if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_68 - TakeProfit_in_Pips * Gd_268, Digits);
         else Gd_392 = 0;
         if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_68 + Gi_256 * Gd_268, Digits);
         else Gd_400 = 0;
         Gi_372 = f0_4(OP_SELL, Ls_56, f0_1(Multiply * Ld_32), Ld_68, Gd_400, Gd_392, Li_16, Red);
         for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
            OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
            if (OrderSymbol() == Symbol())
               if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) Li_76++;
         }
         if (Li_4 < Li_76 && Ld_48 > 0.0) f0_0();
      }
   }
}

// 66A5D2A1AFF2DCEE83A56D5D8D064ACA
void f0_12() {
   int Li_12;
   double Ld_20;
   double Ld_28;
   int Li_36;
   double Ld_40;
   double Ld_60;
   int Li_68;
   int Li_0 = 0;
   int Li_4 = 0;
   int Li_8 = 0;
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_20 = OrderOpenPrice();
            Ld_28 = OrderLots();
            Li_36 = OrderOpenTime();
            Gs_384 = OrderComment();
            Li_12 = OrderMagicNumber();
            Li_4++;
         }
      }
   }
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_40 += OrderProfit();
            Li_8++;
         }
      }
   }
   string Ls_48 = Gs_104;
   int Li_56 = (Ld_20 - Ask) / Gd_268;
   if ((!Accumulative_BuySell_Profit) && Li_4 > 0 && Li_56 >= f0_5() && Li_4 < MaxLevels) {
      Ld_60 = Ask;
      if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_60 + TakeProfit_in_Pips * Gd_268, Digits);
      else Gd_392 = 0;
      if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_60 - Gi_256 * Gd_268, Digits);
      else Gd_400 = 0;
      Gi_372 = f0_4(OP_BUY, Ls_48, f0_1(Multiply * Ld_28), Ld_60, Gd_400, Gd_392, Li_12, Blue);
      for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
         OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
         if (OrderSymbol() == Symbol())
            if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) Li_68++;
      }
      if (Li_8 < Li_68 && Ld_40 > 0.0) f0_13();
   } else {
      if (Accumulative_BuySell_Profit && Li_4 > 0 && Li_8 <= Li_4 && Li_56 >= f0_5() && Li_4 < MaxLevels) {
         Ld_60 = Ask;
         if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_60 + TakeProfit_in_Pips * Gd_268, Digits);
         else Gd_392 = 0;
         if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_60 - Gi_256 * Gd_268, Digits);
         else Gd_400 = 0;
         Gi_372 = f0_4(OP_BUY, Ls_48, f0_1(Multiply * Ld_28), Ld_60, Gd_400, Gd_392, Li_12, Blue);
         for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
            OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
            if (OrderSymbol() == Symbol())
               if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) Li_68++;
         }
         if (Li_8 < Li_68 && Ld_40 > 0.0) f0_13();
      }
   }
}

// 9C801D1B7DC3BAE4DD8448BDFAAB5B07
void f0_18() {
   int Li_16;
   double Ld_20;
   int Li_28;
   double Ld_32;
   double Ld_40;
   double Ld_48;
   double Ld_68;
   int Li_76;
   int Li_0 = 0;
   int Li_4 = 0;
   int Li_8 = 0;
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_20 = OrderOpenPrice();
            Li_28 = OrderOpenTime();
            Ld_32 = OrderLots();
            Ld_40 = OrderTakeProfit();
            Gs_384 = OrderComment();
            Li_16 = OrderMagicNumber();
            Li_8++;
         }
      }
   }
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_48 += OrderProfit();
            Li_4++;
         }
      }
   }
   string Ls_56 = Gs_104;
   int Li_64 = (Bid - Ld_20) / Gd_268;
   if ((!Accumulative_BuySell_Profit) && Li_8 > 0 && Li_64 >= f0_5() && Li_8 < MaxLevels) {
      Ld_68 = Bid;
      if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_68 - TakeProfit_in_Pips * Gd_268, Digits);
      else Gd_392 = 0;
      if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_68 + Gi_256 * Gd_268, Digits);
      else Gd_400 = 0;
      Gi_372 = f0_4(OP_SELL, Ls_56, f0_1(Multiply * Ld_32), Ld_68, Gd_400, Gd_392, Li_16, Red);
      for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
         OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
         if (OrderSymbol() == Symbol())
            if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) Li_76++;
      }
      if (Li_4 < Li_76 && Ld_48 > 0.0) f0_0();
   } else {
      if (Accumulative_BuySell_Profit && Li_8 > 0 && Li_4 <= Li_8 && Li_64 >= f0_5() && Li_8 < MaxLevels) {
         Ld_68 = Bid;
         if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_68 - TakeProfit_in_Pips * Gd_268, Digits);
         else Gd_392 = 0;
         if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_68 + Gi_256 * Gd_268, Digits);
         else Gd_400 = 0;
         Gi_372 = f0_4(OP_SELL, Ls_56, f0_1(Multiply * Ld_32), Ld_68, Gd_400, Gd_392, Li_16, Red);
         for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
            OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
            if (OrderSymbol() == Symbol())
               if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) Li_76++;
         }
         if (Li_4 < Li_76 && Ld_48 > 0.0) f0_0();
      }
   }
}

// C4C8D914648DD5265FA8164195C9CF65
void f0_25() {
   int Li_12;
   double Ld_20;
   double Ld_28;
   double Ld_36;
   int Li_44;
   double Ld_48;
   double Ld_56;
   double Ld_84;
   int Li_0 = 0;
   int Li_4 = 0;
   int Li_8 = 0;
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_20 += OrderProfit();
            Ld_28 = OrderOpenPrice();
            Ld_36 = OrderLots();
            Li_44 = OrderOpenTime();
            Gs_384 = OrderComment();
            Li_12 = OrderMagicNumber();
            Li_4++;
         }
      }
   }
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderComment() == "1" && OrderMagicNumber() == MagicNumber) {
            Ld_48 = OrderProfit();
            Ld_56 = OrderLots();
            Li_8++;
         }
      }
   }
   string Ls_72 = Gs_104;
   int Li_80 = (Ld_28 - Ask) / Gd_268;
   if (Li_4 > 0 && Ld_20 < 0.0 && Li_80 >= f0_5() && Li_4 < MaxLevels) {
      Ld_84 = Ask;
      if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_84 + TakeProfit_in_Pips * Gd_268, Digits);
      else Gd_392 = 0;
      if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_84 - Gi_256 * Gd_268, Digits);
      else Gd_400 = 0;
      Gi_372 = f0_4(OP_BUY, Ls_72, f0_1(Multiply * Ld_36), Ld_84, Gd_400, Gd_392, Li_12, Blue);
      if (Li_8 > 0 && Ld_48 > 0.0) Gi_372 = f0_4(OP_SELL, Ls_72, f0_1(Ld_56), Bid, 0, 0, Li_12, Red);
   }
}

// 1F37A621B62F7C8EBBAD4BFA0316B1A6
void f0_3() {
   int Li_16;
   double Ld_20;
   double Ld_28;
   int Li_36;
   double Ld_40;
   double Ld_48;
   double Ld_56;
   double Ld_64;
   double Ld_92;
   int Li_0 = 0;
   int Li_4 = 0;
   int Li_8 = 0;
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_20 += OrderProfit();
            Ld_28 = OrderOpenPrice();
            Li_36 = OrderOpenTime();
            Ld_40 = OrderLots();
            Ld_48 = OrderTakeProfit();
            Gs_384 = OrderComment();
            Li_16 = OrderMagicNumber();
            Li_8++;
         }
      }
   }
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderComment() == "1" && OrderMagicNumber() == MagicNumber) {
            Ld_56 = OrderProfit();
            Ld_64 = OrderLots();
            Li_4++;
         }
      }
   }
   string Ls_80 = Gs_104;
   int Li_88 = (Bid - Ld_28) / Gd_268;
   if (Li_8 > 0 && Ld_20 < 0.0 && Li_88 >= f0_5() && Li_8 < MaxLevels) {
      Ld_92 = Bid;
      if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_92 - TakeProfit_in_Pips * Gd_268, Digits);
      else Gd_392 = 0;
      if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_92 + Gi_256 * Gd_268, Digits);
      else Gd_400 = 0;
      Gi_372 = f0_4(OP_SELL, Ls_80, f0_1(Multiply * Ld_40), Ld_92, Gd_400, Gd_392, Li_16, Red);
      if (Li_4 > 0 && Ld_56 > 0.0) Gi_372 = f0_4(OP_BUY, Ls_80, f0_1(Ld_64), Ask, 0, 0, Li_16, Blue);
   }
}

// 41FC04D93203AFEA65A319E603C1316B
void f0_6() {
   int Li_12;
   double Ld_20;
   double Ld_28;
   double Ld_36;
   int Li_44;
   double Ld_48;
   double Ld_56;
   double Ld_84;
   int Li_0 = 0;
   int Li_4 = 0;
   int Li_8 = 0;
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_20 += OrderProfit();
            Ld_28 = OrderOpenPrice();
            Ld_36 = OrderLots();
            Li_44 = OrderOpenTime();
            Gs_384 = OrderComment();
            Li_12 = OrderMagicNumber();
            Li_4++;
         }
      }
   }
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderComment() == "1" && OrderMagicNumber() == MagicNumber) {
            Ld_48 = OrderProfit();
            Ld_56 = OrderLots();
            Li_8++;
         }
      }
   }
   string Ls_72 = Gs_104;
   int Li_80 = (Ld_28 - Close[1]) / Gd_268;
   if (Li_4 > 0 && Ld_20 < 0.0 && Li_44 < Time[0] && Li_80 >= f0_5() && Li_4 < MaxLevels) {
      ObjectCreate("textpo1" + Time[0], OBJ_TEXT, 0, Time[0] - 60 * (1 * Period()), Low[1] - 5.0 * Gd_268);
      ObjectSetText("textpo1" + Time[0], "" + Li_80 + "p", 7, "Arial", Red);
      Ld_84 = Ask;
      if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_84 + TakeProfit_in_Pips * Gd_268, Digits);
      else Gd_392 = 0;
      if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_84 - Gi_256 * Gd_268, Digits);
      else Gd_400 = 0;
      Gi_372 = f0_4(OP_BUY, Ls_72, f0_1(Multiply * Ld_36), Ld_84, Gd_400, Gd_392, Li_12, Blue);
      if (Li_8 > 0 && Ld_48 > 0.0) Gi_372 = f0_4(OP_SELL, Ls_72, f0_1(Ld_56), Bid, 0, 0, Li_12, Red);
   }
}

// 967C193A01E097471B63554F6E3AE724
void f0_16() {
   int Li_16;
   double Ld_20;
   double Ld_28;
   int Li_36;
   double Ld_40;
   double Ld_48;
   double Ld_56;
   double Ld_64;
   double Ld_92;
   int Li_0 = 0;
   int Li_4 = 0;
   int Li_8 = 0;
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_SELL && OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            Ld_20 += OrderProfit();
            Ld_28 = OrderOpenPrice();
            Li_36 = OrderOpenTime();
            Ld_40 = OrderLots();
            Ld_48 = OrderTakeProfit();
            Gs_384 = OrderComment();
            Li_16 = OrderMagicNumber();
            Li_8++;
         }
      }
   }
   for (Li_0 = 0; Li_0 < OrdersTotal(); Li_0++) {
      OrderSelect(Li_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderType() == OP_BUY && OrderSymbol() == Symbol() && OrderComment() == "1" && OrderMagicNumber() == MagicNumber) {
            Ld_56 = OrderProfit();
            Ld_64 = OrderLots();
            Li_4++;
         }
      }
   }
   string Ls_80 = Gs_104;
   int Li_88 = (Close[1] - Ld_28) / Gd_268;
   if (Li_8 > 0 && Ld_20 < 0.0 && Li_36 < Time[0] && Li_88 >= f0_5() && Li_8 < MaxLevels) {
      ObjectCreate("textpo2" + Time[0], OBJ_TEXT, 0, Time[0] - 60 * (1 * Period()), High[1] + 5.0 * Gd_268);
      ObjectSetText("textpo2" + Time[0], "" + Li_88 + "p", 7, "Arial", Lime);
      Ld_92 = Bid;
      if (TakeProfit_in_Pips > 0) Gd_392 = NormalizeDouble(Ld_92 - TakeProfit_in_Pips * Gd_268, Digits);
      else Gd_392 = 0;
      if (Gi_256 > 0) Gd_400 = NormalizeDouble(Ld_92 + Gi_256 * Gd_268, Digits);
      else Gd_400 = 0;
      Gi_372 = f0_4(OP_SELL, Ls_80, f0_1(Multiply * Ld_40), Ld_92, Gd_400, Gd_392, Li_16, Red);
      if (Li_4 > 0 && Ld_56 > 0.0) Gi_372 = f0_4(OP_BUY, Ls_80, f0_1(Ld_64), Ask, 0, 0, Li_16, Blue);
   }
}

// 9C9F8609B24EA3BB2620BA7711CB1530
void f0_19(int Ai_0, string As_4, string As_12, int Ai_20, int Ai_24, int Ai_28) {
   int Li_32;
   int Li_36;
   switch (Ai_0) {
   case 0:
      Li_32 = 5;
      Li_36 = 15;
      break;
   case 1:
      Li_32 = 5;
      Li_36 = 30;
      break;
   case 2:
      Li_32 = 5;
      Li_36 = 45;
      break;
   case 3:
      Li_32 = 5;
      Li_36 = 60;
      break;
   case 4:
      Li_32 = 5;
      Li_36 = 75;
      break;
   case 5:
      Li_32 = 5;
      Li_36 = 90;
      break;
   case 6:
      Li_32 = 5;
      Li_36 = 105;
      break;
   case 7:
      Li_32 = 5;
      Li_36 = 120;
      break;
   case 8:
      Li_32 = 5;
      Li_36 = 135;
      break;
   case 9:
      Li_32 = 5;
      Li_36 = 150;
      break;
   case 10:
      Li_32 = 5;
      Li_36 = 165;
      break;
   case 11:
      Li_32 = 5;
      Li_36 = 180;
      break;
   case 12:
      Li_32 = 5;
      Li_36 = 195;
      break;
   case 13:
      Li_32 = 5;
      Li_36 = 210;
      break;
   case 14:
      Li_32 = 5;
      Li_36 = 225;
      break;
   case 15:
      Li_32 = 5;
      Li_36 = 240;
      break;
   case 16:
      Li_32 = 5;
      Li_36 = 255;
      break;
   case 17:
      Li_32 = 5;
      Li_36 = 270;
      break;
   case 18:
      Li_32 = 5;
      Li_36 = 285;
      break;
   case 19:
      Li_32 = 5;
      Li_36 = 300;
      break;
   case 20:
      Li_32 = 5;
      Li_36 = 315;
      break;
   case 21:
      Li_32 = 5;
      Li_36 = 330;
   }
   f0_27("baris0" + Ai_0 + Ai_28, As_4, Ai_24, Li_32, Li_36, Ai_20, Ai_28);
   f0_27("baris0_" + Ai_0 + Ai_28, ":", Ai_24, Li_32 + 150, Li_36, Ai_20, Ai_28);
   f0_27("baris0-" + Ai_0 + Ai_28, As_12, Ai_24, Li_32 + 160, Li_36, Ai_20, Ai_28);
}

// A94ED932EC148901006C7E6AF37F79BE
void f0_20(int Ai_0, string As_4, int Ai_12, int Ai_16, int Ai_20) {
   int Li_24;
   int Li_28;
   switch (Ai_0) {
   case 999:
      Li_24 = 5;
      Li_28 = 1;
      break;
   case 0:
      Li_24 = 5;
      Li_28 = 15;
      break;
   case 1:
      Li_24 = 5;
      Li_28 = 30;
      break;
   case 2:
      Li_24 = 5;
      Li_28 = 45;
      break;
   case 3:
      Li_24 = 5;
      Li_28 = 60;
      break;
   case 4:
      Li_24 = 5;
      Li_28 = 75;
      break;
   case 5:
      Li_24 = 5;
      Li_28 = 90;
      break;
   case 6:
      Li_24 = 5;
      Li_28 = 105;
      break;
   case 7:
      Li_24 = 5;
      Li_28 = 120;
      break;
   case 8:
      Li_24 = 5;
      Li_28 = 135;
      break;
   case 9:
      Li_24 = 5;
      Li_28 = 150;
      break;
   case 10:
      Li_24 = 5;
      Li_28 = 165;
      break;
   case 11:
      Li_24 = 5;
      Li_28 = 180;
      break;
   case 12:
      Li_24 = 5;
      Li_28 = 195;
      break;
   case 13:
      Li_24 = 5;
      Li_28 = 210;
      break;
   case 14:
      Li_24 = 5;
      Li_28 = 225;
      break;
   case 15:
      Li_24 = 5;
      Li_28 = 240;
      break;
   case 16:
      Li_24 = 5;
      Li_28 = 255;
      break;
   case 17:
      Li_24 = 5;
      Li_28 = 270;
      break;
   case 18:
      Li_24 = 5;
      Li_28 = 285;
      break;
   case 19:
      Li_24 = 5;
      Li_28 = 300;
      break;
   case 20:
      Li_24 = 5;
      Li_28 = 315;
      break;
   case 21:
      Li_24 = 5;
      Li_28 = 330;
   }
   f0_27("baris1" + Ai_0 + Ai_20, As_4, Ai_16, Li_24, Li_28, Ai_12, Ai_20);
}

// D2986AC8CB6BD55892099C1FFD6B1F6F
void f0_27(string As_0, string As_8, int Ai_16, int Ai_20, int Ai_24, color Ai_28, int Ai_32) {
   if (ObjectFind(As_0) < 0) ObjectCreate(As_0, OBJ_LABEL, 0, 0, 0, 0, 0);
   ObjectSet(As_0, OBJPROP_CORNER, Ai_32);
   ObjectSet(As_0, OBJPROP_XDISTANCE, Ai_20);
   ObjectSet(As_0, OBJPROP_YDISTANCE, Ai_24);
   ObjectSetText(As_0, As_8, Ai_16, "Arial", Ai_28);
   string Ls_36 = "1";
}

// 6C84B02B505F08671EA4144D058F31CF
double f0_14(int Ai_0) {
   double Ld_4;
   string Ls_44;
   double Ld_12 = 0;
   double Ld_20 = 0;
   double Ld_28 = 0;
   double Ld_36 = 0;
   for (int Li_52 = 0; Li_52 < OrdersHistoryTotal(); Li_52++) {
      OrderSelect(Li_52, SELECT_BY_POS, MODE_HISTORY);
      if (OrderMagicNumber() == MagicNumber && OrderType() == OP_BUY || OrderType() == OP_SELL) {
         if (TimeDay(OrderCloseTime()) == Day() && TimeMonth(OrderCloseTime()) == Month() && TimeYear(OrderCloseTime()) == Year()) {
            Ld_12 += OrderProfit();
            Ld_20 += OrderCommission();
            Ld_28 += OrderSwap();
            Ld_36 += OrderLots();
            if (Ai_0 == 1) Ld_4 = Ld_12;
            if (Ai_0 == 2) Ld_4 = Ld_20;
            if (Ai_0 == 3) Ld_4 = Ld_28;
            if (Ai_0 == 4) Ld_4 = Ld_12 + Ld_20 + Ld_28;
            if (Ai_0 == 5) Ld_4 = Ld_36;
         }
      }
   }
   return (Ld_4);
}

// AA9C132F3E11674E65191EECD354656E
string f0_22(int Ai_0) {
   string Ls_4;
   string Ls_12;
   for (int Li_20 = 0; Li_20 < OrdersHistoryTotal(); Li_20++) {
      OrderSelect(Li_20, SELECT_BY_POS, MODE_HISTORY);
      if (OrderSymbol() == Symbol()) {
         if (TimeDay(OrderCloseTime()) == Day() && TimeMonth(OrderCloseTime()) == Month() && TimeYear(OrderCloseTime()) == Year()) {
            if (OrderMagicNumber() == MagicNumber) {
               Ls_12 = TimeToStr(OrderCloseTime());
               if (Ai_0 == 1) Ls_4 = Ls_12;
            }
         }
      }
   }
   return (Ls_4);
}

// 36B0739B9501C8203B44EE0A74C1390B
int f0_5() {
   int Li_0;
   Gs_424 = TimeToStr(TimeCurrent(), TIME_DATE) + " 00:00";
   Gs_416 = TimeToStr(TimeCurrent(), TIME_DATE) + " " + Start1;
   Gs_432 = TimeToStr(TimeCurrent(), TIME_DATE) + " " + End1;
   Gs_440 = TimeToStr(TimeCurrent(), TIME_DATE) + " " + Start2;
   Gs_448 = TimeToStr(TimeCurrent(), TIME_DATE) + " " + End2;
   Gs_456 = TimeToStr(TimeCurrent(), TIME_DATE) + " 23:59";
   if (TimeCurrent() >= StrToTime(Gs_424) && TimeCurrent() < StrToTime(Gs_416)) Li_0 = PipStepTime1;
   if (TimeCurrent() >= StrToTime(Gs_416) && TimeCurrent() < StrToTime(Gs_432)) Li_0 = PipStepTime1;
   if (TimeCurrent() >= StrToTime(Gs_432) && TimeCurrent() < StrToTime(Gs_440)) Li_0 = PipStepTime1;
   if (TimeCurrent() >= StrToTime(Gs_440) && TimeCurrent() < StrToTime(Gs_448)) Li_0 = PipStepTime2;
   if (TimeCurrent() >= StrToTime(Gs_448)) Li_0 = PipStepTime2;
   return (Li_0);
}

// 135EF38DFC0007EF306D634BD016A8B6
void f0_2() {
   double Ld_0;
   double Ld_8;
   double Ld_16;
   double Ld_24;
   for (Gi_380 = 0; Gi_380 < OrdersTotal(); Gi_380++) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderMagicNumber() == MagicNumber) Ld_0 += OrderProfit() + OrderSwap() + OrderCommission();
   }
   for (Gi_380 = 0; Gi_380 < OrdersTotal(); Gi_380++) {
      OrderSelect(Gi_380, SELECT_BY_POS, MODE_TRADES);
      if (OrderType() == OP_BUY && OrderMagicNumber() == MagicNumber) Ld_16 = OrderLots();
      if (OrderType() == OP_SELL && OrderMagicNumber() == MagicNumber) Ld_24 = OrderLots();
   }
   if (Ld_0 < Gd_292) Gd_292 = Ld_0;
   if (Ld_16 > Ld_24) Ld_8 = Ld_16;
   else Ld_8 = Ld_24;
   if (Ld_8 >= Gd_300) Gd_300 = Ld_8;
}

// 5C90757751C561FE2C0C140BD8F3ABB1
void f0_11() {
   if (OrdersHistoryTotal() == 0) Gd_276 = AccountBalance();
   if (AccountEquity() >= Gd_276) Gd_276 = AccountEquity();
}

// 8710A66878D42912E9135EE99D30660D
void f0_15() {
   double Ld_0;
   if (OrdersTotal() > 0) {
      Ld_0 = Gd_276 - AccountEquity();
      if (Ld_0 > 0.0 && Gd_276 > 0.0)
         if (100.0 * (Ld_0 / Gd_276) > Gd_284) Gd_284 = 100.0 * (Ld_0 / Gd_276);
   }
}

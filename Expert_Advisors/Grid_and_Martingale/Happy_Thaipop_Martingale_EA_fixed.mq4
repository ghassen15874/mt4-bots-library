
#property copyright ""
#property link      ""

string Gs_76 = "";
extern bool ShowTradeComment = TRUE;
extern double cci_value = 19.0;
double G_ima_96;
double G_ima_104;
extern int EmaSignValue = 19;
extern int EmaMainValue = 30;
extern string ______________ = "";
extern double Lots = 0.03;
extern double MultiLotsFactor = 1.22;
extern double CrimeEnhancement = 1.0;
extern double StepLots = 3.0;
extern double TakeProfit = 10.0;
double Gd_168 = 0.0;
extern bool UseTrailing = FALSE;
extern double TrailStart = 38.0;
extern double TrailStop = 18.0;
extern int MaxOpenOrders = 19;
extern bool SafeEquityStopOut = FALSE;
extern double SafeEquityRisk = 0.5;
extern double Slippage = 3.0;
extern int MagicNumber = 202456789;
extern bool FreezeAfterTP = FALSE;
extern bool Close_All_Orders = FALSE;
extern string TradeComment = "Thaipop";
extern int StartHour = 0;
extern int StartMinute = 0;
extern int StopHour = 0;
extern int StopMinute = 0;
extern int StartingTradeDay = 0;
extern int EndingTradeDay = 7;
extern double BB_DiftPip = 0.01;
double G_ibands_272;
double G_ibands_280;
double Gd_288;
double G_ima_296;
double G_icci_304;
bool Gi_312 = TRUE;
bool Gi_316 = FALSE;
double Gd_320 = 48.0;
double G_pips_328 = 500.0;
double Gd_336 = 0.0;
bool Gi_344 = TRUE;
bool Gi_348 = FALSE;
int Gi_352 = 1;
double G_price_356;
double Gd_364;
double G_price_372;
double G_bid_380;
double G_ask_388;
double Gd_396;
double Gd_404;
double Gd_412;
bool Gi_420;
datetime G_time_424 = 0;
int Gi_428;
int Gi_432 = 0;
double Gd_436;
int G_pos_444 = 0;
int Gi_448;
double Gd_452 = 0.0;
bool Gi_460 = FALSE;
bool Gi_464 = FALSE;
bool Gi_468 = FALSE;
int Gi_472;
bool Gi_476 = FALSE;
int G_datetime_480 = 0;
int G_datetime_484 = 0;
double Gd_488;
double Gd_496;
string Gs_off_504 = "OFF";
string Gs_real_512 = "REAL";
string Gs_520 = "";
bool Gi_unused_528 = TRUE;
bool Gi_unused_532 = TRUE;
int G_acc_number_536 = 0;
int Gi_540;
int Gi_544;
int Gi_548;
double Gd_552;
double Gd_560 = 0.0;


int f0_21() {
   if (FreezeAfterTP) return (0);
   bool Li_ret_0 = TRUE;
   Gi_544 = 60 * StartHour + StartMinute;
   Gi_548 = 60 * StopHour + StopMinute;
   int day_of_week_4 = DayOfWeek();
   if (day_of_week_4 < StartingTradeDay || day_of_week_4 > EndingTradeDay) Li_ret_0 = FALSE;
   int Li_8 = 60 * TimeHour(TimeCurrent()) + TimeMinute(TimeCurrent());
   if (day_of_week_4 <= StartingTradeDay && Gi_544 >= Li_8) Li_ret_0 = FALSE;
   if (day_of_week_4 >= EndingTradeDay && Gi_548 < Li_8) Li_ret_0 = FALSE;
   return (Li_ret_0);
}


int init() {
   if (Digits == 2 || Digits == 4) Gi_540 = 1;
   else Gi_540 = 10;
   G_acc_number_536 = AccountNumber();
   Gd_412 = MarketInfo(Symbol(), MODE_SPREAD) * Point * Gi_540;
   
   double minlots=MarketInfo(Symbol(), MODE_MINLOT);
   
  if(minlots==0.001) Gd_336 = 3;
  if(minlots==0.01)  Gd_336 = 2;
  if(minlots==0.1)   Gd_336 = 1;
  if(minlots==1.0)   Gd_336 = 0;
     
   if (SafeEquityStopOut) Gs_off_504 = "ON";
   if (IsDemo()) Gs_real_512 = "DEMO";
   if (Period() != PERIOD_M1) {
      Print("FGT ERROR :: Invalid Timeframe, Please switch to M1.");
      Alert("FGT ERROR :: ", " Invalid Timeframe, Please switch to M1.");
      Gs_520 = "Invalid Timeframe.Thaipop works on M1";
      Gi_unused_528 = FALSE;
   }
   return (0);
}


int deinit() {
   Comment("");
   if (ObjectFind("BG") >= 0) ObjectDelete("BG");
   if (ObjectFind("BG1") >= 0) ObjectDelete("BG1");
   if (ObjectFind("BG2") >= 0) ObjectDelete("BG2");
   if (ObjectFind("BG3") >= 0) ObjectDelete("BG3");
   if (ObjectFind("BG4") >= 0) ObjectDelete("BG4");
   if (ObjectFind("BG5") >= 0) ObjectDelete("BG5");
   if (ObjectFind("NAME") >= 0) ObjectDelete("NAME");
   return (0);
}


int start() {
   int Lia_unused_0[1];
   int Lia_unused_4[1];
   double iclose_24;
   double iclose_32;
   int Li_40;
   double order_lots_8 = 0;
   double order_lots_16 = 0;
   int order_total_44 = OrdersTotal();
   G_ima_96 = iMA(Symbol(), 0, EmaSignValue, 0, MODE_EMA, PRICE_CLOSE, 0);
   G_ima_104 = iMA(Symbol(), 0, EmaMainValue, 0, MODE_EMA, PRICE_CLOSE, 0);
   G_ima_296 = iMA(Symbol(), PERIOD_M1, 2, 0, MODE_EMA, PRICE_CLOSE, 0);
   G_ibands_272 = iBands(Symbol(), PERIOD_M5, 175, 2, 0, PRICE_CLOSE, MODE_UPPER, 0);
   G_ibands_280 = iBands(Symbol(), PERIOD_M5, 175, 2, 0, PRICE_CLOSE, MODE_LOWER, 0);
   G_icci_304 = iCCI(Symbol(), PERIOD_M1, cci_value, PRICE_CLOSE, 0);
   Gd_288 = G_ibands_272 - G_ibands_280;
   if (Close_All_Orders == TRUE) {
      f0_12();
      return (0);
   }
   if (UseTrailing) f0_17(TrailStart, TrailStop, G_price_372);
   if (Gi_316) {
      if (TimeCurrent() >= Gi_428) {
         f0_12();
         Print("Closed All Trades Due To Server TimeOut");
      }
   }
   if (G_time_424 == Time[0]) return (0);
   G_time_424 = Time[0];
   double Ld_48 = f0_8();
   if (SafeEquityStopOut) {
      if (Ld_48 < 0.0 && MathAbs(Ld_48) > SafeEquityRisk / 100.0 * f0_2()) {
         f0_12();
         Print("Closed All due to EQUITY STOP-OUT");
         Gi_476 = FALSE;
      }
   }
   Gi_420 = FALSE;
   Gi_448 = f0_14();
   for (G_pos_444 = OrdersTotal() - 1; G_pos_444 >= 0; G_pos_444--) {
      int status=OrderSelect(G_pos_444, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
         if (OrderType() == OP_BUY) {
            Gi_464 = TRUE;
            Gi_468 = FALSE;
            order_lots_8 = OrderLots();
            break;
         }
      }
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
         if (OrderType() == OP_SELL) {
            Gi_464 = FALSE;
            Gi_468 = TRUE;
            order_lots_16 = OrderLots();
            break;
         }
      }
   }
   Gi_460 = FALSE;
   if (Gi_448 > 0 && Gi_448 <= MaxOpenOrders) {
      RefreshRates();
      Gd_396 = f0_10();
      Gd_404 = f0_9();
      Li_40 = f0_18(Gi_464, Gi_468, Bid, Ask, Gd_396, Gd_404, Point, StepLots, Gi_540);
      if (Li_40 == 1) Gi_460 = TRUE;
      Gs_520 = f0_0(3);
   }
   if (Gi_448 > 1 && Gi_312) Gi_432 = Gi_448 - 1;
   Gd_436 = f0_15(OP_SELL);
   if (Gi_448 < 1) {
      Gi_468 = FALSE;
      Gi_464 = FALSE;
      Gi_460 = TRUE;
      Gd_364 = AccountEquity();
   }
   if (Gi_460) {
      Gd_396 = f0_10();
      Gd_404 = f0_9();
      if (Gi_468) {
         if (Gi_348) {
            f0_19(0, 1);
            if (order_total_44 > 10) {
               MultiLotsFactor *= CrimeEnhancement;
               Print("Lot Enhancement ", MultiLotsFactor);
            }
            Gd_436 = NormalizeDouble(MultiLotsFactor * order_lots_16, Gd_336);
         } else Gd_436 = f0_15(OP_SELL);
         if (Gi_344) {
            Gi_432 = Gi_448;
            if (Gd_436 > 0.0) {
               RefreshRates();
               Gi_472 = f0_1(1, Gd_436, Bid, Slippage, Ask, 0, 0, TradeComment + "-" + Gi_432, MagicNumber, 0, HotPink);
               if (Gi_472 < 0) {
                  Print("Error: ", GetLastError());
                  return (0);
               }
               Gd_404 = f0_9();
               Gi_460 = FALSE;
               Gi_476 = TRUE;
            }
         }
      } else {
         if (Gi_464) {
            if (Gi_348) {
               f0_19(1, 0);
               if (order_total_44 > 10) {
                  MultiLotsFactor *= CrimeEnhancement;
                  Print("Lot Enhancement ", MultiLotsFactor);
               }
               Gd_436 = NormalizeDouble(MultiLotsFactor * order_lots_8, Gd_336);
            } else Gd_436 = f0_15(OP_BUY);
            if (Gi_344) {
               Gi_432 = Gi_448;
               if (Gd_436 > 0.0) {
                  Gi_472 = f0_1(0, Gd_436, Ask, Slippage, Bid, 0, 0, TradeComment + "-" + Gi_432, MagicNumber, 0, Lime);
                  if (Gi_472 < 0) {
                     Print("Error: ", GetLastError());
                     return (0);
                  }
                  Gd_396 = f0_10();
                  Gi_460 = FALSE;
                  Gi_476 = TRUE;
               }
            }
         }
      }
   }
   if (Gi_460 && Gi_448 < 1 && f0_21()) {
      iclose_24 = iClose(Symbol(), 0, 2);
      iclose_32 = iClose(Symbol(), 0, 1);
      G_bid_380 = Bid;
      G_ask_388 = Ask;
      if ((!Gi_468) && (!Gi_464)) {
         Gi_432 = Gi_448;
         if (iclose_24 > iclose_32) {
            Gd_436 = f0_15(OP_SELL);
            if (Gd_436 > 0.0) {
               Gi_472 = f0_1(1, Gd_436, G_bid_380, Slippage, G_bid_380, 0, 0, TradeComment + " " + MagicNumber + "-" + Gi_432, MagicNumber, 0, HotPink);
               if (Gi_472 < 0) {
                  Print(Gd_436, "Error: ", GetLastError());
                  return (0);
               }
               Gd_396 = f0_10();
               Gi_476 = TRUE;
            }
         } else {
            Gd_436 = f0_15(OP_BUY);
            if (Gd_436 > 0.0) {
               Gi_472 = f0_1(0, Gd_436, G_ask_388, Slippage, G_ask_388, 0, 0, TradeComment + " " + MagicNumber + "-" + Gi_432, MagicNumber, 0, Lime);
               if (Gi_472 < 0) {
                  Print(Gd_436, "Error: ", GetLastError());
                  return (0);
               }
               Gd_404 = f0_9();
               Gi_476 = TRUE;
            }
         }
      }
      if (Gi_472 > 0) Gi_428 = TimeCurrent() + 60.0 * (60.0 * Gd_320);
      Gi_460 = FALSE;
   }
   Gi_448 = f0_14();
   G_price_372 = 0;
   double Ld_56 = 0;
   for (G_pos_444 = OrdersTotal() - 1; G_pos_444 >= 0; G_pos_444--) {
      status=OrderSelect(G_pos_444, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
         if (OrderType() == OP_BUY || OrderType() == OP_SELL) {
            G_price_372 += OrderOpenPrice() * OrderLots();
            Ld_56 += OrderLots();
         }
      }
   }
   if (Gi_448 > 0) G_price_372 = NormalizeDouble(G_price_372 / Ld_56, Digits);
   if (Gi_476) {
      for (G_pos_444 = OrdersTotal() - 1; G_pos_444 >= 0; G_pos_444--) {
         status=OrderSelect(G_pos_444, SELECT_BY_POS, MODE_TRADES);
         if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            if (OrderType() == OP_BUY) {
               if (order_total_44 <= 3) Gd_168 = 3.0 * TakeProfit;
               else Gd_168 = TakeProfit;
               G_price_356 = G_price_372 + Gd_168 * Point * Gi_540;
               Gd_452 = G_price_372 - G_pips_328 * Point * Gi_540;
               Gi_420 = TRUE;
            }
         }
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            if (OrderType() == OP_SELL) {
               if (order_total_44 <= 3) Gd_168 = 3.0 * TakeProfit;
               else Gd_168 = TakeProfit;
               G_price_356 = G_price_372 - Gd_168 * Point * Gi_540;
               Gd_452 = G_price_372 + G_pips_328 * Point * Gi_540;
               Gi_420 = TRUE;
            }
         }
      }
   }
   if (Gi_476) {
      if (Gi_420 == TRUE) {
         for (G_pos_444 = OrdersTotal() - 1; G_pos_444 >= 0; G_pos_444--) {
            status=OrderSelect(G_pos_444, SELECT_BY_POS, MODE_TRADES);
            if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
            if (NormalizeDouble(G_price_356, Digits) != NormalizeDouble(OrderTakeProfit(), Digits)) {
               if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) status=OrderModify(OrderTicket(), G_price_372, OrderStopLoss(), G_price_356, 0, Yellow);
               Sleep(3000);
               if (OrderTakeProfit() > 0.0) Gi_476 = FALSE;
            }
         }
      }
   }
   f0_20();
   return (0);
}


void f0_20() {
   if (ShowTradeComment) {
      if (IsTesting() && !IsVisualMode()) return;
      if (ObjectFind("BG") < 0) {
         ObjectCreate("BG", OBJ_LABEL, 0, 0, 0);
         ObjectSetText("BG", "g", 210, "Webdings", Green);
         ObjectSet("BG", OBJPROP_CORNER, 0);
         ObjectSet("BG", OBJPROP_BACK, TRUE);
         ObjectSet("BG", OBJPROP_XDISTANCE, 0);
         ObjectSet("BG", OBJPROP_YDISTANCE, 15);
      }
      if (ObjectFind("BG1") < 0) {
         ObjectCreate("BG1", OBJ_LABEL, 0, 0, 0);
         ObjectSetText("BG1", "g", 210, "Webdings", DimGray);
         ObjectSet("BG1", OBJPROP_BACK, FALSE);
         ObjectSet("BG1", OBJPROP_XDISTANCE, 0);
         ObjectSet("BG1", OBJPROP_YDISTANCE, 42);
      }
      if (ObjectFind("BG2") < 0) {
         ObjectCreate("BG2", OBJ_LABEL, 0, 0, 0);
         ObjectSetText("BG2", "g", 210, "Webdings", DimGray);
         ObjectSet("BG2", OBJPROP_CORNER, 0);
         ObjectSet("BG2", OBJPROP_BACK, TRUE);
         ObjectSet("BG2", OBJPROP_XDISTANCE, 0);
         ObjectSet("BG2", OBJPROP_YDISTANCE, 42);
      }
      if (ObjectFind("NAME") < 0) {
         ObjectCreate("NAME", OBJ_LABEL, 0, 0, 0);
         ObjectSetText("NAME", "FOREX ThaiPop TRADER EA - " + Symbol(), 9, "Arial Bold", White);
         ObjectSet("NAME", OBJPROP_CORNER, 0);
         ObjectSet("NAME", OBJPROP_BACK, FALSE);
         ObjectSet("NAME", OBJPROP_XDISTANCE, 5);
         ObjectSet("NAME", OBJPROP_YDISTANCE, 23);
      }
      if (ObjectFind("BG3") < 0) {
         ObjectCreate("BG3", OBJ_LABEL, 0, 0, 0);
         ObjectSetText("BG3", "g", 110, "Webdings", DimGray);
         ObjectSet("BG3", OBJPROP_CORNER, 0);
         ObjectSet("BG3", OBJPROP_BACK, TRUE);
         ObjectSet("BG3", OBJPROP_XDISTANCE, 0);
         ObjectSet("BG3", OBJPROP_YDISTANCE, 73);
      }
      if (ObjectFind("BG5") < 0) {
         ObjectCreate("BG5", OBJ_LABEL, 0, 0, 0);
         ObjectSetText("BG5", "g", 210, "Webdings", DimGray);
         ObjectSet("BG5", OBJPROP_CORNER, 0);
         ObjectSet("BG5", OBJPROP_BACK, FALSE);
         ObjectSet("BG5", OBJPROP_XDISTANCE, 0);
         ObjectSet("BG5", OBJPROP_YDISTANCE, 73);
      }
      f0_7();
   }
}


double f0_6(double Ad_0) {
   return (NormalizeDouble(Ad_0, Digits));
}


int f0_19(bool Ai_0 = TRUE, bool Ai_4 = TRUE) {
   int Li_ret_8 = 0;
   for (int pos_12 = OrdersTotal() - 1; pos_12 >= 0; pos_12--) {
      if (OrderSelect(pos_12, SELECT_BY_POS, MODE_TRADES)) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            if (OrderType() == OP_BUY && Ai_0) {
               RefreshRates();
               if (!IsTradeContextBusy()) {
                  if (!OrderClose(OrderTicket(), OrderLots(), f0_6(Bid), 5, CLR_NONE)) {
                     Print("Error close BUY " + OrderTicket());
                     Li_ret_8 = -1;
                  }
               } else {
                  if (G_datetime_480 == iTime(NULL, 0, 0)) return (-2);
                  G_datetime_480 = iTime(NULL, 0, 0);
                  Print("Need close BUY " + OrderTicket() + ". Trade Context Busy");
                  return (-2);
               }
            }
            if (OrderType() == OP_SELL && Ai_4) {
               RefreshRates();
               if (!IsTradeContextBusy()) {
                  if (!((!OrderClose(OrderTicket(), OrderLots(), f0_6(Ask), 5, CLR_NONE)))) continue;
                  Print("Error Closing SELL Trade : " + OrderTicket());
                  Li_ret_8 = -1;
                  continue;
               }
               if (G_datetime_484 == iTime(NULL, 0, 0)) return (-2);
               G_datetime_484 = iTime(NULL, 0, 0);
               Print("Need to close SELL trade : " + OrderTicket() + ". Trade Context Busy");
               return (-2);
            }
         }
      }
   }
   return (Li_ret_8);
}


double f0_15(int A_cmd_0) {
   double lots_4;
   int datetime_12;
   switch (Gi_352) {
   case 0:
      lots_4 = Lots;
      break;
   case 1:
      lots_4 = NormalizeDouble(Lots * MathPow(MultiLotsFactor, Gi_432), Gd_336);
      break;
   case 2:
      datetime_12 = 0;
      lots_4 = Lots;
      for (int pos_20 = OrdersHistoryTotal() - 1; pos_20 >= 0; pos_20--) {
         if (!OrderSelect(pos_20, SELECT_BY_POS, MODE_HISTORY)) return (-3);
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            if (datetime_12 < OrderCloseTime()) {
               datetime_12 = OrderCloseTime();
               if (OrderProfit() < 0.0) {
                  lots_4 = NormalizeDouble(OrderLots() * MultiLotsFactor, Gd_336);
                  continue;
               }
               lots_4 = Lots;
            }
         }
      }
   }
   if (AccountFreeMarginCheck(Symbol(), A_cmd_0, lots_4) <= 0.0) return (-1);
   if (GetLastError() == 134/* NOT_ENOUGH_MONEY */) return (-2);
   return (lots_4);
}


int f0_14() {
   Gd_552 = 0;
   int count_0 = 0;
   for (int pos_4 = OrdersTotal() - 1; pos_4 >= 0; pos_4--) {
      int status=OrderSelect(pos_4, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
         if (OrderType() == OP_SELL || OrderType() == OP_BUY) count_0++;
      if (OrderTakeProfit() == 0.0) {
         Gi_476 = TRUE;
         Gi_420 = TRUE;
      }
      if (OrderTakeProfit() > 0.0 && Gd_552 == 0.0) {
         if (OrderType() == OP_SELL) Gd_552 = (Ask - OrderTakeProfit()) / Point / Gi_540;
         if (OrderType() == OP_BUY) Gd_552 = (OrderTakeProfit() - Bid) / Point / Gi_540;
      }
   }
   return (count_0);
}


void f0_12() {
   for (int pos_0 = OrdersTotal() - 1; pos_0 >= 0; pos_0--) {
      int status=OrderSelect(pos_0, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() == Symbol()) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) {
            if (OrderType() == OP_BUY) status=OrderClose(OrderTicket(), OrderLots(), Bid, Slippage, Blue);
            if (OrderType() == OP_SELL) status=OrderClose(OrderTicket(), OrderLots(), Ask, Slippage, Red);
         }
         Sleep(1000);
      }
   }
}


int f0_1(int Ai_0, double A_lots_4, double Ad_unused_12, int A_slippage_20, double Ad_unused_24, int Ai_32, int Ai_36, string A_comment_40, int A_magic_48, int A_datetime_52, color A_color_56) {
   int ticket_60;
   int error_64;
   int count_68;
   int Li_72;
   if (Gi_448 < MaxOpenOrders) {
      ticket_60 = 0;
      error_64 = 0;
      count_68 = 0;
      Li_72 = 100;
      switch (Ai_0) {
      case 0:
         for (count_68 = 0; count_68 < Li_72; count_68++) {
            if (G_ima_96 > G_ima_104 && G_icci_304 < -100.0) {
               RefreshRates();
               ticket_60 = OrderSend(Symbol(), OP_BUY, A_lots_4, Ask, A_slippage_20, f0_11(Bid, Ai_32), f0_4(Ask, Ai_36), A_comment_40, A_magic_48, A_datetime_52, A_color_56);
               error_64 = GetLastError();
               if (error_64 == 0/* NO_ERROR */) break;
               if (!((error_64 == 4/* SERVER_BUSY */ || error_64 == 137/* BROKER_BUSY */ || error_64 == 146/* TRADE_CONTEXT_BUSY */ || error_64 == 136/* OFF_QUOTES */))) break;
               Sleep(5000);
            }
         }
         break;
      case 1:
         for (count_68 = 0; count_68 < Li_72; count_68++) {
            if (G_ima_96 < G_ima_104 && G_icci_304 > 100.0) {
               ticket_60 = OrderSend(Symbol(), OP_SELL, A_lots_4, Bid, A_slippage_20, f0_16(Ask, Ai_32), f0_22(Bid, Ai_36), A_comment_40, A_magic_48, A_datetime_52, A_color_56);
               error_64 = GetLastError();
               if (error_64 == 0/* NO_ERROR */) break;
               if (!((error_64 == 4/* SERVER_BUSY */ || error_64 == 137/* BROKER_BUSY */ || error_64 == 146/* TRADE_CONTEXT_BUSY */ || error_64 == 136/* OFF_QUOTES */))) break;
               Sleep(5000);
            }
         }
      }
   }
   return (ticket_60);
}


double f0_11(double Ad_0, int Ai_8) {
   if (Ai_8 == 0) return (0);
   return (Ad_0 - Ai_8 * Point * Gi_540);
}


double f0_16(double Ad_0, int Ai_8) {
   if (Ai_8 == 0) return (0);
   return (Ad_0 + Ai_8 * Point * Gi_540);
}


double f0_4(double Ad_0, int Ai_8) {
   if (Ai_8 == 0) return (0);
   return (Ad_0 + Ai_8 * Point * Gi_540);
}


double f0_22(double Ad_0, int Ai_8) {
   if (Ai_8 == 0) return (0);
   return (Ad_0 - Ai_8 * Point * Gi_540);
}


double f0_8() {
   double Ld_ret_0 = 0;
   for (G_pos_444 = OrdersTotal() - 1; G_pos_444 >= 0; G_pos_444--) {
      int status=OrderSelect(G_pos_444, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber)
         if (OrderType() == OP_BUY || OrderType() == OP_SELL) Ld_ret_0 += OrderProfit();
   }
   return (Ld_ret_0);
}


void f0_17(int Ai_0, int Ai_4, double A_price_8) {
   int Li_16;
   double order_stoploss_20;
   double price_28;
   if (Ai_4 != 0) {
      for (int pos_36 = OrdersTotal() - 1; pos_36 >= 0; pos_36--) {
         if (OrderSelect(pos_36, SELECT_BY_POS, MODE_TRADES)) {
            if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
            if (OrderSymbol() == Symbol() || OrderMagicNumber() == MagicNumber) {
               if (OrderType() == OP_BUY) {
                  Li_16 = NormalizeDouble((Bid - A_price_8) / Point / Gi_540, 0);
                  if (Li_16 < Ai_0) continue;
                  order_stoploss_20 = OrderStopLoss();
                  price_28 = Bid - Ai_4 * Point * Gi_540;
                  if (order_stoploss_20 == 0.0 || (order_stoploss_20 != 0.0 && price_28 > order_stoploss_20)) int status=OrderModify(OrderTicket(), A_price_8, price_28, OrderTakeProfit(), 0, Aqua);
               }
               if (OrderType() == OP_SELL) {
                  Li_16 = NormalizeDouble((A_price_8 - Ask) / Point / Gi_540, 0);
                  if (Li_16 < Ai_0) continue;
                  order_stoploss_20 = OrderStopLoss();
                  price_28 = Ask + Ai_4 * Point * Gi_540;
                  if (order_stoploss_20 == 0.0 || (order_stoploss_20 != 0.0 && price_28 < order_stoploss_20)) status=OrderModify(OrderTicket(), A_price_8, price_28, OrderTakeProfit(), 0, Red);
               }
            }
            Sleep(1000);
         }
      }
   }
}


double f0_2() {
   if (f0_14() == 0) Gd_488 = AccountEquity();
   if (Gd_488 < Gd_496) Gd_488 = Gd_496;
   else Gd_488 = AccountEquity();
   Gd_496 = AccountEquity();
   return (Gd_488);
}


double f0_10() {
   double order_open_price_0;
   int ticket_8;
   double Ld_unused_12 = 0;
   int ticket_20 = 0;
   for (int pos_24 = OrdersTotal() - 1; pos_24 >= 0; pos_24--) {
      int status=OrderSelect(pos_24, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber && OrderType() == OP_BUY) {
         ticket_8 = OrderTicket();
         if (ticket_8 > ticket_20) {
            order_open_price_0 = OrderOpenPrice();
            Ld_unused_12 = order_open_price_0;
            ticket_20 = ticket_8;
         }
      }
   }
   return (order_open_price_0);
}


double f0_9() {
   double order_open_price_0;
   int ticket_8;
   double Ld_unused_12 = 0;
   int ticket_20 = 0;
   for (int pos_24 = OrdersTotal() - 1; pos_24 >= 0; pos_24--) {
      int status=OrderSelect(pos_24, SELECT_BY_POS, MODE_TRADES);
      if (OrderSymbol() != Symbol() || OrderMagicNumber() != MagicNumber) continue;
      if (OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber && OrderType() == OP_SELL) {
         ticket_8 = OrderTicket();
         if (ticket_8 > ticket_20) {
            order_open_price_0 = OrderOpenPrice();
            Ld_unused_12 = order_open_price_0;
            ticket_20 = ticket_8;
         }
      }
   }
   return (order_open_price_0);
}

void f0_7() {
   string Ls_0 = "";
   string Ls_8 = "";
   string Ls_16 = "";
   string dbl2str_24 = DoubleToStr(f0_13(), 2);
   if (f0_13() > Gd_560) Gd_560 = f0_13();
   Ls_16 = "Margin Usage:                            " + DoubleToStr(100 - 100.0 * (AccountFreeMargin() / AccountBalance()), 2) + "%\n";
   if (!f0_21()) Ls_0 = "New Trades disallowed by scheduler";
   if (FreezeAfterTP) Ls_0 = "Freeze AfterTP Enabled";
   Comment("" 
      + "\n" 
      + "\n" 
      + "\n" 
      + "VERSION: Happy 2014 " + Gs_76 
      + "\n" 
      + "=======================================" 
      + "\n" 
      + "ACCOUNT INFORMATION" 
      + "\n" 
      + "-----------------------------------------------------------------------------------" 
      + "\n" 
      + "Account Number:             " + AccountNumber() + " (" + Gs_real_512 + ")" 
      + "\n" 
      + "Account Leverage:           1:" + DoubleToStr(AccountLeverage(), 0) 
      + "\n" 
      + "Account Balance:             " + DoubleToStr(AccountBalance(), 2) 
      + "\n" 
      + "Account Equity:               " + DoubleToStr(AccountEquity(), 2) 
      + "\n" 
      + "Server Time:                   " + TimeToStr(TimeCurrent(), TIME_SECONDS) 
      + "\n" 
      + "-----------------------------------------------------------------------------------" 
      + "\n" 
      + "TRADE INFORMATIONS " 
      + "\n" 
      + "------------------------------------------------------------------------------------" 
      + "\n" 
      + "SAFE EQUITY STOP OUT :        " + Gs_off_504 + "  @ " + DoubleToStr(100.0 * SafeEquityRisk, 2) + "%" 
      + "\n" 
      + Ls_8 + "NEXT LOT(S) :                            " + DoubleToStr(Gd_436, 2) 
      + "\n" 
      + "OPEN TRADES :                         " + DoubleToStr(f0_5(), 0) + " / " + MaxOpenOrders 
      + "\n" 
      + "FLOATING P/L :                          " + DoubleToStr(AccountProfit(), 2) 
      + "\n" 
      + "Pips To TP:                                  " + DoubleToStr(Gd_552, 1) 
      + "\n" 
      + "=======================================\n" + "Drawdown :                               " + dbl2str_24 + "%" 
      + "\n" 
      + "Drawdown (Max) :                      " + DoubleToStr(Gd_560, 2) + "%" 
      + "\n" 
      + Ls_16 + "Total Profit/Loss :                        " + DoubleToStr(f0_3(), 2) 
      + "\n" 
   + Ls_0);
}

double f0_3() {
   double Ld_ret_0 = 0;
   int hist_total_8 = OrdersHistoryTotal();
   for (int pos_12 = 0; pos_12 < hist_total_8; pos_12++) {
      int status=OrderSelect(pos_12, SELECT_BY_POS, MODE_HISTORY);
      if (OrderMagicNumber() == MagicNumber) Ld_ret_0 += OrderProfit() + OrderSwap() + OrderCommission();
   }
   return (Ld_ret_0);
}

double f0_13() {
   double Ld_ret_0 = (AccountEquity() / AccountBalance() - 1.0) / (-0.01);
   if (Ld_ret_0 <= 0.0) return (0);
   return (Ld_ret_0);
}


int f0_5() {
   int order_total_0 = OrdersTotal();
   int count_4 = 0;
   for (int pos_8 = 0; pos_8 < order_total_0; pos_8++) {
      int status=OrderSelect(pos_8, SELECT_BY_POS, MODE_TRADES);
      if ((OrderType() == OP_SELL || OrderType() == OP_BUY)&& OrderSymbol() == Symbol() && OrderMagicNumber() == MagicNumber) count_4++;
   }
   return (count_4);
}

string f0_0(int Ai_0) {
   if (Ai_0 == 0) return ("HTTP Error");
   if (Ai_0 == 1) return ("Account does not exist or banned");
   if (Ai_0 == 2) return ("Account Activation Successful");
   if (Ai_0 == 3) return ("Account Authentication Successful");
   if (Ai_0 == 4) return ("Account not Activated!!!");
   if (Ai_0 == 5) return ("Insert a valid CLICKBANK ID.");
   return ("Ok");
}


int f0_18(int Ai_0, int Ai_4, double Ad_8, double Ad_16, double Ad_24, double Ad_32, double Ad_40, double Ad_48, double Ad_56) {
   if (Ai_0 && Ad_40 * Ad_48 * Ad_56 <= Ad_24 - Ad_16) return (1);
   if (Ai_4 && Ad_8 - Ad_32 >= Ad_56 * Ad_48 * Ad_40) return (1);
   return (0);
}

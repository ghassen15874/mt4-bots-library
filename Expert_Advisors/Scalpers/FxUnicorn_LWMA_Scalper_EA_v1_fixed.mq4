
#property copyright ""
#property link      ""

extern string Configuration = "================ Configuration";
bool Gi_84 = FALSE;
bool Gi_88 = FALSE;
bool Gi_92 = TRUE;
bool Gi_96 = FALSE;
bool Gi_100 = TRUE;
bool Gi_unused_104 = FALSE;
string Gs_unused_108 = "Fxunicorn EA V.1";
extern int Magic = 112226;
extern string OrderCmt = "Fxunicorn EA V.1";
extern double TakeProfit = 20.0;
extern double StopLoss = 50.0;
double G_pips_144 = 30.0;
extern string Money_Management = "---------------- Money Management";
double Gd_160 = 0.1;
bool Gi_168 = TRUE;
extern double Min_Lots = 0.01;
extern double Max_Lots = 1000.0;
extern double Risk = 1.0;
double Gd_196 = 0.0;
string Gs_unused_204 = "---------------- Scalping Factors";
double Gd_unused_212 = 15.0;
double Gd_220 = 40.0;
double Gd_unused_228 = 145.0;
double Gd_unused_236 = 270.0;
double Gd_244 = 0.4;
double Gd_252 = 0.3333333333;
double Gd_260 = 0.0;
string Gs_unused_268 = "---------------- SL / TP / Trailing";
double Gd_276 = 0.0;
double Gd_284 = 0.0;
double Gd_292 = 20.0;
extern bool Trailing_Stop = TRUE;
bool Gi_304 = TRUE;
string Gs_dummy_308;
int Gi_316 = 0;
double Gd_320 = 0.0;
int G_slippage_328 = 3;
double Gda_332[30];
double Gda_336[30];
int Gia_340[30];
double Gd_344 = 1.0;
double Gd_352;
bool Gi_360;
double Gd_364;
bool Gi_372 = FALSE;
double Gd_376 = 1.0;
double Gd_384 = 0.0;
int Gi_392 = 0;
datetime G_time_396 = 0;
int G_count_400 = 0;
double Gda_404[30];
int Gi_408 = 0;
bool Gi_412 = TRUE;
double Gd_416 = 5.0;
double Gd_424 = 10.0;
double Gd_432 = 40.0;
bool Gi_440 = FALSE;
double Gd_444 = 5.0;
double Gd_452 = 10.0;
double Gd_460 = 40.0;
bool Gi_468 = FALSE;
bool Gi_unused_472 = FALSE;
string Gs_unused_476 = "Valid user";
string Gs_dummy_484;
int Gia_492[] = {0};
int Gia_496[] = {0};

// E37F0136AA3FFAF149B351F6A4C948E9
int init() {
   ArrayInitialize(Gda_404, 0);
   Gi_316 = 5;
   Gd_320 = 0.00001;
   if (Digits < 5) G_slippage_328 = 0;
   else Gi_392 = -1;
   Gia_496[0] = 1;
   start();
   return (0);
}

// EA2B2676C28C0DB26D39331A336C6B92
int start() {
   if (Gi_316 == 0) return (init());
   if (Gia_496[0] == 1) {
      f0_1(Gda_332, Gda_336, Gia_340, Gd_344);
      f0_5(Period());
   }
   return (0);
}

// 945D754CB0DC06D04243FCBA25FC0802
void f0_5(int A_timeframe_0) {
   int ticket_4;
   int Li_8;
   double price_12;
   double price_20;
   bool bool_28;
   double Ld_32;
   bool Li_40;
   double Ld_44;
   double Ld_52;
   double Ld_60;
   int datetime_68;
   int Li_72;
   double Ld_76;
   double order_stoploss_84;
   double order_takeprofit_92;
   double Ld_100;
   int Li_108;
   int Li_112;
   string Ls_116;
   bool Li_124;
   double Ld_unused_252;
   double Ld_260;
   double Ld_276;
   int Li_292;
   if (G_time_396 < Time[0]) {
      G_time_396 = Time[0];
      G_count_400 = 0;
   } else G_count_400++;
   double ihigh_128 = iHigh(Symbol(), A_timeframe_0, 0);
   double ilow_136 = iLow(Symbol(), A_timeframe_0, 0);
   double ima_144 = iMA(NULL, A_timeframe_0, 3, 0, MODE_LWMA, PRICE_LOW, 0);
   double ima_152 = iMA(NULL, A_timeframe_0, 3, 0, MODE_LWMA, PRICE_HIGH, 0);
   double Ld_160 = ima_144 - ima_152;
   bool Li_168 = Bid >= ima_152 + Ld_160 / 2.0;
   if (!Gi_372) {
      for (int pos_172 = OrdersTotal() - 1; pos_172 >= 0; pos_172--) {
         int status=OrderSelect(pos_172, SELECT_BY_POS, MODE_TRADES);
         if (OrderSymbol() == Symbol() && OrderCloseTime() != 0 && OrderClosePrice() != OrderOpenPrice() && OrderProfit() != 0.0 && OrderComment() != "partial close" && StringFind(OrderComment(),
            "[sl]from #") == -1 && StringFind(OrderComment(), "[tp]from #") == -1) {
            Gi_372 = TRUE;
            Ld_32 = MathAbs(OrderProfit() / (OrderClosePrice() - OrderOpenPrice()));
            Gd_376 = Ld_32 / OrderLots() / MarketInfo(Symbol(), MODE_LOTSIZE);
            Gd_384 = (-OrderCommission()) / Ld_32;
            Print("Commission_Rate : " + f0_4(Gd_384));
            break;
         }
      }
   }
   if (!Gi_372) {
      for (pos_172 = OrdersHistoryTotal() - 1; pos_172 >= 0; pos_172--) {
         status=OrderSelect(pos_172, SELECT_BY_POS, MODE_HISTORY);
         if (OrderSymbol() == Symbol() && OrderCloseTime() != 0 && OrderClosePrice() != OrderOpenPrice() && OrderProfit() != 0.0 && OrderComment() != "partial close" && StringFind(OrderComment(),
            "[sl]from #") == -1 && StringFind(OrderComment(), "[tp]from #") == -1) {
            Gi_372 = TRUE;
            Ld_32 = MathAbs(OrderProfit() / (OrderClosePrice() - OrderOpenPrice()));
            Gd_376 = Ld_32 / OrderLots() / MarketInfo(Symbol(), MODE_LOTSIZE);
            Gd_384 = (-OrderCommission()) / Ld_32;
            Print("Commission_Rate : " + f0_4(Gd_384));
            break;
         }
      }
   }
   double Ld_176 = MarketInfo(Symbol(), MODE_STOPLEVEL) * Point;
   double Ld_184 = Ask - Bid;
   double Ld_192 = 0.5;
   if (Ld_192 < Ld_176 - 5.0 * Gd_320) {
      Li_40 = Gi_440;
      Ld_44 = Gd_432 * Gd_320;
      Ld_192 = Gd_424 * Gd_320;
      Ld_52 = Gd_416 * Gd_320;
   } else {
      if (!Gi_92) {
         Li_40 = Gi_468;
         Ld_44 = Gd_460 * Gd_320;
         Ld_192 = Gd_452 * Gd_320;
         Ld_52 = Gd_444 * Gd_320;
      } else {
         Li_40 = Gi_304;
         Ld_44 = Gd_292 * Gd_320;
         Ld_192 = Gd_284 * Gd_320;
         Ld_52 = Gd_276 * Gd_320;
      }
   }
   Ld_44 = MathMax(Ld_44, Ld_176);
   if (Li_40) Ld_192 = MathMax(Ld_192, Ld_176);
   double Ld_unused_200 = Gda_404[0];
   ArrayCopy(Gda_404, Gda_404, 0, 1, 29);
   Gda_404[29] = Ld_184;
   if (Gi_408 < 30) Gi_408++;
   double Ld_208 = 0;
   pos_172 = 29;
   for (int count_216 = 0; count_216 < Gi_408; count_216++) {
      Ld_208 += Gda_404[pos_172];
      pos_172--;
   }
   double Ld_220 = Ld_208 / Gi_408;
   if ((!Gi_372) && Ld_220 < 15.0 * Gd_320) Gd_384 = 15.0 * Gd_320 - Ld_220;
   double Ld_228 = f0_7(Ask + Gd_384);
   double Ld_236 = f0_7(Bid - Gd_384);
   double Ld_244 = Ld_220 + Gd_384;
   double Ld_268 = ihigh_128 - ilow_136;
   string Ls_284 = Gi_92 + "-" + Gi_96 + "-0";
   if (Ls_284 == "0-0-0") {
      Ld_unused_252 = 0.24;
      Ld_260 = 0.0018;
      Ld_276 = 0.0025;
   } else {
      if (Ls_284 == "0-1-0") {
         Ld_unused_252 = 0.68;
         Ld_260 = 0.0023;
         Ld_276 = 0.003;
      } else {
         if (Ls_284 == "1-0-0") {
            Ld_unused_252 = 0.28;
            Ld_260 = 0.0018;
            Ld_276 = 0.001;
         } else {
            if (Ls_284 == "1-1-0") {
               Ld_unused_252 = 0.56;
               Ld_260 = 0.0022;
               Ld_276 = 0.0025;
            }
         }
      }
   }
   if (Ld_268 > Ld_276) {
      if (Bid < ima_152) Li_292 = -1;
      else
         if (Bid > ima_144) Li_292 = 1;
   }
   if (Gd_260 == 0.0) Ld_60 = Gd_252 * Ld_260;
   else Ld_60 = Gd_260 * Gd_320;
   Ld_60 = MathMax(Ld_176, Ld_60);
   if (Bid == 0.0 || MarketInfo(Symbol(), MODE_LOTSIZE) == 0.0) Ld_60 = 0;
   double Ld_296 = Ld_60 + Ld_220 + Gd_384;
   if (Gi_412) datetime_68 = TimeCurrent() + 60.0 * MathMax(10 * A_timeframe_0, 60);
   else datetime_68 = 0;
   if (MarketInfo(Symbol(), MODE_LOTSTEP) == 0.0) Li_72 = 5;
   else Li_72 = f0_2(0.1, MarketInfo(Symbol(), MODE_LOTSTEP));
   if (Gi_168) {
      if (Risk < 0.001 || Risk > 1000.0) {
         Comment("ERROR -- Invalid Risk Value.");
         return;
      }
      if (AccountBalance() <= 0.0) {
         Comment("ERROR -- Account Balance is " + DoubleToStr(MathRound(AccountBalance()), 0));
         return;
      }
      if (Ld_60 != 0.0) {
         Gd_196 = MathMax(AccountBalance(), Gd_196);
         Ld_76 = MathMin(AccountFreeMargin() * AccountLeverage() / 2.0, Gd_196 * Risk / 100.0 * Bid / Ld_296);
         Gd_160 = Ld_76 / MarketInfo(Symbol(), MODE_LOTSIZE);
         Gd_160 = NormalizeDouble(Gd_160, Li_72);
         Gd_160 = MathMax(Min_Lots, Gd_160);
         Gd_160 = MathMax(MarketInfo(Symbol(), MODE_MINLOT), Gd_160);
         Gd_160 = MathMin(Max_Lots, Gd_160);
         Gd_160 = MathMin(MarketInfo(Symbol(), MODE_MAXLOT), Gd_160);
      }
   }
   int count_304 = 0;
   int count_308 = 0;
   for (pos_172 = 0; pos_172 < OrdersTotal(); pos_172++) {
      status=OrderSelect(pos_172, SELECT_BY_POS, MODE_TRADES);
      if (OrderMagicNumber() == Magic && OrderCloseTime() == 0) {
         if (OrderSymbol() != Symbol()) {
            count_308++;
            continue;
         }
         switch (OrderType()) {
         case OP_BUY:
            while (Trailing_Stop) {
               order_stoploss_84 = OrderStopLoss();
               order_takeprofit_92 = OrderTakeProfit();
               if (!((order_takeprofit_92 < f0_7(Ld_228 + Ld_44) && Ld_228 + Ld_44 - order_takeprofit_92 > Ld_52))) break;
               order_stoploss_84 = f0_7(Bid - Ld_44);
               order_takeprofit_92 = f0_7(Ld_228 + Ld_44);
               bool_28 = OrderModify(OrderTicket(), 0, order_stoploss_84, order_takeprofit_92, datetime_68, Lime);
               if (bool_28) break;
               Li_8 = f0_6();
               if (!(Li_8)) break;
            }
            count_304++;
            break;
         case OP_SELL:
            while (Trailing_Stop) {
               order_stoploss_84 = OrderStopLoss();
               order_takeprofit_92 = OrderTakeProfit();
               if (!((order_takeprofit_92 > f0_7(Ld_236 - Ld_44) && order_takeprofit_92 - Ld_236 + Ld_44 > Ld_52))) break;
               order_stoploss_84 = f0_7(Ask + Ld_44);
               order_takeprofit_92 = f0_7(Ld_236 - Ld_44);
               bool_28 = OrderModify(OrderTicket(), 0, order_stoploss_84, order_takeprofit_92, datetime_68, Orange);
               if (bool_28) break;
               Li_8 = f0_6();
               if (!(Li_8)) break;
            }
            count_304++;
            break;
         case OP_BUYSTOP:
            if (!Li_168) {
               Ld_100 = OrderTakeProfit() - OrderOpenPrice() - Gd_384;
               while (true) {
                  if (!((f0_7(Ask + Ld_192) < OrderOpenPrice() && OrderOpenPrice() - Ask - Ld_192 > Ld_52))) break;
                  bool_28 = OrderModify(OrderTicket(), f0_7(Ask + Ld_192), f0_7(Bid + Ld_192 - Ld_100), f0_7(Ld_228 + Ld_192 + Ld_100), 0, Lime);
                  if (bool_28) break;
                  Li_8 = f0_6();
                  if (!(Li_8)) break;
               }
               count_304++;
            } else status=OrderDelete(OrderTicket());
            break;
         case OP_SELLSTOP:
            if (Li_168) {
               Ld_100 = OrderOpenPrice() - OrderTakeProfit() - Gd_384;
               while (true) {
                  if (!((f0_7(Bid - Ld_192) > OrderOpenPrice() && Bid - Ld_192 - OrderOpenPrice() > Ld_52))) break;
                  bool_28 = OrderModify(OrderTicket(), f0_7(Bid - Ld_192), f0_7(Ask - Ld_192 + Ld_100), f0_7(Ld_236 - Ld_192 - Ld_100), 0, Orange);
                  if (bool_28) break;
                  Li_8 = f0_6();
                  if (!(Li_8)) break;
               }
               count_304++;
            } else status=OrderDelete(OrderTicket());
         }
      }
   }
   bool Li_316 = FALSE;
   if (Gi_392 >= 0 || Gi_392 == -2) {
      Li_108 = NormalizeDouble(Bid / Gd_320, 0);
      Li_112 = NormalizeDouble(Ask / Gd_320, 0);
      if (Li_108 % 10 != 0 || Li_112 % 10 != 0) Gi_392 = -1;
      else {
         if (Gi_392 >= 0 && Gi_392 < 10) Gi_392++;
         else Gi_392 = -2;
      }
   }
   if (Ld_60 != 0.0 && count_304 == 0 && Li_292 != 0 && f0_7(Ld_244) <= f0_7(Gd_220 * Gd_320) && Gi_392 == -1) {
      if (Li_292 < 0) {
         if (Li_40) {
            price_12 = Ask + G_pips_144 * Point;
            ticket_4 = OrderSend(Symbol(), OP_BUYSTOP, Gd_160, price_12, G_slippage_328, price_12 - StopLoss * Point, price_12 + TakeProfit * Point, OrderCmt, Magic, datetime_68,
               Lime);
            if (ticket_4 < 0) {
               Li_316 = TRUE;
               Print("ERROR BUYSTOP : " + f0_4(Ask + Ld_192) + " SL:" + f0_4(Bid + Ld_192 - Ld_60) + " TP:" + f0_4(Ld_228 + Ld_192 + Ld_60));
            } else {
               PlaySound("news.wav");
               Print("BUYSTOP : " + f0_4(Ask + Ld_192) + " SL:" + f0_4(Bid + Ld_192 - Ld_60) + " TP:" + f0_4(Ld_228 + Ld_192 + Ld_60));
            }
         } else {
            if (Bid - ilow_136>0 && Gd_352 > 0.0) {
               ticket_4 = OrderSend(Symbol(), OP_BUY, Gd_160, Ask, G_slippage_328, 0, 0, OrderCmt, Magic, datetime_68, Lime);
               if (ticket_4 < 0) {
                  Li_316 = TRUE;
                  Print("ERROR BUY Ask:" + f0_4(Ask) + " SL:" + f0_4(Bid - Ld_60) + " TP:" + f0_4(Ld_228 + Ld_60));
               } else {
                  while (true) {
                     bool_28 = OrderModify(ticket_4, 0, f0_7(Bid - Ld_60), f0_7(Ld_228 + Ld_60), datetime_68, Lime);
                     if (bool_28) break;
                     Li_8 = f0_6();
                     if (!(Li_8)) break;
                  }
                  PlaySound("news.wav");
                  Print("BUY Ask:" + f0_4(Ask) + " SL:" + f0_4(Bid - Ld_60) + " TP:" + f0_4(Ld_228 + Ld_60));
               }
            }
         }
      } else {
         if (Li_292 > 0) {
            if (Li_40) {
               price_20 = Bid - G_pips_144 * Point;
               ticket_4 = OrderSend(Symbol(), OP_SELLSTOP, Gd_160, price_20, G_slippage_328, price_20 + StopLoss * Point, price_20 - TakeProfit * Point, OrderCmt, Magic, datetime_68,
                  Orange);
               if (ticket_4 < 0) {
                  Li_316 = TRUE;
                  Print("ERROR SELLSTOP : " + f0_4(Bid - Ld_192) + " SL:" + f0_4(Ask - Ld_192 + Ld_60) + " TP:" + f0_4(Ld_236 - Ld_192 - Ld_60));
               } else {
                  PlaySound("news.wav");
                  Print("SELLSTOP : " + f0_4(Bid - Ld_192) + " SL:" + f0_4(Ask - Ld_192 + Ld_60) + " TP:" + f0_4(Ld_236 - Ld_192 - Ld_60));
               }
            } else {
               if (ihigh_128 - Bid>0 && Gd_352 < 0.0) {
                  ticket_4 = OrderSend(Symbol(), OP_SELL, Gd_160, Bid, G_slippage_328, 0, 0, OrderCmt, Magic, datetime_68, Orange);
                  if (ticket_4 < 0) {
                     Li_316 = TRUE;
                     Print("ERROR SELL Bid:" + f0_4(Bid) + " SL:" + f0_4(Ask + Ld_60) + " TP:" + f0_4(Ld_236 - Ld_60));
                  } else {
                     while (true) {
                        bool_28 = OrderModify(ticket_4, 0, f0_7(Ask + Ld_60), f0_7(Ld_236 - Ld_60), datetime_68, Orange);
                        if (bool_28) break;
                        Li_8 = f0_6();
                        if (!(Li_8)) break;
                     }
                     PlaySound("news.wav");
                     Print("SELL Bid:" + f0_4(Bid) + " SL:" + f0_4(Ask + Ld_60) + " TP:" + f0_4(Ld_236 - Ld_60));
                  }
               }
            }
         }
      }
   }
   if (Gi_392 >= 0) Comment("Robot is initializing...");
   else {
      if (Gi_392 == -2) Comment("ERROR -- Instrument " + Symbol() + " prices should have " + Gi_316 + " fraction digits on broker account");
      else {
         Ls_116 = TimeToStr(TimeCurrent()) + " tick:" + f0_8(G_count_400);
         if (Gi_84 || Gi_88) {
            Ls_116 = Ls_116 
               + "\n" 
            + f0_4(Ld_260) + " " + f0_4(Ld_60) + " digits:" + Gi_316 + " " + Gi_392 + " stopLevel:" + f0_4(Ld_176);
            Ls_116 = Ls_116 
               + "\n" 
            + Li_292 + " " + f0_4(ima_152) + " " + f0_4(ima_144) + " " + f0_4(Gd_244) + " exp:" + TimeToStr(datetime_68, TIME_MINUTES) + " numOrders:" + count_304 + " shouldRepeat:" + Li_316;
            Ls_116 = Ls_116 
            + "\ntrailingLimit:" + f0_4(Ld_192) + " trailingDist:" + f0_4(Ld_44) + " trailingResolution:" + f0_4(Ld_52) + " useStopOrders:" + Li_40;
         }
         Ls_116 = Ls_116 
         + "\nBid:" + f0_4(Bid) + " Ask:" + f0_4(Ask) + " avgSpread:" + f0_4(Ld_220) + "  Commission rate:" + f0_4(Gd_384) + "  Real avg. spread:" + f0_4(Ld_244) + "  Lots:" + f0_0(Gd_160,
            Li_72);
         if (Gi_92) Ls_116 = Ls_116 + "   ";
         if (Gi_96) Ls_116 = Ls_116 + "   ";
         if (Gi_100) Ls_116 = Ls_116 + " ";
         if (f0_7(Ld_244) > f0_7(Gd_220 * Gd_320)) {
            Ls_116 = Ls_116 
               + "\n" 
            + "Robot is OFF :: Real avg. spread is too high for this scalping strategy ( " + f0_4(Ld_244) + " > " + f0_4(Gd_220 * Gd_320) + " )";
         }
         Comment(Ls_116);
         if (count_304 != 0 || Li_292 != 0 || Gi_88) f0_3(Ls_116);
      }
   }
   if (Li_316) {
      Li_124 = f0_6();
      if (Li_124) f0_5(A_timeframe_0);
   }
}

// 9B1AEE847CFB597942D106A4135D4FE6
int f0_6() {
   return (0);
}

// 2569208C5E61CB15E209FFE323DB48B7
void f0_1(double &Ada_0[30], double &Ada_4[30], int &Aia_8[30], double Ad_12) {
   double Ld_20;
   if (Aia_8[0] == 0 || MathAbs(Bid - Ada_0[0]) >= Ad_12 * Gd_320) {
      for (int Li_28 = 29; Li_28 > 0; Li_28--) {
         Ada_0[Li_28] = Ada_0[Li_28 - 1];
         Ada_4[Li_28] = Ada_4[Li_28 - 1];
         Aia_8[Li_28] = Aia_8[Li_28 - 1];
      }
      Ada_0[0] = Bid;
      Ada_4[0] = Ask;
      Aia_8[0] = GetTickCount();
   }
   Gd_352 = 0;
   Gi_360 = FALSE;
   double Ld_32 = 0;
   int Li_40 = 0;
   double Ld_44 = 0;
   int Li_52 = 0;
   int Li_unused_56 = 0;
   for (Li_28 = 1; Li_28 < 30; Li_28++) {
      if (Aia_8[Li_28] == 0) break;
      Ld_20 = Ada_0[0] - Ada_0[Li_28];
      if (Ld_20 < Ld_32) {
         Ld_32 = Ld_20;
         Li_40 = Aia_8[0] - Aia_8[Li_28];
      }
      if (Ld_20 > Ld_44) {
         Ld_44 = Ld_20;
         Li_52 = Aia_8[0] - Aia_8[Li_28];
      }
      if (Ld_32 < 0.0 && Ld_44 > 0.0 && (Ld_32 < 3.0 * ((-Ad_12) * Gd_320) || Ld_44 > 3.0 * (Ad_12 * Gd_320))) 
      {
         if ((-Ld_32) / Ld_44 < 0.5) {
            Gd_352 = Ld_44;
            Gi_360 = Li_52;
            break;
         }
         if ((-Ld_44) / Ld_32 < 0.5) {
            Gd_352 = Ld_32;
            Gi_360 = Li_40;
         }
      } else {
         if (Ld_44 > 5.0 * (Ad_12 * Gd_320)) {
            Gd_352 = Ld_44;
            Gi_360 = Li_52;
         } else {
            if (Ld_32 < 5.0 * ((-Ad_12) * Gd_320)) {
               Gd_352 = Ld_32;
               Gi_360 = Li_40;
               break;
            }
         }
      }
   }
   if (Gi_360 == FALSE) {
      Gd_364 = 0;
      return;
   }
   Gd_364 = 1000.0 * Gd_352 / Gi_360;
}

// 6ABA3523C7A75AAEA41CC0DEC7953CC5
string f0_4(double Ad_0) {
   return (DoubleToStr(Ad_0, Gi_316));
}

// 09CBB5F5CE12C31A043D5C81BF20AA4A
string f0_0(double Ad_0, int Ai_8) {
   return (DoubleToStr(Ad_0, Ai_8));
}

// A9B24A824F70CC1232D1C2BA27039E8D
double f0_7(double Ad_0) {
   return (NormalizeDouble(Ad_0, Gi_316));
}

// D1DDCE31F1A86B3140880F6B1877CBF8
string f0_8(int Ai_0) {
   if (Ai_0 < 10) return ("00" + Ai_0);
   if (Ai_0 < 100) return ("0" + Ai_0);
   return ("" + Ai_0);
}

// 5710F6E623305B2C1458238C9757193B
double f0_2(double Ad_0, double Ad_8) {
   return (MathLog(Ad_8) / MathLog(Ad_0));
}

// 689C35E4872BA754D7230B8ADAA28E48
void f0_3(string As_0) {
   int Li_8;
   int Li_12 = -1;
   while (Li_12 < StringLen(As_0)) {
      Li_8 = Li_12 + 1;
      Li_12 = StringFind(As_0, 
      "\n", Li_8);
      if (Li_12 == -1) {
         Print(StringSubstr(As_0, Li_8));
         return;
      }
      Print(StringSubstr(As_0, Li_8, Li_12 - Li_8));
   }
}

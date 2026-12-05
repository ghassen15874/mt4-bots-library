
#property copyright ""
#property link      ""
extern string EA = "==================== NFX-ND V.3.2 ====================";
string Gs_unused_84 = "--------------- Configuration";
bool Gi_92 = FALSE;
bool Gi_96 = FALSE;
bool Gi_100 = TRUE;
bool Gi_104 = FALSE;
bool Gi_unused_108 = TRUE;
bool Gi_unused_112 = FALSE;
string Gs_unused_116 = "NatheaFX";
extern int Magic = 112226;
string Gs_nfx_nd_128 = "NFX-ND";
extern double TakeProfit = 20.0;
extern double StopLoss = 60.0;
double G_pips_152;
extern string Money_Management = "---------------- Money Management  ---------------";
double Gd_168 = 0.1;
bool Gi_176 = TRUE;
double Gd_180 = 0.01;
double Gd_188 = 100.0;
extern double Risk = 100.0;
extern string Maksimum_Spread = "------------ Maksimum Spread (Point) -------------";
extern double Max_Spread = 10.0;
double Gd_220 = 10.0;
string Gs_unused_228 = "---------------- Scalping Factors";
double Gd_unused_236 = 15.0;
double Gd_244;
double Gd_unused_252 = 145.0;
double Gd_unused_260 = 270.0;
double Gd_268 = 0.4;
double Gd_276 = 0.3333333333;
double Gd_284 = 0.0;
string Gs_unused_292 = "---------------- SL / TP / Trailing";
double Gd_300 = 0.0;
double Gd_308 = 0.0;
double Gd_316 = 20.0;
extern bool Trailing_Stop = TRUE;
string Gs_unused_328 = "--------------- Day Filter ----------------";
extern bool Friday_Filter = FALSE;
extern bool Monday_Filter = FALSE;
bool Gi_344;
int Gi_348;
bool Gi_352 = TRUE;
string Gs_dummy_356;
int Gi_364 = 0;
double Gd_368 = 0.0;
int G_slippage_376 = 3;
double Gda_380[30];
double Gda_384[30];
int Gia_388[30];
double Gd_392 = 1.0;
double Gd_400;
bool Gi_408;
double Gd_412;
bool Gi_420 = TRUE;
double Gd_424 = 2.0;
double Gd_432 = 0.0;
int Gi_440 = 0;
datetime G_time_444 = 0;
int G_count_448 = 0;
double Gda_452[30];
int Gi_456 = 0;
bool Gi_460 = TRUE;
double Gd_464 = 5.0;
double Gd_472 = 10.0;
double Gd_480 = 40.0;
bool Gi_488 = TRUE;
double Gd_492 = 5.0;
double Gd_500 = 10.0;
double Gd_508 = 40.0;
bool Gi_516 = FALSE;
bool Gi_unused_520 = FALSE;
string Gs_unused_524 = "Valid user";
string Gs_dummy_532;
int Gia_540[] = {0};
int Gia_544[] = {0};
string Gs_unused_552 = "Nol Derajat";
string Gs_2366nf91_560 = "2366nf91";
extern string Key_Number = "";
datetime Gt_576;
double G_pips_580 = 30.0;
double G_pips_588 = 30.0;
double G_pips_596 = 60.0;
double G_pips_604 = 90.0;
double G_pips_612 = 120.0;
double G_pips_620 = 150.0;
double G_pips_628 = 180.0;
double G_pips_636 = 210.0;
double G_pips_644 = 250.0;
double Gd_652;


int init() {
   string Lsa_0[256];
   for (int index_4 = 0; index_4 < 256; index_4++) Lsa_0[index_4] = CharToStr(index_4);
   int str2int_8 = StrToInteger(Lsa_0[67] + Lsa_0[111] + Lsa_0[112] + Lsa_0[121] + Lsa_0[32] + Lsa_0[82] + Lsa_0[105] + Lsa_0[103] + Lsa_0[104] + Lsa_0[116] + Lsa_0[32] +
      Lsa_0[169] + Lsa_0[32] + Lsa_0[75] + Lsa_0[97] + Lsa_0[122] + Lsa_0[97] + Lsa_0[111] + Lsa_0[111] + Lsa_0[32] + Lsa_0[50] + Lsa_0[48] + Lsa_0[49] + Lsa_0[49] + Lsa_0[32]);
   Gd_244 = Max_Spread;
   Gt_576 = D'31.03.2013 11:00';
   if (TimeCurrent() > Gt_576) {
      if (Key_Number != Gs_2366nf91_560) {
         Alert(" Maaf EA Sudah Expired. Masukan Key Number......");
         return (0);
      }
   }
   if (Period() == PERIOD_M1) G_pips_152 = G_pips_580;
   else {
      if (Period() == PERIOD_M5) G_pips_152 = G_pips_588;
      else {
         if (Period() == PERIOD_M15) G_pips_152 = G_pips_596;
         else {
            if (Period() == PERIOD_M30) G_pips_152 = G_pips_604;
            else {
               if (Period() == PERIOD_H1) G_pips_152 = G_pips_612;
               else {
                  if (Period() == PERIOD_H4) G_pips_152 = G_pips_620;
                  else {
                     if (Period() == PERIOD_D1) G_pips_152 = G_pips_628;
                     else {
                        if (Period() == PERIOD_W1) G_pips_152 = G_pips_636;
                        else
                           if (Period() == PERIOD_MN1) G_pips_152 = G_pips_644;
                     }
                  }
               }
            }
         }
      }
   }
   if (Friday_Filter) Gi_348 = 5;
   if (Monday_Filter) Gi_344 = TRUE;
   ArrayInitialize(Gda_452, 0);
   Gi_364 = 5;
   Gd_368 = 0.00001;
   if (Digits < 5) G_slippage_376 = 0;
   else Gi_440 = -1;
   Gia_544[0] = 1;
   start();
   return (0);
}


int start() {
   HideTestIndicators(TRUE);
   if (DayOfWeek() != Gi_344 && DayOfWeek() != Gi_348) {
      if (Gi_364 == 0) return (init());
      f0_5();
      if (Gia_544[0] != TRUE) return (0);
      f0_0(Gda_380, Gda_384, Gia_388, Gd_392);
      f0_4(Period());
      return (0);
   }
   return (0);
}


void f0_4(int A_timeframe_0) {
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
   if (G_time_444 < Time[0]) {
      G_time_444 = Time[0];
      G_count_448 = 0;
   } else G_count_448++;
   double ihigh_128 = iHigh(Symbol(), A_timeframe_0, 0);
   double ilow_136 = iLow(Symbol(), A_timeframe_0, 0);
   double ima_144 = iMA(NULL, A_timeframe_0, 3, 0, MODE_LWMA, PRICE_LOW, 0);
   double ima_152 = iMA(NULL, A_timeframe_0, 3, 0, MODE_LWMA, PRICE_HIGH, 0);
   double Ld_160 = ima_144 - ima_152;
   bool Li_168 = Bid >= ima_152 + Ld_160 / 2.0;
   if (!Gi_420) {
      for (int pos_172 = OrdersTotal() - 1; pos_172 >= 0; pos_172--) {
         int status=OrderSelect(pos_172, SELECT_BY_POS, MODE_TRADES);
         if (OrderSymbol() == Symbol() && OrderCloseTime() != 0 && OrderClosePrice() != OrderOpenPrice() && OrderProfit() != 0.0 && OrderComment() != "partial close" && StringFind(OrderComment(),
            "[sl]from #") == -1 && StringFind(OrderComment(), "[tp]from #") == -1) {
            Gi_420 = TRUE;
            Ld_32 = MathAbs(OrderProfit() / (OrderClosePrice() - OrderOpenPrice()));
            Gd_424 = Ld_32 / OrderLots() / MarketInfo(Symbol(), MODE_LOTSIZE);
            Gd_432 = (-OrderCommission()) / Ld_32;
            Print("Commission_Rate : " + f0_3(Gd_432));
            break;
         }
      }
   }
   if (!Gi_420) {
      for (pos_172 = OrdersHistoryTotal() - 1; pos_172 >= 0; pos_172--) {
         status=OrderSelect(pos_172, SELECT_BY_POS, MODE_HISTORY);
         if (OrderSymbol() == Symbol() && OrderCloseTime() != 0 && OrderClosePrice() != OrderOpenPrice() && OrderProfit() != 0.0 && OrderComment() != "partial close" && StringFind(OrderComment(),
            "[sl]from #") == -1 && StringFind(OrderComment(), "[tp]from #") == -1) {
            Gi_420 = TRUE;
            Ld_32 = MathAbs(OrderProfit() / (OrderClosePrice() - OrderOpenPrice()));
            Gd_424 = Ld_32 / OrderLots() / MarketInfo(Symbol(), MODE_LOTSIZE);
            Gd_432 = (-OrderCommission()) / Ld_32;
            Print("Commission_Rate : " + f0_3(Gd_432));
            break;
         }
      }
   }
   double Ld_176 = MarketInfo(Symbol(), MODE_STOPLEVEL) * Point;
   double Ld_184 = Ask - Bid;
   double Ld_192 = 0.5;
   if (Ld_192 < Ld_176 - 5.0 * Gd_368) {
      Li_40 = Gi_488;
      Ld_44 = Gd_480 * Gd_368;
      Ld_192 = Gd_472 * Gd_368;
      Ld_52 = Gd_464 * Gd_368;
   } else {
      if (!Gi_100) {
         Li_40 = Gi_516;
         Ld_44 = Gd_508 * Gd_368;
         Ld_192 = Gd_500 * Gd_368;
         Ld_52 = Gd_492 * Gd_368;
      } else {
         Li_40 = Gi_352;
         Ld_44 = Gd_316 * Gd_368;
         Ld_192 = Gd_308 * Gd_368;
         Ld_52 = Gd_300 * Gd_368;
      }
   }
   Ld_44 = MathMax(Ld_44, Ld_176);
   if (Li_40) Ld_192 = MathMax(Ld_192, Ld_176);
   double Ld_unused_200 = Gda_452[0];
   ArrayCopy(Gda_452, Gda_452, 0, 1, 29);
   Gda_452[29] = Ld_184;
   if (Gi_456 < 30) Gi_456++;
   double Ld_208 = 0;
   pos_172 = 29;
   for (int count_216 = 0; count_216 < Gi_456; count_216++) {
      Ld_208 += Gda_452[pos_172];
      pos_172--;
   }
   double Ld_220 = Ld_208 / Gi_456;
   if ((!Gi_420) && Ld_220 < 15.0 * Gd_368) Gd_432 = 15.0 * Gd_368 - Ld_220;
   double Ld_228 = f0_7(Ask + Gd_432);
   double Ld_236 = f0_7(Bid - Gd_432);
   double Ld_244 = Ld_220 + Gd_432;
   double Ld_268 = ihigh_128 - ilow_136;
   string Ls_284 = Gi_100 + "-" + Gi_104 + "-0";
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
   if (Gd_284 == 0.0) Ld_60 = Gd_276 * Ld_260;
   else Ld_60 = Gd_284 * Gd_368;
   Ld_60 = MathMax(Ld_176, Ld_60);
   if (Bid == 0.0 || MarketInfo(Symbol(), MODE_LOTSIZE) == 0.0) Ld_60 = 0;
   double Ld_296 = Ld_60 + Ld_220 + Gd_432;
   if (Gi_460) datetime_68 = TimeCurrent() + 60.0 * MathMax(10 * A_timeframe_0, 60);
   else datetime_68 = 0;
   if (MarketInfo(Symbol(), MODE_LOTSTEP) == 0.0) Li_72 = 5;
   else Li_72 = f0_1(0.1, MarketInfo(Symbol(), MODE_LOTSTEP));
   if (Gi_176) {
      if (Risk < 0.01 || Risk > 100.0) {
         Comment("ERROR -- Invalid Risk Value.");
         return;
      }
      if (AccountBalance() <= 0.0) {
         Comment("ERROR -- Account Balance is " + DoubleToStr(MathRound(AccountBalance()), 0));
         return;
      }
      if (Ld_60 != 0.0) {
         Gd_220 = MathMax(AccountBalance(), Gd_220);
         Ld_76 = MathMin(AccountFreeMargin() * AccountLeverage() / 2.0, Gd_220 * Risk / 100.0 * Bid / Ld_296);
         Gd_168 = Ld_76 / MarketInfo(Symbol(), MODE_LOTSIZE);
         Gd_168 = NormalizeDouble(Gd_168, Li_72);
         Gd_168 = MathMax(Gd_180, Gd_168);
         Gd_168 = MathMax(MarketInfo(Symbol(), MODE_MINLOT), Gd_168);
         Gd_168 = MathMin(Gd_188, Gd_168);
         Gd_168 = MathMin(MarketInfo(Symbol(), MODE_MAXLOT), Gd_168);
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
               bool_28 = OrderModify(OrderTicket(), 0, order_stoploss_84, order_takeprofit_92, datetime_68, Blue);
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
               bool_28 = OrderModify(OrderTicket(), 0, order_stoploss_84, order_takeprofit_92, datetime_68, Red);
               if (bool_28) break;
               Li_8 = f0_6();
               if (!(Li_8)) break;
            }
            count_304++;
            break;
         case OP_BUYSTOP:
            if (!Li_168) {
               Ld_100 = OrderTakeProfit() - OrderOpenPrice() - Gd_432;
               while (true) {
                  if (!((f0_7(Ask + Ld_192) < OrderOpenPrice() && OrderOpenPrice() - Ask - Ld_192 > Ld_52))) break;
                  bool_28 = OrderModify(OrderTicket(), f0_7(Ask + Ld_192), f0_7(Bid + Ld_192 - Ld_100), f0_7(Ld_228 + Ld_192 + Ld_100), 0, Blue);
                  if (bool_28) break;
                  Li_8 = f0_6();
                  if (!(Li_8)) break;
               }
               count_304++;
            } else status=OrderDelete(OrderTicket());
            break;
         case OP_SELLSTOP:
            if (Li_168) {
               Ld_100 = OrderOpenPrice() - OrderTakeProfit() - Gd_432;
               while (true) {
                  if (!((f0_7(Bid - Ld_192) > OrderOpenPrice() && Bid - Ld_192 - OrderOpenPrice() > Ld_52))) break;
                  bool_28 = OrderModify(OrderTicket(), f0_7(Bid - Ld_192), f0_7(Ask - Ld_192 + Ld_100), f0_7(Ld_236 - Ld_192 - Ld_100), 0, Red);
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
   if (Gi_440 >= 0 || Gi_440 == -2) {
      Li_108 = NormalizeDouble(Bid / Gd_368, 0);
      Li_112 = NormalizeDouble(Ask / Gd_368, 0);
      if (Li_108 % 10 != 0 || Li_112 % 10 != 0) Gi_440 = -1;
      else {
         if (Gi_440 >= 0 && Gi_440 < 10) Gi_440++;
         else Gi_440 = -2;
      }
   }
   if (Ld_60 != 0.0 && count_304 == 0 && Li_292 != 0 && f0_7(Ld_244) <= f0_7(Gd_244 * Gd_368) && Gi_440 == -1) {
      if (Li_292 < 0) {
         if (Li_40) {
            price_12 = Ask + G_pips_152 * Point;
            ticket_4 = OrderSend(Symbol(), OP_BUYSTOP, Gd_168, price_12, G_slippage_376, price_12 - StopLoss * Point, price_12 + TakeProfit * Point, Gs_nfx_nd_128, Magic, datetime_68,
               Blue);
            if (ticket_4 < 0) {
               Li_316 = TRUE;
               Print("ERROR BUYSTOP : " + f0_3(Ask + Ld_192) + " SL:" + f0_3(Bid + Ld_192 - Ld_60) + " TP:" + f0_3(Ld_228 + Ld_192 + Ld_60));
            } else {
               PlaySound("alert.wav");
               Print("BUYSTOP : " + f0_3(Ask + Ld_192) + " SL:" + f0_3(Bid + Ld_192 - Ld_60) + " TP:" + f0_3(Ld_228 + Ld_192 + Ld_60));
            }
         } else {
            if (Bid - ilow_136>=0 && Gd_400 > 0.0) {
               ticket_4 = OrderSend(Symbol(), OP_BUY, Gd_168, Ask, G_slippage_376, 0, 0, Gs_nfx_nd_128, Magic, datetime_68, Blue);
               if (ticket_4 < 0) {
                  Li_316 = TRUE;
                  Print("ERROR BUY Ask:" + f0_3(Ask) + " SL:" + f0_3(Bid - Ld_60) + " TP:" + f0_3(Ld_228 + Ld_60));
               } else {
                  while (true) {
                     bool_28 = OrderModify(ticket_4, 0, f0_7(Bid - Ld_60), f0_7(Ld_228 + Ld_60), datetime_68, Blue);
                     if (bool_28) break;
                     Li_8 = f0_6();
                     if (!(Li_8)) break;
                  }
                  PlaySound("alert.wav");
                  Print("BUY Ask:" + f0_3(Ask) + " SL:" + f0_3(Bid - Ld_60) + " TP:" + f0_3(Ld_228 + Ld_60));
               }
            }
         }
      } else {
         if (Li_292 > 0) {
            if (Li_40) {
               price_20 = Bid - G_pips_152 * Point;
               ticket_4 = OrderSend(Symbol(), OP_SELLSTOP, Gd_168, price_20, G_slippage_376, price_20 + StopLoss * Point, price_20 - TakeProfit * Point, Gs_nfx_nd_128, Magic, datetime_68,
                  Red);
               if (ticket_4 < 0) {
                  Li_316 = TRUE;
                  Print("ERROR SELLSTOP : " + f0_3(Bid - Ld_192) + " SL:" + f0_3(Ask - Ld_192 + Ld_60) + " TP:" + f0_3(Ld_236 - Ld_192 - Ld_60));
               } else {
                  PlaySound("alert.wav");
                  Print("SELLSTOP : " + f0_3(Bid - Ld_192) + " SL:" + f0_3(Ask - Ld_192 + Ld_60) + " TP:" + f0_3(Ld_236 - Ld_192 - Ld_60));
               }
            } else {
               if (ihigh_128 - Bid>=0 && Gd_400 < 0.0) {
                  ticket_4 = OrderSend(Symbol(), OP_SELL, Gd_168, Bid, G_slippage_376, 0, 0, Gs_nfx_nd_128, Magic, datetime_68, Red);
                  if (ticket_4 < 0) {
                     Li_316 = TRUE;
                     Print("ERROR SELL Bid:" + f0_3(Bid) + " SL:" + f0_3(Ask + Ld_60) + " TP:" + f0_3(Ld_236 - Ld_60));
                  } else {
                     while (true) {
                        bool_28 = OrderModify(ticket_4, 0, f0_7(Ask + Ld_60), f0_7(Ld_236 - Ld_60), datetime_68, Red);
                        if (bool_28) break;
                        Li_8 = f0_6();
                        if (!(Li_8)) break;
                     }
                     PlaySound("alert.wav");
                     Print("SELL Bid:" + f0_3(Bid) + " SL:" + f0_3(Ask + Ld_60) + " TP:" + f0_3(Ld_236 - Ld_60));
                  }
               }
            }
         }
      }
   }
   if (Gi_440 >= 0) Comment("Robot is initializing...");
   else {
      if (Gi_440 == -2) Comment("ERROR -- Instrument " + Symbol() + " prices should have " + Gi_364 + " fraction digits on broker account");
      else {
         Ls_116 = TimeToStr(TimeCurrent()) + " tick:" + f0_8(G_count_448);
         if (Gi_92 || Gi_96) {
            Ls_116 = Ls_116 
               + "\n" 
            + f0_3(Ld_260) + " " + f0_3(Ld_60) + " digits:" + Gi_364 + " " + Gi_440 + " stopLevel:" + f0_3(Ld_176);
            Ls_116 = Ls_116 
               + "\n" 
            + Li_292 + " " + f0_3(ima_152) + " " + f0_3(ima_144) + " " + f0_3(Gd_268) + " exp:" + TimeToStr(datetime_68, TIME_MINUTES) + " numOrders:" + count_304 + " shouldRepeat:" + Li_316;
            Ls_116 = Ls_116 
            + "\ntrailingLimit:" + f0_3(Ld_192) + " trailingDist:" + f0_3(Ld_44) + " trailingGap:" + f0_3(Ld_52) + " useStopOrders:" + Li_40;
         }
         if (f0_7(Ld_244) > f0_7(Gd_244 * Gd_368)) {
            Ls_116 = Ls_116 
               + "\n" 
            + "EA tidak aktif :: Spread terlalu tinggi untuk strategi Scalping ( " + f0_3(Ld_244) + " > " + f0_3(Gd_244 * Gd_368) + " )";
         }
         Comment(Ls_116);
         if (count_304 != 0 || Li_292 != 0 || Gi_96) f0_2(Ls_116);
      }
   }
   if (Li_316) {
      Li_124 = f0_6();
      if (Li_124) f0_4(A_timeframe_0);
   }
}

// 9B1AEE847CFB597942D106A4135D4FE6
int f0_6() {
   return (0);
}

// 2569208C5E61CB15E209FFE323DB48B7
void f0_0(double &Ada_0[30], double &Ada_4[30], int &Aia_8[30], double Ad_12) {
   double Ld_20;
   if (Aia_8[0] == 0 || MathAbs(Bid - Ada_0[0]) >= Ad_12 * Gd_368) {
      for (int Li_28 = 29; Li_28 > 0; Li_28--) {
         Ada_0[Li_28] = Ada_0[Li_28 - 1];
         Ada_4[Li_28] = Ada_4[Li_28 - 1];
         Aia_8[Li_28] = Aia_8[Li_28 - 1];
      }
      Ada_0[0] = Bid;
      Ada_4[0] = Ask;
      Aia_8[0] = GetTickCount();
   }
   Gd_400 = 0;
   Gi_408 = FALSE;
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
      if (Ld_32 < 0.0 && Ld_44 > 0.0 && (Ld_32 < 3.0 * ((-Ad_12) * Gd_368) || Ld_44 > 3.0 * (Ad_12 * Gd_368))) {
         if ((-Ld_32) / Ld_44 < 0.5) {
            Gd_400 = Ld_44;
            Gi_408 = Li_52;
            break;
         }
         if ((-Ld_44) / Ld_32 < 0.5) {
            Gd_400 = Ld_32;
            Gi_408 = Li_40;
         }
      } else {
         if (Ld_44 > 5.0 * (Ad_12 * Gd_368)) {
            Gd_400 = Ld_44;
            Gi_408 = Li_52;
         } else {
            if (Ld_32 < 5.0 * ((-Ad_12) * Gd_368)) {
               Gd_400 = Ld_32;
               Gi_408 = Li_40;
               break;
            }
         }
      }
   }
   if (Gi_408 == FALSE) {
      Gd_412 = 0;
      return;
   }
   Gd_412 = 1000.0 * Gd_400 / Gi_408;
}

// 6ABA3523C7A75AAEA41CC0DEC7953CC5
string f0_3(double Ad_0) {
   return (DoubleToStr(Ad_0, Gi_364));
}

// A9B24A824F70CC1232D1C2BA27039E8D
double f0_7(double Ad_0) {
   return (NormalizeDouble(Ad_0, Gi_364));
}

// D1DDCE31F1A86B3140880F6B1877CBF8
string f0_8(int Ai_0) {
   if (Ai_0 < 10) return ("00" + Ai_0);
   if (Ai_0 < 100) return ("0" + Ai_0);
   return ("" + Ai_0);
}


double f0_1(double Ad_0, double Ad_8) {
   return (MathLog(Ad_8) / MathLog(Ad_0));
}

// 689C35E4872BA754D7230B8ADAA28E48
void f0_2(string As_0) {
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


void f0_5() {
   Gd_652 = MarketInfo(Symbol(), MODE_SPREAD);
   Gd_652 /= 10.0;
   f0_9(Gd_652);
}


void f0_9(double Ad_0) {
   string text_8 = "Spread " + DoubleToStr(Ad_0, 1) + " pips";
   string text_16 = "NFX-ND V 3.2";
   string text_24 = "Lot " + DoubleToStr(Gd_168, 2);
   string text_32 = "Balance " + DoubleToStr(AccountBalance(), 2);
   if (ObjectFind("SpreadIndikatorObj") < 0) {
      ObjectCreate("SpreadIndikatorObj", OBJ_LABEL, 0, 0, 0);
      ObjectSet("SpreadIndikatorObj", OBJPROP_CORNER, 0);
      ObjectSet("SpreadIndikatorObj", OBJPROP_YDISTANCE, 12);
      ObjectSet("SpreadIndikatorObj", OBJPROP_XDISTANCE, 3);
      ObjectSetText("SpreadIndikatorObj", text_8, 20, "Arial", Lime);
      ObjectCreate("EA", OBJ_LABEL, 0, 0, 0);
      ObjectSet("EA", OBJPROP_CORNER, 0);
      ObjectSet("EA", OBJPROP_YDISTANCE, 48);
      ObjectSet("EA", OBJPROP_XDISTANCE, 3);
      ObjectSetText("EA", text_16, 15, "Arial Bold", Red);
      ObjectCreate("EAlot", OBJ_LABEL, 0, 0, 0);
      ObjectSet("EAlot", OBJPROP_CORNER, 0);
      ObjectSet("EAlot", OBJPROP_YDISTANCE, 75);
      ObjectSet("EAlot", OBJPROP_XDISTANCE, 3);
      ObjectSetText("EAlot", text_16, 15, "Arial Bold", Red);
      ObjectCreate("AccBalance", OBJ_LABEL, 0, 0, 0);
      ObjectSet("AccBalance", OBJPROP_CORNER, 0);
      ObjectSet("AccBalance", OBJPROP_YDISTANCE, 102);
      ObjectSet("AccBalance", OBJPROP_XDISTANCE, 3);
      ObjectSetText("AccBalance", text_32, 15, "Arial Bold", Red);
   }
   ObjectSetText("SpreadIndikatorObj", text_8);
   ObjectSetText("EA", text_16);
   ObjectSetText("EAlot", text_24);
   ObjectSetText("AccBalance", text_32);
   WindowRedraw();
}

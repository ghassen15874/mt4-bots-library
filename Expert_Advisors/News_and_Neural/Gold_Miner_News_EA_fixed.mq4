
#property copyright ""
#property link      ""


extern string EA_Setting = "                ------ EA Setting ------";
int G_magic_108 = 23519;
bool Gi_112 = TRUE;
int G_magic_116;
bool Gi_unused_120 = TRUE;
bool Gi_124 = TRUE;
extern bool KeepTrading = TRUE;
bool Gi_132 = TRUE;
bool Gi_136 = TRUE;
extern int Pending_Distane_Pips = 500;
bool Gi_144 = FALSE;
bool Gi_148 = FALSE;
int Gi_152 = 2;
bool Gi_156 = TRUE;
extern int PlaceOrderBeforNews = 5;
extern bool USDnews = TRUE;
extern bool EURnews = FALSE;
extern bool AUDnews = FALSE;
extern bool CADnews = FALSE;
extern bool JPYnews = FALSE;
extern bool GBPnews = FALSE;
extern bool NZDnews = FALSE;
extern bool CHFnews = FALSE;
bool Gi_196 = FALSE;
extern bool IncludeHigh = TRUE;
extern bool IncludeMedium = FALSE;
bool Gi_208 = FALSE;
bool Gi_212 = FALSE;
bool Gi_216 = TRUE;
int Gi_220 = 1;
int Gi_224 = 50;
int Gi_228 = 50;
extern string Trading_Setting = "              ----- Tradeing Setting -----";
int Gi_240 = 1200;
int Gi_244 = 2;
int Gi_248 = 0;
extern double TotalProfit_Target = 1.0;
extern double TotalProfit_Step_Target = 1.0;
int Gi_268 = 90;
extern double LotSize = 0.1;
extern double MaxLot = 30.0;
extern bool AutoLot = TRUE;
extern double Amount_Per_baseLot = 20.0;
int Gi_300 = 0;
int Gi_304 = 0;
int G_slippage_308 = 9;
int Gi_312 = 0;
double Gd_316 = 0.0;
string Gs_unused_324 = "";
double Gd_332 = 0.0;
double Gd_340 = 0.0;
double Gd_348 = 0.0;
int Gi_356 = 0;
double Gd_360 = 0.0;
string Gs_unused_368 = "";
double Gd_376 = 0.0;
double Gd_384 = 0.0;
double Gd_392 = 0.0;
int Gi_400 = 0;
int Gi_404 = 0;
int Gi_unused_408 = 0;
int Gi_unused_412 = 0;
string Gs_unused_416 = " ";
bool Gi_424 = TRUE;
double Gda_428[100];
int Gi_unused_432 = 0;
double G_ask_436 = 0.0;
double G_bid_444 = 0.0;
int Gi_unused_452 = 0;
int Gi_unused_456 = 0;
int Gi_unused_460 = 1;
bool Gi_464 = FALSE;
double Gd_unused_468 = 0.0;
double G_lots_476 = 0.0;
bool Gi_484 = FALSE;
bool Gi_488 = FALSE;
bool Gi_492 = FALSE;
int Gi_496 = 0;
bool Gi_500 = FALSE;
double Gd_504;
double Gd_512;
double Gd_520;
double Gd_528;
int G_count_536 = 0;
int Gi_540;
string Gsa_544[];

// E37F0136AA3FFAF149B351F6A4C948E9
int init() {
   G_bid_444 = Bid;
   G_ask_436 = Ask;
   Gi_540 = TimeCurrent() - 5;
   f0_2();
   if (Gi_112) G_magic_116 = f0_6();
   else G_magic_116 = G_magic_108;
   return (0);
}

// 52D46093050F38C27267BCE42543EF60
int deinit() {
   return (0);
}

// EA2B2676C28C0DB26D39331A336C6B92
int start() {
   string Ls_20;
   int Li_unused_28;
   int Li_unused_32;
   int pos_36;
   bool Li_40;
   int count_44;
   int ticket_48;
   double order_open_price_52;
   int count_60;
   int ticket_64;
   double order_open_price_68;
   double Ld_76;
   int count_84;
   int count_88;
   bool Li_92;
   int icustom_96;
   double price_100;
   double price_108;
   double price_116;
   int Li_124;
   int Li_128;
   double Ld_132;
   double Ld_140;
   double Ld_148;
   string dbl2str_156;
   bool Li_164;
   int index_168;
   bool Li_172;
   string Ls_0 = " ";
   int Li_8 = 1;

   string Ls_12 = "";
   if (IsTradeContextBusy() == TRUE) {
      Li_8 = -1;
      Comment("Trade Context is busy");
   }
   if ((Gi_312 != 0 || Gi_356 != 0 )&& Li_8 == 1) {
      Ls_20 = "Checking Opening Order request ...\n";
      if (Gi_312 != 0) {
         Ls_20 = Ls_20 + "Deal_With_Buy1:" + Gi_312 + "   Buy_Lot1:" + Gd_332 + "  Buy_openprice1:" + Gd_316 + "  Buy_SL1:" + Gd_348 + "  Buy_TP1:" + Gd_340 + "  Buy_Ticket1:" + Gi_400 
         + "\n";
      }
      if (Gi_356 != 0) {
         Ls_20 = Ls_20 + "Deal_With_Sell1:" + Gi_356 + "   Sell_Lot1:" + Gd_376 + "  Sell_openprice1:" + Gd_360 + "  Sell_SL1:" + Gd_392 + "  Sell_TP1:" + Gd_384 + "  Sell_Ticket1:" + Gi_404 
         + "\n";
      }
      Li_8 = 2;
   }
   if (Li_8 == 1 && Gi_484 == FALSE) {
      if (Gi_124 == TRUE) {
         Gi_124 = FALSE;
         Gi_300 = 10 * Gi_300;
         Gi_304 = 10 * Gi_304;
         Gi_unused_460 = 10;
         G_slippage_308 = 10 * G_slippage_308;
         Gi_248 = 10 * Gi_248;
         Pending_Distane_Pips = 10 * Pending_Distane_Pips;
      }
      if (Gi_136 && Gi_144)
         if (f0_0() != 0 && f0_7() != 0) f0_4();
      Li_unused_28 = 0;
      Li_unused_32 = 0;
      pos_36 = OrdersTotal() - 1;
      Li_40 = FALSE;
      count_44 = 0;
      ticket_48 = 0;
      order_open_price_52 = 0;
      count_60 = 0;
      ticket_64 = 0;
      order_open_price_68 = 100000;
      Ld_76 = 0;
      count_84 = 0;
      count_88 = 0;
      for (pos_36 = OrdersTotal() - 1; pos_36 >= 0; pos_36--) {
         int status=OrderSelect(pos_36, SELECT_BY_POS);
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == G_magic_116) {
            Li_40 = TRUE;
            Ld_76 += OrderProfit();
            if (OrderType() == OP_BUY || OrderType() == OP_BUYSTOP) count_44++;
            if ((OrderType() == OP_BUY || OrderType() == OP_BUYSTOP)&& OrderOpenPrice() > order_open_price_52) {
               order_open_price_52 = OrderOpenPrice();
               ticket_48 = OrderTicket();
            }
            if (OrderType() == OP_SELL || OrderType() == OP_SELLSTOP) count_60++;
            if ((OrderType() == OP_SELL || OrderType() == OP_SELLSTOP)&& OrderOpenPrice() < order_open_price_68) {
               order_open_price_68 = OrderOpenPrice();
               ticket_64 = OrderTicket();
            }
            if (OrderType() == OP_BUYSTOP) count_84++;
            if (OrderType() == OP_SELLSTOP) count_88++;
         }
      }
      if (Gi_156) {
         icustom_96 = iCustom(NULL, 0, "FFCal_04", IncludeHigh, IncludeMedium, Gi_208, Gi_212, 1, USDnews, EURnews, GBPnews, NZDnews, JPYnews, AUDnews, CHFnews, CADnews, Gi_196,
            Gi_216, Gi_220, Gi_224, Gi_228, 1, 1);
         if (icustom_96 <= PlaceOrderBeforNews && f0_0() + f0_7() == 0) Li_92 = TRUE;
      } else Li_92 = TRUE;
      if (Li_92) {
         if (Li_40 == FALSE && (KeepTrading == TRUE || Gi_464 == FALSE) && MarketInfo(Symbol(), MODE_SPREAD) <= Gi_240) {
            Gi_464 = TRUE;
            Gd_unused_468 = 0;
            price_100 = NormalizeDouble(Ask, Digits);
            if (Gi_136 == TRUE) {
               if (Gi_148) price_100 += (f0_1() + Pending_Distane_Pips) / 2.0 * Point;
               else price_100 += Pending_Distane_Pips / 2 * Point;
            }
            price_100 = NormalizeDouble(price_100, Digits);
            if (Gi_300 > 0) price_108 = price_100 + Gi_300 * Point;
            else price_108 = 0;
            if (Gi_304 > 0) price_116 = price_100 - Gi_304 * Point;
            else price_116 = 0;
            if (AutoLot == TRUE) {
               Li_124 = 1;
               for (Li_124 = 1; Li_124 <= 3000; Li_124++) {
                  if (AccountBalance() <= Li_124 * Amount_Per_baseLot) {
                     G_lots_476 = Li_124 / 100.0;
                     break;
                  }
               }
            } else G_lots_476 = LotSize;
            if (G_lots_476 < MarketInfo(Symbol(), MODE_MINLOT)) G_lots_476 = MarketInfo(Symbol(), MODE_MINLOT);
            if (G_lots_476 > MarketInfo(Symbol(), MODE_MAXLOT)) G_lots_476 = MarketInfo(Symbol(), MODE_MAXLOT);
            if (G_lots_476 > MaxLot) G_lots_476 = MaxLot;
            if (MarketInfo(Symbol(), MODE_MINLOT) == 0.01) G_lots_476 = NormalizeDouble(G_lots_476, 2);
            if (MarketInfo(Symbol(), MODE_MINLOT) == 0.1) G_lots_476 = NormalizeDouble(G_lots_476, 1);
            Print("Starting new cycle at  AccountBalance:" + AccountBalance() + "   Calculated Lot:" + G_lots_476);
            if (Gi_136 == FALSE) status=OrderSend(Symbol(), OP_BUY, G_lots_476, price_100, G_slippage_308, price_116, price_108, "", G_magic_116, 0, RoyalBlue);
            else {
               Print(f0_1());
               status=OrderSend(Symbol(), OP_BUYSTOP, G_lots_476, price_100, G_slippage_308, price_116, price_108, "", G_magic_116, 0, RoyalBlue);
            }
            price_100 = NormalizeDouble(Bid, Digits);
            if (Gi_136 == TRUE) {
               if (Gi_148) price_100 -= (f0_1() + Pending_Distane_Pips) / 2.0 * Point;
               else price_100 -= Pending_Distane_Pips / 2 * Point;
            }
            price_100 = NormalizeDouble(price_100, Digits);
            if (Gi_300 > 0) price_108 = price_100 - Gi_300 * Point;
            else price_108 = 0;
            if (Gi_304 > 0) price_116 = price_100 + Gi_304 * Point;
            else price_116 = 0;
            if (Gi_136 == FALSE) status=OrderSend(Symbol(), OP_SELL, G_lots_476, price_100, G_slippage_308, price_116, price_108, "", G_magic_116, 0, Red);
            else {
               Print(f0_1());
               status=OrderSend(Symbol(), OP_SELLSTOP, G_lots_476, price_100, G_slippage_308, price_116, price_108, "", G_magic_116, 0, Red);
            }
         } else {
            if (Li_40 != FALSE) {
               Li_128 = 1;
               for (Li_128 = 1; Li_128 <= Gi_244 - count_44 + 1; Li_128++) {
                  status=OrderSelect(ticket_48, SELECT_BY_TICKET);
                  Ld_132 = OrderOpenPrice() + Li_128 * Gi_248 * Point;
                  if ((Ask >= Ld_132 && G_ask_436 < Ld_132 && count_44 + count_60 < Gi_244) || Gi_488 == TRUE) {
                     if (MarketInfo(Symbol(), MODE_SPREAD) <= Gi_240 && count_44 + count_60 < Gi_244) {
                        Gi_488 = FALSE;
                        price_100 = NormalizeDouble(Ask, Digits);
                        if (Gi_300 > 0) price_108 = price_100 + Gi_300 * Point;
                        else price_108 = 0;
                        if (Gi_304 > 0) price_116 = price_100 - Gi_304 * Point;
                        else price_116 = 0;
                        status=OrderSend(Symbol(), OP_BUY, G_lots_476, price_100, G_slippage_308, price_116, price_108, "", G_magic_116, 0, RoyalBlue);
                        continue;
                     }
                     Gi_488 = TRUE;
                  }
               }
               Li_128 = 1;
               for (Li_128 = 1; Li_128 <= Gi_244 - count_60 + 1; Li_128++) {
                  status=OrderSelect(ticket_64, SELECT_BY_TICKET);
                  Ld_132 = OrderOpenPrice() - Li_128 * Gi_248 * Point;
                  if ((Bid <= Ld_132 && G_bid_444 > Ld_132 && count_44 + count_60 < Gi_244) || Gi_492 == TRUE) {
                     if (MarketInfo(Symbol(), MODE_SPREAD) <= Gi_240 && count_44 + count_60 < Gi_244) {
                        Gi_492 = FALSE;
                        price_100 = NormalizeDouble(Bid, Digits);
                        if (Gi_300 > 0) price_108 = price_100 - Gi_300 * Point;
                        else price_108 = 0;
                        if (Gi_304 > 0) price_116 = price_100 + Gi_304 * Point;
                        else price_116 = 0;
                        status=OrderSend(Symbol(), OP_SELL, G_lots_476, price_100, G_slippage_308, price_116, price_108, "", G_magic_116, 0, Red);
                        continue;
                     }
                     Gi_492 = TRUE;
                  }
               }
            }
         }
      }
      Ld_140 = G_lots_476 / 0.01;
      if (f0_0() != 0) {
         if (f0_3()) {
            Ld_148 = f0_5();
            if (!Gi_500) {
               Gd_504 = TotalProfit_Target * Ld_140;
               Gd_520 = Gd_504;
               Gd_528 = TotalProfit_Step_Target * Ld_140;
               Gi_500 = TRUE;
            }
            if (Ld_148 > Gd_504) {
               Gd_504 = Ld_148;
               Print("trade profit  ", Gd_504);
               if (G_count_536 > 0) Gd_512 = Gd_504 - Gd_528;
            }
            if (G_count_536 == 0 && Gd_504 - Gd_520 >= Gd_528) {
               Gd_512 = Gd_504 - Gd_528;
               Print("profit for close  ", Gd_512);
               Print("add step ");
               G_count_536++;
            }
            if (G_count_536 > 0 && Ld_148 <= Gd_512) {
               Gi_484 = TRUE;
               Print("close with profit", Gd_512);
               G_count_536 = 0;
               Gi_500 = FALSE;
            }
         }
      }
      if (Gd_520 == 0.0) dbl2str_156 = "Will be set latter";
      else dbl2str_156 = DoubleToStr(Gd_520, 2);
      Ls_12 = Ls_12 + "Current Series Profit  :" + dbl2str_156 
      + "\n";
      if (KeepTrading) dbl2str_156 = "TRUE";
      else dbl2str_156 = "FALSE";
      Ls_12 = Ls_12 + "KeepTrading set as  :" + dbl2str_156;
      if (count_44 + count_60 - count_84 - count_88 >= Gi_244 && Gi_132 == TRUE) {
         Gi_484 = TRUE;
         Print("Close the cycle due to reaching max trades number");
      }
   }
   if (Gi_484 == TRUE) {
      pos_36 = OrdersTotal() - 1;
      Li_164 = FALSE;
      for (pos_36 = OrdersTotal() - 1; pos_36 >= 0; pos_36--) {
         status=OrderSelect(pos_36, SELECT_BY_POS);
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == G_magic_116) {
            if (OrderType() == OP_BUY) status=OrderClose(OrderTicket(), OrderLots(), NormalizeDouble(MarketInfo(Symbol(), MODE_BID), MarketInfo(Symbol(), MODE_DIGITS)), 1000, Gold);
            if (OrderType() == OP_SELL) status=OrderClose(OrderTicket(), OrderLots(), NormalizeDouble(MarketInfo(Symbol(), MODE_ASK), MarketInfo(Symbol(), MODE_DIGITS)), 1000, Gold);
            if (OrderType() != OP_BUY && OrderType() != OP_SELL) status=OrderDelete(OrderTicket());
            Li_164 = TRUE;
         }
      }
      if (Li_164 == FALSE) {
         Gi_484 = FALSE;
         Gd_unused_468 = 0;
         Gi_488 = FALSE;
         Gi_492 = FALSE;
      }
   }
   Comment(Ls_12);
   if (Gi_424 == TRUE) {
      index_168 = 0;
      Li_172 = FALSE;
      for (index_168 = 0; index_168 < 100; index_168++) {
         if (Gda_428[index_168] != 0.0) {
            status=OrderSelect(Gda_428[index_168], SELECT_BY_TICKET);
            if (OrderCloseTime() == 0) {
               Li_172 = TRUE;
               if (OrderType() == OP_BUY) status=OrderClose(OrderTicket(), OrderLots(), NormalizeDouble(Bid, Digits), G_slippage_308, Gold);
               if (OrderType() == OP_SELL) status=OrderClose(OrderTicket(), OrderLots(), NormalizeDouble(Ask, Digits), G_slippage_308, Gold);
               if (OrderType() != OP_BUY && OrderType() != OP_SELL) status=OrderDelete(OrderTicket());
            } else Gda_428[index_168] = 0;
         }
         if (Li_172 == FALSE) ObjectDelete("Closing_Flag");
      }
      index_168 = 0;
      for (index_168 = 0; index_168 < 100; index_168++) {
         if (Gda_428[index_168] == 0.0 && Gda_428[index_168 + 1] != 0.0) {
            Gda_428[index_168] = Gda_428[index_168 + 1];
            Gda_428[index_168 + 1] = 0;
         }
      }
   }
   if (Time[1] > Gi_496 && Ls_0 != " ") {
      Gi_496 = Time[1];
      Alert(Ls_0);
   }
   G_bid_444 = Bid;
   G_ask_436 = Ask;
   return (0);
}

// 7AA1EC0A310DF29C6D98B0354710655D
int f0_3() {
   int datetime_0 = 0;
   for (int pos_4 = 0; pos_4 < OrdersTotal(); pos_4++) {
      if (OrderSelect(pos_4, SELECT_BY_POS, MODE_TRADES)) {
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == G_magic_116 && OrderType() <= OP_SELL)
            if (OrderOpenTime() > datetime_0 && OrderOpenTime() > Gi_540) datetime_0 = OrderOpenTime();
      }
   }
   if (datetime_0 != 0) {
      if (TimeCurrent() - datetime_0 > Gi_268) return (1);
      return (0);
   }
   return (0);
}

// C9E339AC8E524CA7C6F5AA6D3A63450F
double f0_5() {
   double Ld_ret_0 = 0;
   for (int pos_8 = 0; pos_8 < OrdersTotal(); pos_8++) {
      if (OrderSelect(pos_8, SELECT_BY_POS, MODE_TRADES))
         if (OrderSymbol() == Symbol() && OrderMagicNumber() == G_magic_116 && OrderType() <= OP_SELL) Ld_ret_0 = Ld_ret_0 + OrderProfit() + OrderSwap() + OrderCommission();
   }
   return (Ld_ret_0);
}

// 7BE7D5F97DCC1F37B2FC3B67714D08C8
void f0_4() {
   for (int pos_0 = 0; pos_0 < OrdersTotal(); pos_0++) {
      if (OrderSelect(pos_0, SELECT_BY_POS, MODE_TRADES)) {
         if (OrderSymbol() == Symbol() && OrderType() > OP_SELL)
            if (OrderMagicNumber() == G_magic_116) int status=OrderDelete(OrderTicket());
      }
   }
}

// 33206DE718A258471B12F91D380A844C
int f0_0() {
   int count_0 = 0;
   for (int pos_4 = 0; pos_4 < OrdersTotal(); pos_4++) {
      if (OrderSelect(pos_4, SELECT_BY_POS, MODE_TRADES)) {
         if (OrderSymbol() == Symbol() && OrderType() <= OP_SELL)
            if (OrderMagicNumber() == G_magic_116) count_0++;
      }
   }
   return (count_0);
}

// FCB7A4A47A41232485CDF19AE99F5FE4
int f0_7() {
   int count_0 = 0;
   for (int pos_4 = 0; pos_4 < OrdersTotal(); pos_4++) {
      if (OrderSelect(pos_4, SELECT_BY_POS, MODE_TRADES)) {
         if (OrderSymbol() == Symbol() && OrderType() > OP_SELL)
            if (OrderMagicNumber() == G_magic_116) count_0++;
      }
   }
   return (count_0);
}

// 53EC9730B2742CD8822653DBBCF452EB
double f0_1() {
   double Ld_ret_0 = 0;
   for (int Li_8 = 1; Li_8 <= Gi_152; Li_8++) Ld_ret_0 += (High[Li_8] - Low[Li_8]) / Point;
   Ld_ret_0 /= Gi_152;
   return (Ld_ret_0);
}

// CC280CABE49899B45BCA03607341629A
int f0_6() {
   int Li_ret_0 = 0;
   int arr_size_4 = ArraySize(Gsa_544);
   for (int index_8 = 0; index_8 < arr_size_4; index_8++)
      if (Gsa_544[index_8] == Symbol()) Li_ret_0 = G_magic_108 + index_8;
   return (Li_ret_0);
}

// 7A1A5F3E79FDC91EDF2F5EAD9D66ABB4
void f0_2() {
   int Li_4;
   int file_0 = FileOpenHistory("symbols.raw", FILE_BIN|FILE_READ);
   if (file_0 >= 0) {
      Li_4 = FileSize(file_0) / 1936;
      ArrayResize(Gsa_544, Li_4);
      for (int index_8 = 0; index_8 < Li_4; index_8++) {
         Gsa_544[index_8] = FileReadString(file_0, 12);
         FileSeek(file_0, 1924, SEEK_CUR);
      }
   }
}


#property copyright ""
#property link      ""

#property indicator_separate_window
#property indicator_minimum 0.0
#property indicator_buffers 3
#property indicator_color1 MediumSeaGreen
#property indicator_color2 CornflowerBlue
#property indicator_color3 Red

double G_ibuf_76[];
double G_ibuf_80[];
double G_ibuf_84[];
int Gi_88;
int Gi_92;
int Gi_96;
int Gia_100[2];
int G_timeframe_104;
int Gi_108;
double G_ima_112;
double Gd_120;
bool Gi_136;
bool Gi_140;
string G_symbol_144;
extern int Boss_Level_1 = 0;
extern int Boss_Level_2 = 0;
extern int TriggerDist = 30;
extern bool Show_Boss_Counter_Label = TRUE;
extern bool Show_Time_Conversion_Label = TRUE;
extern bool Use_EMA3_instead_of_price = FALSE;

int init() {
   G_timeframe_104 = Period();
   G_symbol_144 = Symbol();
   SetIndexStyle(0, DRAW_LINE, STYLE_SOLID, 5);
   SetIndexEmptyValue(0, 0);
   SetIndexBuffer(0, G_ibuf_76);
   SetIndexStyle(1, DRAW_LINE, STYLE_SOLID, 5);
   SetIndexEmptyValue(1, 0);
   SetIndexBuffer(1, G_ibuf_80);
   SetIndexStyle(2, DRAW_LINE, STYLE_SOLID, 5);
   SetIndexEmptyValue(2, 0);
   SetIndexBuffer(2, G_ibuf_84);
   IndicatorShortName("Bossilator");
   IndicatorDigits(0);
   Gi_88 = 0;
   Gi_96 = 0;
   Gi_136 = GetLevels(G_timeframe_104, G_symbol_144);
   Gi_140 = TRUE;
   return (0);
}

int Calculate(int Ai_0) {
   G_ima_112 = iMA(G_symbol_144, G_timeframe_104, 800, 0, MODE_SMA, PRICE_CLOSE, Ai_0);
   if (Use_EMA3_instead_of_price) Gd_120 = iMA(G_symbol_144, G_timeframe_104, 3, 0, MODE_EMA, PRICE_CLOSE, Ai_0);
   else Gd_120 = Close[Ai_0];
   Gi_92 = MathRound((Gd_120 - G_ima_112) * Gi_108);
   switch (Gi_88) {
   case -2:
      if (Gi_92 < 0) break;
      Gi_88 = 1;
      break;
   case -1:
      if (Gi_92 > 0) break;
      Gi_88 = 1;
      break;
   case 0:
      Gi_88 = (Gi_92 > 0) + (-2) + 3 * (Gi_92 == 0);
      break;
   case 1:
      Gi_96 = 0;
      Gi_88 = (Gi_92 > TriggerDist) + 1 + (Gi_92 < (-TriggerDist)) * 2;
      break;
   case 2:
      Gi_96 += 1;
      if (Gi_92 > 0) break;
      Gi_96 = 0;
      Gi_88 = 1;
      break;
   case 3:
      Gi_96 += 1;
      if (Gi_92 < 0) break;
      Gi_96 = 0;
      Gi_88 = 1;
   }
   return (0);
}

int start() {
   int Li_12;
   color color_16;
   if (Gi_140) {
      Li_12 = InitStageTwo();
      Gi_140 = FALSE;
   }
   int Li_0 = IndicatorCounted() - 1;
   int Li_4 = Li_0 - 1;
   for (int Li_8 = Li_4; Li_4 > 0; Li_4--) {
      if (Li_8 - Li_4 > 800) Calculate(Li_4);
      if (Gi_96 == 0) {
         G_ibuf_76[Li_4] = 0;
         G_ibuf_80[Li_4] = 0;
         G_ibuf_84[Li_4] = 0;
         color_16 = Gray;
      }
      if (Gi_96 > 0 && Gi_96 < Boss_Level_1) {
         G_ibuf_76[Li_4] = Gi_96;
         G_ibuf_80[Li_4] = 0;
         G_ibuf_84[Li_4] = 0;
         color_16 = MediumSeaGreen;
      }
      if (Gi_96 >= Boss_Level_1 && Gi_96 < Boss_Level_2) {
         G_ibuf_76[Li_4] = 0;
         G_ibuf_80[Li_4] = Gi_96;
         G_ibuf_84[Li_4] = 0;
         color_16 = CornflowerBlue;
      }
      if (Gi_96 >= Boss_Level_2) {
         G_ibuf_76[Li_4] = 0;
         G_ibuf_80[Li_4] = 0;
         G_ibuf_84[Li_4] = Gi_96;
         color_16 = Red;
      }
   }
   if (Show_Boss_Counter_Label == TRUE) ObjectSetText("Lbl_Boss", "BossCount:" + Gi_96, 9, "Arial", color_16);
   if (Show_Time_Conversion_Label == TRUE) ObjectSetText("Lbl_BTime", "BossTime:" + TimeStringFromCandleCount(Gi_96), 9, "Arial", color_16);
   return (1);
}

int deinit() {
   ObjectDelete("Lbl_Boss");
   ObjectDelete("Lbl_BTime");
   return (0);
}

int InitStageTwo() {
   string Ls_0;
   string Ls_8;
   int Li_16;
   if (G_timeframe_104 < PERIOD_H1) Ls_0 = "M" + G_timeframe_104;
   if (G_timeframe_104 >= PERIOD_H1 && G_timeframe_104 < PERIOD_D1) Ls_0 = "H" + (G_timeframe_104 / 60);
   if (G_timeframe_104 >= PERIOD_D1) Ls_0 = "D" + (G_timeframe_104 / 1440);
   if (Boss_Level_1 < 0) Boss_Level_1 = 0;
   if (Boss_Level_2 < 0) Boss_Level_2 = 0;
   if (Boss_Level_1 > Boss_Level_2) {
      Li_16 = Boss_Level_1;
      Boss_Level_1 = Boss_Level_2;
      Boss_Level_2 = Li_16;
   }
   if (Boss_Level_1 == 0 && Boss_Level_2 == 0) {
      if (!Gi_136) {
         Ls_8 = "Bossilator (" + G_symbol_144 + ", " + Ls_0 + "; no user-defined or default levels)";
         Boss_Level_1 = 99999;
         Boss_Level_2 = 99999;
      } else {
         Boss_Level_1 = Gia_100[0];
         Boss_Level_2 = Gia_100[1];
         Ls_8 = "Bossilator (" + G_symbol_144 + ", " + Ls_0 + ", default levels): " + Boss_Level_1 + ", " + Boss_Level_2;
      }
   } else Ls_8 = "Bossilator (" + G_symbol_144 + ", " + Ls_0 + ", user-defined levels): " + Boss_Level_1 + ", " + Boss_Level_2;
   IndicatorShortName(Ls_8);
   ObjectDelete("Lbl_Temp");
   if (Show_Boss_Counter_Label) {
      ObjectCreate("Lbl_Boss", OBJ_LABEL, 0, 0, 0);
      ObjectSet("Lbl_Boss", OBJPROP_CORNER, 1);
      ObjectSet("Lbl_Boss", OBJPROP_XDISTANCE, 25);
      ObjectSet("Lbl_Boss", OBJPROP_YDISTANCE, 5);
   }
   if (Show_Time_Conversion_Label) {
      ObjectCreate("Lbl_BTime", OBJ_LABEL, 0, 0, 0);
      ObjectSet("Lbl_BTime", OBJPROP_CORNER, 1);
      ObjectSet("Lbl_BTime", OBJPROP_XDISTANCE, 25);
      ObjectSet("Lbl_BTime", OBJPROP_YDISTANCE, 20);
   }
   return (0);
}

string TimeStringFromCandleCount(int Ai_0) {
   string Ls_ret_4;
   int Li_24 = Ai_0 * G_timeframe_104;
   int Li_12 = MathFloor(Li_24 / 1440);
   Li_24 = MathMod(Li_24, 1440);
   int Li_16 = MathFloor(Li_24 / 60);
   Li_24 = MathMod(Li_24, 60);
   if (Li_12 > 0) Ls_ret_4 = Li_12 + "d:";
   Ls_ret_4 = Ls_ret_4 + Li_16 + "h:" + Li_24 + "m";
   return (Ls_ret_4);
}

int GetLevels(int Ai_0, string As_4) {
   if (As_4 == "AUDJPY" && Ai_0 == 5) {
      Gia_100[0] = 400;
      Gia_100[1] = 800;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "AUDJPY" && Ai_0 == 60) {
      Gia_100[0] = 0;
      Gia_100[1] = 0;
      Gi_108 = 100;
      return (0);
   }
   if (As_4 == "CADJPY" && Ai_0 == 5) {
      Gia_100[0] = 355;
      Gia_100[1] = 710;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "CADJPY" && Ai_0 == 60) {
      Gia_100[0] = 475;
      Gia_100[1] = 950;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "CHFJPY" && Ai_0 == 5) {
      Gia_100[0] = 310;
      Gia_100[1] = 620;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "CHFJPY" && Ai_0 == 60) {
      Gia_100[0] = 420;
      Gia_100[1] = 840;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "EURJPY" && Ai_0 == 5) {
      Gia_100[0] = 365;
      Gia_100[1] = 730;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "EURJPY" && Ai_0 == 60) {
      Gia_100[0] = 400;
      Gia_100[1] = 800;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "GBPJPY" && Ai_0 == 5) {
      Gia_100[0] = 475;
      Gia_100[1] = 950;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "GBPJPY" && Ai_0 == 60) {
      Gia_100[0] = 450;
      Gia_100[1] = 900;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "NZDJPY" && Ai_0 == 5) {
      Gia_100[0] = 400;
      Gia_100[1] = 800;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "NZDJPY" && Ai_0 == 60) {
      Gia_100[0] = 500;
      Gia_100[1] = 1000;
      Gi_108 = 100;
      return (1);
   }
   if (As_4 == "AUDNZD" && Ai_0 == 5) {
      Gia_100[0] = 302;
      Gia_100[1] = 604;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "AUDNZD" && Ai_0 == 60) {
      Gia_100[0] = 0;
      Gia_100[1] = 0;
      Gi_108 = 10000;
      return (0);
   }
   if (As_4 == "AUDUSD" && Ai_0 == 5) {
      Gia_100[0] = 421;
      Gia_100[1] = 842;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "AUDUSD" && Ai_0 == 60) {
      Gia_100[0] = 500;
      Gia_100[1] = 1000;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURAUD" && Ai_0 == 5) {
      Gia_100[0] = 354;
      Gia_100[1] = 708;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURAUD" && Ai_0 == 60) {
      Gia_100[0] = 500;
      Gia_100[1] = 1000;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURCAD" && Ai_0 == 5) {
      Gia_100[0] = 368;
      Gia_100[1] = 736;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURCAD" && Ai_0 == 60) {
      Gia_100[0] = 475;
      Gia_100[1] = 950;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURCHF" && Ai_0 == 5) {
      Gia_100[0] = 373;
      Gia_100[1] = 746;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURCHF" && Ai_0 == 60) {
      Gia_100[0] = 400;
      Gia_100[1] = 800;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURGBP" && Ai_0 == 5) {
      Gia_100[0] = 338;
      Gia_100[1] = 676;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURGBP" && Ai_0 == 60) {
      Gia_100[0] = 274;
      Gia_100[1] = 548;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURUSD" && Ai_0 == 5) {
      Gia_100[0] = 450;
      Gia_100[1] = 900;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "EURUSD" && Ai_0 == 60) {
      Gia_100[0] = 400;
      Gia_100[1] = 800;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "GBPCAD" && Ai_0 == 5) {
      Gia_100[0] = 252;
      Gia_100[1] = 504;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "GBPCAD" && Ai_0 == 60) {
      Gia_100[0] = 0;
      Gia_100[1] = 0;
      Gi_108 = 10000;
      return (0);
   }
   if (As_4 == "GBPCHF" && Ai_0 == 5) {
      Gia_100[0] = 450;
      Gia_100[1] = 900;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "GBPCHF" && Ai_0 == 60) {
      Gia_100[0] = 500;
      Gia_100[1] = 1000;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "GBPUSD" && Ai_0 == 5) {
      Gia_100[0] = 378;
      Gia_100[1] = 756;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "GBPUSD" && Ai_0 == 60) {
      Gia_100[0] = 450;
      Gia_100[1] = 900;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "NZDUSD" && Ai_0 == 5) {
      Gia_100[0] = 400;
      Gia_100[1] = 800;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "NZDUSD" && Ai_0 == 60) {
      Gia_100[0] = 400;
      Gia_100[1] = 800;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "USDCAD" && Ai_0 == 5) {
      Gia_100[0] = 391;
      Gia_100[1] = 782;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "USDCAD" && Ai_0 == 60) {
      Gia_100[0] = 426;
      Gia_100[1] = 852;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "USDCHF" && Ai_0 == 5) {
      Gia_100[0] = 368;
      Gia_100[1] = 736;
      Gi_108 = 10000;
      return (1);
   }
   if (As_4 == "USDCHF" && Ai_0 == 60) {
      Gia_100[0] = 400;
      Gia_100[1] = 800;
      Gi_108 = 10000;
      return (1);
   }
   if (StringSubstr(As_4, 3, 3) == "JPY") Gi_108 = 100;
   else Gi_108 = 10000;
   return (0);
}

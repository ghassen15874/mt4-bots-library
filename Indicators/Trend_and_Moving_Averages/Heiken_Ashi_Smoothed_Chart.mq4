
#property copyright ""
#property link      ""

#property indicator_chart_window
#property indicator_buffers 4
#property indicator_color1 Olive
#property indicator_color2 Gainsboro
#property indicator_color3 Olive
#property indicator_color4 Gainsboro

extern int MaPeriod = 21;
extern int MaMetod = 1;
extern int MaPeriod2 = 8;
extern int MaMetod2 = 1;
double G_ibuf_92[];
double G_ibuf_96[];
double G_ibuf_100[];
double G_ibuf_104[];
double G_ibuf_108[];
double G_ibuf_112[];
double G_ibuf_116[];
double G_ibuf_120[];
int Gi_124 = 0;

int init() {
   IndicatorBuffers(8);
   SetIndexStyle(0, DRAW_HISTOGRAM, STYLE_SOLID, 1, Olive);
   SetIndexBuffer(0, G_ibuf_92);
   SetIndexStyle(1, DRAW_HISTOGRAM, STYLE_SOLID, 1, Gainsboro);
   SetIndexBuffer(1, G_ibuf_96);
   SetIndexStyle(2, DRAW_HISTOGRAM, STYLE_SOLID, 5, Olive);
   SetIndexBuffer(2, G_ibuf_100);
   SetIndexStyle(3, DRAW_HISTOGRAM, STYLE_SOLID, 5, Gainsboro);
   SetIndexBuffer(3, G_ibuf_104);
   SetIndexDrawBegin(0, 5);
   SetIndexBuffer(0, G_ibuf_92);
   SetIndexBuffer(1, G_ibuf_96);
   SetIndexBuffer(2, G_ibuf_100);
   SetIndexBuffer(3, G_ibuf_104);
   SetIndexBuffer(4, G_ibuf_108);
   SetIndexBuffer(5, G_ibuf_112);
   SetIndexBuffer(6, G_ibuf_116);
   SetIndexBuffer(7, G_ibuf_120);
   return (0);
}

int deinit() {
   return (0);
}

int start() {
   double ima_0;
   double ima_8;
   double ima_16;
   double ima_24;
   double Ld_32;
   double Ld_40;
   double Ld_48;
   double Ld_56;
   if (Bars <= 10) return (0);
   Gi_124 = IndicatorCounted();
   if (Gi_124 < 0) return (-1);
   if (Gi_124 > 0) Gi_124--;
   for (int Li_64 = Bars - Gi_124 - 1; Li_64 >= 0; Li_64--) {
      ima_0 = iMA(NULL, 0, MaPeriod, 0, MaMetod, PRICE_CLOSE, Li_64);
      ima_8 = iMA(NULL, 0, MaPeriod, 0, MaMetod, PRICE_LOW, Li_64);
      ima_16 = iMA(NULL, 0, MaPeriod, 0, MaMetod, PRICE_OPEN, Li_64);
      ima_24 = iMA(NULL, 0, MaPeriod, 0, MaMetod, PRICE_HIGH, Li_64);
      Ld_32 = (G_ibuf_108[Li_64 + 1] + (G_ibuf_112[Li_64 + 1])) / 3.0;
      Ld_56 = (ima_0 + ima_24 + ima_16 + ima_8) / 4.0;
      Ld_40 = MathMax(ima_24, MathMax(Ld_32, Ld_56));
      Ld_48 = MathMin(ima_16, MathMin(Ld_32, Ld_56));
      if (Ld_32 < Ld_56) {
         G_ibuf_116[Li_64] = Ld_48;
         G_ibuf_120[Li_64] = Ld_40;
      } else {
         G_ibuf_116[Li_64] = Ld_40;
         G_ibuf_120[Li_64] = Ld_48;
      }
      G_ibuf_108[Li_64] = Ld_32;
      G_ibuf_112[Li_64] = Ld_56;
   }
   for (int Li_68 = 0; Li_68 < Bars; Li_68++) G_ibuf_92[Li_68] = iMAOnArray(G_ibuf_116, Bars, MaPeriod2, 0, MaMetod2, Li_68);
   for (Li_68 = 0; Li_68 < Bars; Li_68++) G_ibuf_96[Li_68] = iMAOnArray(G_ibuf_120, Bars, MaPeriod2, 0, MaMetod2, Li_68);
   for (Li_68 = 0; Li_68 < Bars; Li_68++) G_ibuf_100[Li_68] = iMAOnArray(G_ibuf_108, Bars, MaPeriod2, 0, MaMetod2, Li_68);
   for (Li_68 = 0; Li_68 < Bars; Li_68++) G_ibuf_104[Li_68] = iMAOnArray(G_ibuf_112, Bars, MaPeriod2, 0, MaMetod2, Li_68);
   return (0);
}


#property copyright ""
#property link      ""

#property indicator_chart_window
#property indicator_buffers 6
#property indicator_color1 Red
#property indicator_color2 Orange
#property indicator_color3 Blue
#property indicator_color4 MediumSeaGreen
#property indicator_color5 Red
#property indicator_color6 White

extern int MA_Period=10;
extern double Percent=0.3;

double UpperBand;
double LowerBand;

double ExtMapBuffer1[];
double ExtMapBuffer2[];
double ExtMapBuffer3[];
double ExtMapBuffer4[];
double ExtMapBuffer5[];
double ExtMapBuffer6[];

int ExtCountedBars=0;

int init()
  {
   int    draw_begin;
   string short_name;

UpperBand=(1+Percent/100);
LowerBand=1-Percent/100;

   SetIndexStyle(0,DRAW_LINE);
   IndicatorDigits(MarketInfo(Symbol(),MODE_DIGITS));
   if(MA_Period<2) MA_Period=13;
   draw_begin=MA_Period-1;

   IndicatorShortName(short_name+MA_Period+")");
   SetIndexDrawBegin(0,draw_begin);

   SetIndexBuffer(0,ExtMapBuffer1);
   SetIndexBuffer(1,ExtMapBuffer2);
   SetIndexBuffer(2,ExtMapBuffer3);
   SetIndexBuffer(3,ExtMapBuffer4);
   SetIndexBuffer(4,ExtMapBuffer5);
   SetIndexBuffer(5,ExtMapBuffer6);
   return(0);
  }


int start()
  {
   if(Bars<=MA_Period) return(0);
   ExtCountedBars=IndicatorCounted();
   if (ExtCountedBars<0) return(-1);
   if (ExtCountedBars>0) ExtCountedBars--;

  {
   double SumOpen=0;
   double SumHigh=0;
   double SumLow=0;
   int    i,pos=Bars-ExtCountedBars-1;
   if(pos<MA_Period) pos=MA_Period;
   for(i=1;i<MA_Period;i++,pos--)
      SumOpen+=Open[pos];
      SumHigh+=High[pos];
      SumLow+=Low[pos+1];

   while(pos>=0)
     {
      SumOpen+=Open[pos];
      ExtMapBuffer1[pos]=(SumOpen/MA_Period)*UpperBand;  
      ExtMapBuffer2[pos]=(SumOpen/MA_Period)*LowerBand;
	   SumOpen-=Open[pos+MA_Period-1];
	   
      SumLow+=Low[pos+1]; 
      ExtMapBuffer3[pos]=(SumLow/MA_Period)*LowerBand;
	   SumLow-=Low[pos+MA_Period-1+1];  	   	   
 	   pos--;
     }

   if(ExtCountedBars<1)
      for(i=1;i<MA_Period;i++) ExtMapBuffer1[Bars-i]=0;
  }

return(0);
}






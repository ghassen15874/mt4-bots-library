#property copyright "" 
#property link      "" 

#property indicator_separate_window 
#property indicator_buffers 1 

#property indicator_color1 Orange 
#property indicator_level1 0

double TS[];

int init() 
  { 
   IndicatorBuffers(1);  

   IndicatorShortName("TrendStrength"); 
    
   SetIndexBuffer(0,TS); 
   SetIndexStyle(0, DRAW_LINE, STYLE_SOLID, 1, Orange); 
   SetIndexDrawBegin(0,2); 
   SetIndexLabel(0,"TrendStrength");   
   return(0); 
  } 

int deinit() 
  { 
   return(0); 
  } 

int start() 
  { 
   int    shift,counted_bars=IndicatorCounted(); 
   double ma1, ma2, ma3, ma4, ma5, ma6, ma7, ma8, ma9, tmp; 
     if(counted_bars<0) return(-1); 
     if(counted_bars>0) counted_bars--; 

   shift=Bars-1; 
   while(shift>=0) 
     {
   tmp=iMA(NULL,0,5,0,MODE_SMA,PRICE_CLOSE,shift);     
   ma1=tmp-iMA(NULL,0,10,0,MODE_SMA,PRICE_CLOSE,shift); 
   ma2=tmp-iMA(NULL,0,20,0,MODE_SMA,PRICE_CLOSE,shift); 
   ma3=tmp-iMA(NULL,0,30,0,MODE_SMA,PRICE_CLOSE,shift); 
   ma4=tmp-iMA(NULL,0,40,0,MODE_SMA,PRICE_CLOSE,shift);  
   ma5=tmp-iMA(NULL,0,50,0,MODE_SMA,PRICE_CLOSE,shift);
   ma6=tmp-iMA(NULL,0,60,0,MODE_SMA,PRICE_CLOSE,shift);
   ma7=tmp-iMA(NULL,0,70,0,MODE_SMA,PRICE_CLOSE,shift);
   ma8=tmp-iMA(NULL,0,80,0,MODE_SMA,PRICE_CLOSE,shift);
   ma9=tmp-iMA(NULL,0,90,0,MODE_SMA,PRICE_CLOSE,shift);         
         
   TS[shift]=(ma1+ma2+ma3+ma4+ma5+ma6+ma7+ma8+ma9)/9;
        
     shift--; 
     } 
         
   return(0); 
  } 


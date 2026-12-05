
#property indicator_chart_window
#property indicator_buffers 2


#property indicator_color1 Lime
#property indicator_color2 Red


double Buffer1[]; 
double Buffer2[]; 

extern int    RSISlow=14;
extern int    RSIFast=7;
extern ENUM_APPLIED_PRICE    RSIType=0;

int init()
  {
   
   SetIndexStyle(0,DRAW_ARROW);
   SetIndexBuffer(0, Buffer1);
   SetIndexArrow(0,233);  
   
   SetIndexStyle(1,DRAW_ARROW);
   SetIndexBuffer(1, Buffer2);
   SetIndexArrow(1,234); 
   return(0);
  }

int deinit()
  {
   int i;
   
   for( i=0; i<Bars; i++ ) Buffer1[i]=0;
   for( i=0; i<Bars; i++ ) Buffer2[i]=0;
  return(0);
  }


int start()
  {
   int      pos=Bars-100; 
   int      ctr=0;
   
   double p=Point();
   
   double  pRSI4=0,  RSI4=0;
   double  pRSI7=0,  RSI7=0;
 
   
   while(pos>=1)
     {
      if(RSIType==0)
        {
          RSI4=iRSI(Symbol(),0,RSIFast,RSIType,pos+0);
         pRSI4=iRSI(Symbol(),0,RSIFast,RSIType,pos+1);
          RSI7=iRSI(Symbol(),0,RSISlow,RSIType,pos+0);
         pRSI7=iRSI(Symbol(),0,RSISlow,RSIType,pos+1);
        }
         else
        {
          RSI4=iRSI(Symbol(),0,RSIFast,RSIType,pos+1);
         pRSI4=iRSI(Symbol(),0,RSIFast,RSIType,pos+2);
          RSI7=iRSI(Symbol(),0,RSISlow,RSIType,pos+1);
         pRSI7=iRSI(Symbol(),0,RSISlow,RSIType,pos+2);
        }

      if(pRSI4<pRSI7 && RSI4>RSI7) {Buffer1[pos]= Low[pos]-(2*p);} 
      if(pRSI4>pRSI7 && RSI4<RSI7) {Buffer2[pos]=High[pos]+(2*p);} 
 	   pos--;
     }

   return(0);
  }
//+------------------------------------------------------------------+
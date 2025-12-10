// ************************************************
// *** Project Name: reytick.mq5                ***
// *** License: Copyright 2025, MetaQuotes Ltd. ***
// *** URL: https://www.mql5.com/reytick        ***    
// ************************************************

// ************************************
// *** Author: Eduardo Pozos Huerta ***
// *** Date: 10/12/2025             ***
// *** Update: 10/12/2025           ***
// ************************************

// ***********************
// *** Include Headers ***
// ***********************

#include "../utils.mqh"

// ************************************
// *** Get Tick Volatility Function ***
// ************************************

double get_tick_volatility(int window_ms = 100) {
   
   MqlTick tick_array[];
   
   double start = GetMicrosecondCount() - window_ms;
   
   int received = CopyTicks(symbol_name, tick_array, COPY_TICKS_INFO, 200, Min_Tick_Volatility);
   
   if (received == -1) return -1.0;
   
   double window_sec = window_ms / 1000.0;
   
   double ret = received / 0.1;
   
   Print(ret);
   
   return ret;
}
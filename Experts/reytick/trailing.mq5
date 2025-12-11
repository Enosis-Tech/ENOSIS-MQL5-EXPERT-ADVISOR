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

// **************************
// *** Trailing Stop Long ***
// **************************

double trailing_stop_long(double max_price) {
   return max_price * (1 - Max_Risk_Percent);
}

// ***************************
// *** Trailing Stop Short ***
// ***************************

double trailing_stop_short(double min_price) {
   return min_price * (1 + Max_Risk_Percent);
}
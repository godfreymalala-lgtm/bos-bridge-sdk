//+------------------------------------------------------------------+
//|                                        BOS_ADR_Session_Panel.mq5 |
//|                                   Copyright 2026, BOS Bridge     |
//|                                       https://bos-bridge.co.ke   |
//+------------------------------------------------------------------+
#property copyright "Copyright 2026, BOS Bridge (https://bos-bridge.co.ke)"
#property link      "https://bos-bridge.co.ke"
#property version   "1.00"
#property description "14-Day Average Daily Range (ADR) Exhaustion & UTC Session Strength Panel."
#property description "Avoid chasing overextended breakouts once >= 75% of 14-day ADR is consumed."
#property indicator_chart_window
#property indicator_plots 0

input int    ADRPeriod          = 14;             // ADR Lookback Days (Default 14)
input double ExhaustionWarnPct  = 65.0;           // Caution Threshold (% of ADR)
input double ExhaustionBlockPct = 75.0;           // Exhausted Threshold (% of ADR)
input int    PanelCorner        = CORNER_LEFT_UPPER; // Chart Corner
input int    OffsetX            = 14;             // Horizontal Offset (px)
input int    OffsetY            = 28;             // Vertical Offset (px)

string Prefix = "BOS_ADR_";

int OnInit()
{
   EventSetTimer(1);
   DrawPanel();
   return(INIT_SUCCEEDED);
}

void OnDeinit(const int reason)
{
   EventKillTimer();
   ObjectsDeleteAll(0, Prefix);
   ChartRedraw(0);
}

int OnCalculate(const int rates_total,
                const int prev_calculated,
                const datetime &time[],
                const double &open[],
                const double &high[],
                const double &low[],
                const double &close[],
                const long &tick_volume[],
                const long &volume[],
                const int &spread[])
{
   DrawPanel();
   return(rates_total);
}

void OnTimer()
{
   DrawPanel();
}

double CalcADR14(string sym, int days)
{
   double sum = 0.0;
   int cnt = 0;
   for(int i = 1; i <= days; i++)
   {
      double h = iHigh(sym, PERIOD_D1, i);
      double l = iLow(sym, PERIOD_D1, i);
      if(h > l && l > 0.0)
      {
         sum += (h - l);
         cnt++;
      }
   }
   return (cnt > 0) ? (sum / cnt) : 0.0;
}

string GetUTCSession(int hr)
{
   if(hr >= 0 && hr <= 7)   return "ASIAN (00-07 UTC)";
   if(hr >= 8 && hr <= 12)  return "LONDON (08-12 UTC)";
   if(hr >= 13 && hr <= 21) return "NEW YORK (13-21 UTC)";
   return "ROLLOVER (22-23 UTC)";
}

void SetLabel(string name, string text, int x, int y, color clr, int fontSize = 9, bool bold = false)
{
   if(ObjectFind(0, name) < 0)
   {
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_CORNER, PanelCorner);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
   }
   ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
   ObjectSetString(0, name, OBJPROP_FONT, bold ? "Arial Bold" : "Consolas");
   ObjectSetInteger(0, name, OBJPROP_FONTSIZE, fontSize);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
}

void DrawPanel()
{
   string sym = _Symbol;
   double pt  = SymbolInfoDouble(sym, SYMBOL_POINT);
   int    dg  = (int)SymbolInfoInteger(sym, SYMBOL_DIGITS);
   double pip = (dg == 3 || dg == 5) ? pt * 10.0 : pt;

   double adr = CalcADR14(sym, ADRPeriod);
   double todayHi = iHigh(sym, PERIOD_D1, 0);
   double todayLo = iLow(sym, PERIOD_D1, 0);
   double todayRng = MathMax(0.0, todayHi - todayLo);

   double pct = (adr > 0.0) ? ((todayRng / adr) * 100.0) : 0.0;
   double adrPips   = (pip > 0.0) ? (adr / pip) : 0.0;
   double todayPips = (pip > 0.0) ? (todayRng / pip) : 0.0;
   double remPips   = MathMax(0.0, adrPips - todayPips);
   long   spreadPts = SymbolInfoInteger(sym, SYMBOL_SPREAD);

   MqlDateTime dt;
   TimeToStruct(TimeGMT(), dt);
   string sess = GetUTCSession(dt.hour);

   color stateClr = clrLimeGreen;
   string stateTxt = "FRESH RANGE (<" + DoubleToString(ExhaustionWarnPct, 0) + "%) — IDEAL";
   if(pct >= ExhaustionBlockPct)
   {
      stateClr = clrTomato;
      stateTxt = "EXHAUSTED (>=" + DoubleToString(ExhaustionBlockPct, 0) + "%) — AVOID CHASING";
   }
   else if(pct >= ExhaustionWarnPct)
   {
      stateClr = clrGold;
      stateTxt = "STRETCHED (" + DoubleToString(ExhaustionWarnPct, 0) + "-" + DoubleToString(ExhaustionBlockPct, 0) + "%) — CAUTION";
   }

   string bg = Prefix + "BG";
   if(ObjectFind(0, bg) < 0)
   {
      ObjectCreate(0, bg, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, bg, OBJPROP_CORNER, PanelCorner);
      ObjectSetInteger(0, bg, OBJPROP_BGCOLOR, C'15,23,42');
      ObjectSetInteger(0, bg, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, bg, OBJPROP_BORDER_COLOR, C'51,65,85');
      ObjectSetInteger(0, bg, OBJPROP_BACK, false);
      ObjectSetInteger(0, bg, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, bg, OBJPROP_HIDDEN, true);
   }
   ObjectSetInteger(0, bg, OBJPROP_XDISTANCE, OffsetX);
   ObjectSetInteger(0, bg, OBJPROP_YDISTANCE, OffsetY);
   ObjectSetInteger(0, bg, OBJPROP_XSIZE, 330);
   ObjectSetInteger(0, bg, OBJPROP_YSIZE, 142);

   int x = OffsetX + 12;
   int y = OffsetY + 10;
   SetLabel(Prefix + "L1", "BOS BRIDGE • 14D ADR & SESSION PANEL", x, y, clrDeepSkyBlue, 9, true);
   SetLabel(Prefix + "L2", StringFormat("Symbol: %s | Spread: %d pts", sym, spreadPts), x, y + 20, clrWhiteSmoke, 9, false);
   SetLabel(Prefix + "L3", StringFormat("14D ADR: %.1f pips | Today: %.1f pips", adrPips, todayPips), x, y + 38, clrSilver, 9, false);
   SetLabel(Prefix + "L4", StringFormat("ADR Used: %.1f%% | Remaining: %.1f pips", pct, remPips), x, y + 56, stateClr, 9, true);
   SetLabel(Prefix + "L5", stateTxt, x, y + 74, stateClr, 8, true);
   SetLabel(Prefix + "L6", "Session: " + sess, x, y + 94, clrAquamarine, 9, false);
   SetLabel(Prefix + "L7", "Automation & SDK: bos-bridge.co.ke", x, y + 112, clrSlateGray, 8, false);
   ChartRedraw(0);
}
//+------------------------------------------------------------------+
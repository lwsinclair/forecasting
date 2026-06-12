options obs=100 nocenter pagesize=150 linesize=256;

/* Mock monthly Short-Term Departures (STD) data 1976-2011
   Modelled on Australian ABS monthly travel series patterns:
   trend + seasonal + noise, monthly Jan 1976 - Jul 2011 */
data arrdep;
  format date mmyys.;
  do i = 1 to 427;
    date = intnx('month', '01jan1976'd, i-1);
    /* Base trend + seasonal + irregular */
    trend  = 200 + 0.8*i;
    season = 60*sin(2*3.14159*(i/12));
    noise  = 10*(sin(i*0.37) + cos(i*0.71));
    std = round(trend + season + noise, 1);
    /* also supply STA (arrivals ~ 95% of departures) */
    sta = round(0.95*std + 5*sin(2*3.14159*(i/12 + 0.1)), 1);
    moy = month(date);
    /* month dummies */
    jan = (moy=1); feb = (moy=2); mar = (moy=3);
    apr = (moy=4); may = (moy=5); jun = (moy=6);
    jul = (moy=7); aug = (moy=8); sep = (moy=9);
    oct = (moy=10); nov = (moy=11); dec = (moy=12);
    drop i trend season noise;
    output;
  end;
run;

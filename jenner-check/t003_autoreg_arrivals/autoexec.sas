options obs=100 nocenter pagesize=150 linesize=256;

/* Mock monthly Short-Term Arrivals (STA) & Departures (STD) data 1976-2011
   Australian ABS monthly travel series — arrivals driven by lagged departures */
data new2_arrdep;
  format date mmyys.;
  do i = 1 to 100;
    date = intnx('month', '01jan1976'd, i-1);
    trend  = 200 + 0.8*i;
    season = 60*sin(2*3.14159*(i/12));
    noise  = 8*(sin(i*0.37) + cos(i*0.71));
    std = round(trend + season + noise, 1);
    /* Arrivals slightly lagged behind departures */
    sta = round(0.95*std + 4*sin(2*3.14159*(i/12 + 0.1)) + 3*noise/8, 1);
    log_std  = log(std);
    log_sta  = log(sta);
    log_stdlag1 = lag1(log_std);
    log_stdlag2 = lag2(log_std);
    log_stdlag3 = lag3(log_std);
    log_stdlag4 = lag4(log_std);
    label log_std="Log e of STD" log_sta="Log e of STA";
    drop trend season noise i;
    output;
  end;
run;

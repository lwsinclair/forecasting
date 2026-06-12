/* BasicSASForecasting.sas — PROC ARIMA section
   Short-Term Departures: ARIMA(0,1,1)(12) seasonal model
   Source: mpjcoomes/forecasting/BasicSASForecasting.sas lines 47-77
   Adaptation: TSWORK.ARRDEP replaced with inline mock data (autoexec.sas) */

data arrdep_arima;
    set arrdep;
    log_std = log(std);
    year = year(date);
    rename std = std1;
    label log_std="Log e of STD" std1="Short-Term departures";
    drop jan feb mar apr may jun jul aug sep oct nov dec moy;
run;

proc arima data=arrdep_arima;
    identify var=log_std(1,12) nlag=48 clear;
    estimate p=(3) q=(1)(12) noconstant;
    forecast id=date interval=month printall lead=24 out=arima;
run; quit;

proc print data=arima(obs=10);
    var date log_std forecast residual l95 u95;
    title "ARIMA Forecast Output (first 10 rows)";
run;

/* Summary statistics on the forecast */
proc means data=arima n mean min max;
    var forecast l95 u95;
    title "ARIMA Forecast Summary Statistics";
run;

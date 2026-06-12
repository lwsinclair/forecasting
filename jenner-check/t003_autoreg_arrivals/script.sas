/* BasicSASForecasting.sas — PROC AUTOREG dynamic regression section
   Short-Term Arrivals predicted by lagged Short-Term Departures
   Source: mpjcoomes/forecasting/BasicSASForecasting.sas lines 402-405
   Adaptation: TSWORK.ARRDEP replaced with inline mock data (autoexec.sas) */

proc autoreg data=new2_arrdep;
    model log_sta = log_std log_stdlag1 log_stdlag3 log_stdlag4
          / nlag=(1 4 12) maxiter=1000;
    output out=autoregression residual=autreg_res predicted=autoreg_pred
           lclm=autoreg_lclm uclm=autoreg_uclm;
run;

proc print data=autoregression(obs=10);
    var date log_sta autoreg_pred autreg_res;
    title "AUTOREG Fitted Values and Residuals (first 10 obs)";
run;

proc means data=autoregression n mean stddev;
    var autreg_res;
    title "AUTOREG Residual Summary";
run;

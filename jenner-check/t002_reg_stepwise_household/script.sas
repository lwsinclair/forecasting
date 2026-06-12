/* BasicSASForecasting.sas — PROC REG stepwise section for household goods
   Source: mpjcoomes/forecasting/BasicSASForecasting.sas lines 146-166
   Adaptation: TSWORK.HOUSEHOLD replaced with inline mock data (autoexec.sas);
   ARIMA output dataset replaced with in-line month/dummy construction */

/* Build regression input dataset (mirrors lines 146-162 of original script) */
data reg_input;
    set household;
    month = _n_;
    month_number = month(date);
    if month_number = 1  then jan=1; else jan=0;
    if month_number = 2  then feb=1; else feb=0;
    if month_number = 3  then mar=1; else mar=0;
    if month_number = 4  then apr=1; else apr=0;
    if month_number = 5  then may=1; else may=0;
    if month_number = 6  then jun=1; else jun=0;
    if month_number = 7  then jul=1; else jul=0;
    if month_number = 8  then aug=1; else aug=0;
    if month_number = 9  then sep=1; else sep=0;
    if month_number = 10 then oct=1; else oct=0;
    if month_number = 11 then nov=1; else nov=0;
run;

/* Stepwise regression with diagnostics (original lines 163-166) */
proc reg data=reg_input outest=est outvif
    plots(only)=(fit diagnostics(stats=all) observedbypredicted
                 residualbypredicted qqplot residualhistogram);
    model hg_retail_log = month jan feb mar apr may jun jul aug sep oct nov
          / selection=stepwise dw tol vif edf aic bic cp sbc;
    output out=regression residual=reg_res predicted=reg_pred
           stdi=stdi lcl=reg_lcl ucl=reg_ucl;
run; quit;

proc print data=est noobs;
    title "Stepwise Regression Parameter Estimates";
run;

proc means data=regression n mean stddev min max;
    var reg_res reg_pred;
    title "Regression Residuals and Predicted Values Summary";
run;

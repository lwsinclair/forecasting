options obs=100 nocenter pagesize=150 linesize=256;

/* Mock monthly Household Goods Retail Turnover data Mar 1982 - Oct 2011
   (Australian ABS series): trend + seasonal + multiplicative growth */
data household;
  format date mmyys.;
  do i = 1 to 100;
    date = intnx('month', '01mar1982'd, i-1);
    /* Increasing trend with multiplicative seasonal pattern */
    trend     = 1200 + 8*i;
    season    = 0.12*trend*sin(2*3.14159*(i/12));
    noise     = 15*(sin(i*0.41) + cos(i*0.83));
    hg_retail = round(trend + season + noise, 1);
    hg_retail_log  = log(hg_retail);
    hg_retail_sqrt = sqrt(hg_retail);
    label hg_retail = 'Household goods turnover ($millions)'
          hg_retail_log  = 'Household goods turnover (LOG)'
          hg_retail_sqrt = 'Household goods turnover (SQRT)';
    drop i trend season noise;
    output;
  end;
run;

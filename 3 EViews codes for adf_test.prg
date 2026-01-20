' ADF test

matrix(4,6) mout1
matrix(4,6) mout2

For !s=1 to 6

rec!s.uroot(adf,exog=trend,lag=1,save=out) 
freeze(table!s) out
mout1(1,!s)=table!s(6,2)
delete table!s

gdp!s.uroot(adf,exog=trend,lag=1,save=out) 
freeze(table!s) out
mout1(2,!s)=table!s(6,2)
delete table!s

fdi!s.uroot(adf,exog=trend,lag=1,save=out) 
freeze(table!s) out
mout1(3,!s)=table!s(6,2)
delete table!s

to!s.uroot(adf,exog=trend,lag=1,save=out) 
freeze(table!s) out
mout1(4,!s)=table!s(6,2)
delete table!s

equation eq1.ls d(rec!s) rec!s(-1) d(rec!s(-1)) c @trend
scalar adf1=eq1.@tstats(1)   
mout2(1,!s)=adf1

equation eq2.ls d(gdp!s) gdp!s(-1) d(gdp!s(-1)) c @trend
scalar adf2=eq2.@tstats(1)   
mout2(2,!s)=adf2

equation eq3.ls d(fdi!s) fdi!s(-1) d(fdi!s(-1)) c @trend
scalar adf3=eq3.@tstats(1)   
mout2(3,!s)=adf3

equation eq4.ls d(to!s) to!s(-1) d(to!s(-1)) c @trend
scalar adf4=eq4.@tstats(1)   
mout2(4,!s)=adf4

next



' SUR_ADF test

matrix(4,6) mout1
matrix(4,6) mout2

For !s=1 to 4

if !s=1 then
series y1=rec1
series y2=rec2
series y3=rec3
series y4=rec4
series y5=rec5
series y6=rec6
endif

if !s=2 then
series y1=gdp1
series y2=gdp2
series y3=gdp3
series y4=gdp4
series y5=gdp5
series y6=gdp6
endif

if !s=3 then
series y1=fdi1
series y2=fdi2
series y3=fdi3
series y4=fdi4
series y5=fdi5
series y6=fdi6
endif

if !s=4 then
series y1=to1
series y2=to2
series y3=to3
series y4=to4
series y5=to5
series y6=to6
endif

system ss1
ss1.append d(y1)=c(11)+c(12)*@trend+c(13)*y1(-1)+c(14)*d(y1(-1))  
ss1.append d(y2)=c(21)+c(22)*@trend+c(23)*y2(-1)+c(24)*d(y2(-1))  
ss1.append d(y3)=c(31)+c(32)*@trend+c(33)*y3(-1)+c(34)*d(y3(-1))  
ss1.append d(y4)=c(41)+c(42)*@trend+c(43)*y4(-1)+c(44)*d(y4(-1))  
ss1.append d(y5)=c(51)+c(52)*@trend+c(53)*y5(-1)+c(55)*d(y5(-1))  
ss1.append d(y6)=c(61)+c(62)*@trend+c(63)*y6(-1)+c(64)*d(y6(-1))  
ss1.ls
freeze(table1!s) ss1.results
mout1(!s,1)=table1!s(12,4)
mout1(!s,2)=table1!s(16,4)
mout1(!s,3)=table1!s(20,4)
mout1(!s,4)=table1!s(24,4)
mout1(!s,5)=table1!s(28,4)
mout1(!s,6)=table1!s(32,4)

system ss2
ss2.append d(y1)=c(11)+c(12)*@trend+c(13)*y1(-1)+c(14)*d(y1(-1))  
ss2.append d(y2)=c(21)+c(22)*@trend+c(23)*y2(-1)+c(24)*d(y2(-1))  
ss2.append d(y3)=c(31)+c(32)*@trend+c(33)*y3(-1)+c(34)*d(y3(-1))  
ss2.append d(y4)=c(41)+c(42)*@trend+c(43)*y4(-1)+c(44)*d(y4(-1))  
ss2.append d(y5)=c(51)+c(52)*@trend+c(53)*y5(-1)+c(55)*d(y5(-1))  
ss2.append d(y6)=c(61)+c(62)*@trend+c(63)*y6(-1)+c(64)*d(y6(-1))  
ss2.sur
freeze(table2!s) ss2.results
mout2(!s,1)=table2!s(13,4)
mout2(!s,2)=table2!s(17,4)
mout2(!s,3)=table2!s(21,4)
mout2(!s,4)=table2!s(25,4)
mout2(!s,5)=table2!s(29,4)
mout2(!s,6)=table2!s(33,4)

next


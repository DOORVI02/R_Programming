#INFINITY
foo<-Inf
foo
bar<-c(3401,Inf,3.1,-555.0,Inf,43)
bar
baz<-90000^100
baz

#NEGATIVE INFINNITY
qux<-c(-42,565,-Inf,-Inf,-Inf,-45632.3)
qux

#ALGEBRAIC OPERATION ON Inf
#multiplying to infinity
Inf*-9
Inf*8
#adding to infinity
Inf+1
Inf+Inf
#subtracting from infinity
Inf-8
Inf-Inf
#dividing infinity
Inf/-2
Inf/3
#dividing from infinity
2/Inf
-3/Inf
#dividing from 0
Inf/0
59/0

#CHECKING FOR INFINITY USING is.infinite() and is.finite()
is.infinite(qux)
is.finite(qux)

#RELATIONAL OPERATION ON INFINITY
-Inf<Inf
Inf>Inf
qux==Inf
qux==-Inf




#NaN
foo<-NaN
foo
bar<-c(NaN,54.3,-2,NaN,90094.123,-Inf,55)
bar

#ALGEBRAIC OPERATION ON NaN
#addition
-Inf+Inf
Inf/Inf
0/0
NaN+1
2+6*(4-4)/0
3.5^(-Inf/Inf)

#CHECKING FOR NaN using is.nan()
is.nan(bar)
!is.nan(bar)

#NA
#creating an object containing NA
foo<-c("character","a",NA,"with","string",NA)
foo
bar<-factor(c("blue",NA,NA,"blue","green",NA,"red","red",NA,"green"))
bar
baz<-matrix(c(1:3,NA,5,6,NA,8,NA),nrow=3,ncol=3)
baz

#checking for NA using is.na() function
qux<-c(NA,5.89,Inf,NA,9.43,-2.35,NaN,2.10,-8.53,-7.58,NA,-4.58,2.01,NaN)
qux
is.na(qux)

#identifying NaN values
which(is.nan(qux))
which(is.na(qux)&!is.nan(qux))

#using na.omit() to remove NA and (NaN values only when elements are numeric)
quux<-na.omit(qux)
quux

#arithmetic opoerations on NA and NaN
3+2.1*NA-4
3*c(1,2,NA,NA,NaN,6)
NA>76
76>NaN


#NULL
foo<-NULL
foo
bar<-NA
bar

#NULL takes no position in vector
c(1,2,NA,4)
c(1,2,NULL,4)

#is.na() operates element wise but is.null() operates through whole
opt.arg<-c("string1","string2","string3")
is.na(opt.arg)
is.null(opt.arg)

#NULL results empty in arithmetic or relational operations
NULL+53
53<=NULL
NULL

#natural occurrence of NULL
foo<-list(member1=c(33,1,5.2,7),member2="NA or NULL")
foo
foo$member3

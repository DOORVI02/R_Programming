#a
foo <- c(13563,-14156,-14319,16981,12921,11979,9568,8833,-12968,
         8133)
foo[is.finite(foo^75)]#1
foo[is.infinite(foo^75)]#2
#b
bar<-matrix(data=c(77875.40,27551.45,23764.30,-36478.88,-35466.25,-73333.85,36599.69,-70585.69,-39803.81,55976.34,76694.82,47032.00),nrow=3,ncol=4,byrow=TRUE)
bar[is.nan((bar^65)/Inf)]#1
A<-bar[!is.nan((bar^67)+Inf)]#2
B<-bar[(bar^67)!=-Inf]#2
A==B#2
bar[(bar^67)==-Inf|is.finite((bar^67))]#3

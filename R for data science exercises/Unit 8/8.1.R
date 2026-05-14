#a
library(help="datasets")
data(quakes)
#1
selected_records<-quakes[quakes$mag>=5,]
write.table(x=selected_records,file="/Users/doorvisahu/Documents/Github/R_Programming/R for data science exercises/Unit 8/q5.txt",sep="!",na="??",row.names=FALSE)
#2
q5.dframe<-read.table(file="/Users/doorvisahu/Documents/Github/R_Programming/R for data science exercises/Unit 8/q5.txt",sep="!",na="??",header=TRUE)
q5.dframe
#c
#1
exer<-list(quakes,q5.dframe)
write.table(x=exer[[1]],file="/Users/doorvisahu/Documents/Github/R_Programming/R for data science exercises/Unit 8/Exercise8-1.txt",sep=" ",na="??")
write.table(x=exer[[2]],file="/Users/doorvisahu/Documents/Github/R_Programming/R for data science exercises/Unit 8/Exercise8-1.txt",sep=" ",na="??")
write.table(x=rbind(exer[[1]],exer[[2]]),file="/Users/doorvisahu/Documents/Github/R_Programming/R for data science exercises/Unit 8/Exercise8-1.txt",sep=" ",na="??")
list.of.datframes<-read.table(file="/Users/doorvisahu/Documents/Github/R_Programming/R for data science exercises/Unit 8/Exercise8-1.txt",sep=" ",na="??")
#2
list.of.datframes

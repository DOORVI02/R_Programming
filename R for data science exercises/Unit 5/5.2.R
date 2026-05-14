#a
dframe<-data.frame(person=c("Stan","Francine","Steve","Roger","Hayley","Klaus"),sex=factor(c("M","F","M","M","F","M")),funny=factor(c("High","Med","Low","High","Med","Med")),stringsAsFactors = FALSE)
dframe
#b
age<-c(41,41,15,1600,21,60)
cbind(dframe,age)->dframe
#dframe$age <- age
#c
dframe[,c("person","age","sex","funny")]
#d
mydata2<-mydata[,-which(names(mydata)=="age.mon")]#[,-5]
mydata2
#e
mydataframe<-rbind(mydata2,dframe)
mydataframe
#f
subset(mydataframe, sex == "F" & funny %in% c("Med", "High"), select = c(person, age))
#g
mydataframe[substr(mydataframe$person, 1, 1) == "S", ]

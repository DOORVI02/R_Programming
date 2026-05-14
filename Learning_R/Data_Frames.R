#contruction of dataframe using data.frame() function
mydata<-data.frame(person=c("Peter","Lois","Meg","Chris","Stewie"),age=c(42,40,17,14,1),sex=factor(c("M","F","F","M","M")))
mydata

#extracting portions of dataframe
mydata[2,2] #row2 col2 age of lois
mydata[3:5,3]#3,4,5 elements of third column
mydata[,c(3,1)]#extracts entire third and first column in the same order written

#extracting using "$" operator through member referencing
mydata$age#extracts the age column
mydata$age[2]#extracts the second element of age column

#finding size of dataframe matrix
nrow(mydata)#returns no. of rows
ncol(mydata)#returns no.of cols

#dataframe converts character vectors in factors() by default so here name is also a factor vector
#to change it below code is written to make name a non factor vector
mydata<-data.frame(person=c("Peter","Lois","Meg","Chris","Stewie"),age=c(42,40,17,14,1),sex=factor(c("M","F","F","M","M")),stringsAsFactors = FALSE)
mydata$person

#adding data frame and combining data frames
newrecord<-data.frame(person="Brian",age=7,sex=factor("M",levels=levels(mydata$sex)))
funny<-factor(c("High","High","Low","Med","High","Med"),levels = c("Low","Med","High"))
newrecord#creating the newrecord
#using rbind() and cbind() function to add data - this only showcases the data together but to access it , data must be assigned to dataframe
mydata<-rbind(mydata,newrecord)
mydata
mydata<-cbind(mydata,funny)
mydata
#adding data using the existing data using "." and "$" operator
mydata$age.mon<-mydata$age*12
mydata

#CREATING LOGICAL RECORDS SUBSET
mydata$sex=="M"
mydata[mydata$sex=="M",]#prints rows which have sex male
mydata[mydata$sex=="M",-3]#prints all rows where sex is male except 3rd column 
#mydata[mydata$sex=="M",c("person","age","funny","age.mon")]

#extracting based on logical statements
mydata[mydata$age>10|mydata$funny=="High",]#extracts rows who have age more than 10 and have higher funniness

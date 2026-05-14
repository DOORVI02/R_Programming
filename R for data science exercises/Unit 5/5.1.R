#a
foo<-list(seq(-4,4,length.out=20),matrix(data=c(F,T,T,T,F,T,T,F,F),nrow=3,ncol=3,byrow=FALSE),c("don","quixote"),factor(c("LOW","MED","LOW","MED","MED","HIGH")))
#1
 foo[[2]][2,2]
 foo[[2]][1,3]
#2
foo[[3]][1]<-c("Quixote") 
foo[[3]][2]<-c("Don") 
foo[[3]][1]
foo[[3]][2]
cat("Windmills! ATTACK! \n \t -\\",foo[[3]][1],foo[[3]][2],"/-")
#3
foo[[1]][foo[[1]]>1]
#4
foo[[4]][foo[[4]]=="MED"]

#b
baz<-list(facs=foo[[4]],nums=c(3,2.1,3.3,4,1.5,4.9),oldlist=list(foo[[1]],foo[[2]],foo[[3]]))
#names(baz)<-c("facs","nums","oldlist")
baz
#1
baz[[1]][baz[[2]]>=3]
#2
baz$flags<-rep(baz$oldlist[[2]][,3],times=2)
baz
#3
baz$flags[baz$nums!=TRUE]
#4
baz$oldlist[[3]]<-paste(foo[[3]][2],foo[[3]][1])
baz$oldlist[[3]]

#note:"<-" operators dont work when we use them with "$" operators so while naming use "=" operators
#note:"<-" assignment operator assigns values to the object and return it, while "=" equal operator only assigns it to the operator but doesn't return . that is why it is used in inside functions like list where we don't want to make new object and just want to create list
#using equal to "=" operator would create an element of a list only, not a secondary object
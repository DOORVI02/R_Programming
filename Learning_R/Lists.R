#creating a list using list()
foo<-list(matrix(data=1:4,nrow=2,ncol=2),c(T,F,T),"hello")
print(foo)

#checking the number of components in list using length()
length(x=foo)

#retrieving components of list- member reference using [[]]
foo[[1]]
foo[[3]]
foo[[1]][1,2]
foo[[1]][2,]
#manipulating components of list
foo[[1]]+5.4
cat(foo[[3]],"DV")

#manipulating using assignment operator
foo[[3]]<-paste(foo[[3]],"DOORVI")
print(foo[[3]])

#accessing multiple components of list at once
bar<-foo[c(2,3)]
print(bar)

#naming of list
names(foo)<-c("mymatrix","mylogicals","mystring")
foo

#member refrencing using names
foo$mymatrix
foo[[1]] #(we can still use numeric indexing after naming it)

#subnetting using naming
all(foo$mymatrix[,2]==foo[[1]][,2])

#creating a list using components of existing list
baz<-list(tom=c(foo[[2]],T,T,T,F),duck="g'day mate",harriy=foo$mymatrix*2)
baz

#nesting
baz$bobby<-foo
baz

#retriving nested list
baz$bobby$mylogicals[1:3]
baz[[4]][[2]][1:3]
baz[[4]]$mylogicals[1:3]

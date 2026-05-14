#ATTRIBUTES
foo <- matrix(data=1:9,nrow=3,ncol=3)
#dimension of an attribute "dim"
attributes(foo)
attr(x=foo,which="dim")
dim(foo)
#naming of an attribute "dimnames"
bar <- matrix(data=1:9,nrow=3,ncol=3,dimnames=list(c("A","B","C"),c("D","E","F")))
attributes(bar)


#OBJECTS
#class() function
#only one class
num.vec1 <- 1:4
class(num.vec1)
#multiple classes
ordfac.vec <- factor(x=c("Small","Large","Large","Regular","Small"),levels=c("Small","Regular","Large"),ordered=TRUE)
class(ordfac.vec)


#is.object() checking functions
is.integer(num.vec1)
is.numeric(num.vec1)
is.matrix(num.vec1)
is.data.frame(num.vec1)
is.vector(num.vec1)
is.logical(num.vec1)

#as.coercion functions
1:4+c(T,F,F,T)
foo <- 34
bar <- T
paste("Definitely foo: ",foo,"; definitely bar: ",bar,".",sep="")
foo.ch <- as.character(foo)
foo.ch
as.logical(as.numeric(c("1","0","1","0","0")))

#type coercion of factor shows it level no.
qux <- factor(x=c(2,2,3,5))
qux
as.numeric(qux)

#matrix to vector
foo <- matrix(data=1:4,nrow=2,ncol=2)
foo
as.vector(foo)
#array to matrix
bar <- array(data=c(8,1,9,5,5,1,3,4,3,9,8,8),dim=c(2,3,2))
bar
as.matrix(bar)
as.vector(bar)
baz<-list (var1=foo,var2=c(T,F,T),var3=factor(c(2,3,4,4,2)))
baz
as.data.frame(baz)#error for matrix because variables dont have matching length
qux <- list(var1=c(3,4,5,1),var2=c(T,F,T,T),var3=factor(x=c(4,4,2,1)))
qux
as.data.frame(qux)#but it works on list

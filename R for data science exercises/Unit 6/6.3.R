#a
foo <- array(data=1:36,dim=c(3,3,4))
class(foo)#explicit
bar <- as.vector(foo)
class(bar)#implicit
baz <- as.character(bar)
class(baz)#explicit
qux <- as.factor(baz)
class(qux)#explicit
quux <- bar+c(-0.1,0.1)
class(quux)#implicit
#b
is.numeric(foo)+is.integer(foo)
is.numeric(bar)+is.integer(bar)
is.numeric(baz)+is.integer(baz)
is.numeric(qux)+is.integer(qux)
is.numeric(quux)+is.integer(quux)
#c
mat<-matrix(c(2,3,4,5,6,7,8,9,10,11,12,13),nrow=3,ncol=4,byrow=FALSE)
mat
as.character(c(mat[1,],mat[2,],mat[3,]))
#d
matnew<-matrix(c(34,23,33,42,41,0,1,1,0,0,1,2,1,1,2),nrow=5,ncol=3,byrow=FALSE)
matnew
#1
matdat<-as.data.frame(matnew)
matdat
#2
matlog<-as.logical(matdat[[2]])
matlog
#3
matfac<-as.factor(matdat[[3]])
matfac

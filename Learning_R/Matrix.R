#two dimensional data set
#matrix(data,nrow,ncol,byrow,dim_name)

#CREATION OF MATRIX
mat<-matrix(data=c(1,2,3,4),nrow=2,ncol=2,byrow=TRUE)
mat
#using rbind and cbind
v1 <- c(1, 2, 3)
v2 <- c(4, 5, 6)
v3 <- c(7, 8, 9)
mat3 <- rbind(v1, v2, v3)
print(mat3)
mat4 <- cbind(v1, v2, v3)
print(mat4)

#NAMING OF MATRIX
row_name<-c("r1","r2")
col_name<-c("c1","c2")
mat1<-matrix(c(1:4),nrow=2,ncol=2,dimname=list(row_name,col_name))
mat1


#ACCESSING ELEMENTS IN MATRIX
print(mat1[2,2])
print(mat1[2,])#row
print(mat1[,2])#col
print(diag(mat1))#diag
#ASSIGNING ANY ELEMENT VALUE
mat1[2,2]<-8
mat1[mat1<2]<-5
mat1

#ADDITION OF ROWS AND COLUMNS USING cbind() and rbind() function
mat1
rbind(mat1,c(8,9))#adds a row to matrix while showing
cbind(mat1,c(1,5))#adds a column while showing 

#TRANSPOSE OF MATRIX
t(mat1)#outputs transpose

#MAKING IDENTITY MATRIX
mat2<-matrix(0,nrow=3,ncol=3)
diag(mat2)<-1
mat2
#SCALAR MATRIX MULTIPLICATION
a<-2
scalmat<-a*mat4
scalmat

#MATRIX MULTIPLICATION
mulmat<-mat3%*%mat4
mulmat

#INVERSE OF MATRIX
inv_mat<-solve(mat)
inv_mat
#MATRIX ARITHMETIC
a1<-matrix(1:4,nrow=2,ncol=2,byrow=TRUE)
a2<-matrix(5:8,nrow=2,ncol=2,byrow=TRUE)
mul<-a1*a2
mul
a1+a2->a3
a3
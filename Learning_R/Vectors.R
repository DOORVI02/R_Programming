#vector is a data structure that stores components(elements of vectors) of same data type and supports all kinds of data types
#length()- gives no of elements ion vector
#vector- atomic and list

#VETOR CREATION
a<-c(3,4,5,6,7)#using c function
a
b<--3:5#using colon
b
c<-seq(1,5,by=0.5)#using sequence function
c

#creating different VECToRS
#numeric vector
numv<-c(12,34,56,78,90,45)
numv
class(numv)
#integer vector
intv<-c(4L,5L,7L,8L,2L)
intv
class(intv)
#character vector
charv<-c("my", "name","is")
charv
class(charv)


#ACCESSING ELEMENTS OF VECTOR(in R indexing starts from 1 not 0)
c[3]
charv["my"]#no index assigned
charvec<-c("ram"=12,"shyam"=32)#index assigned then only outputs index
charvec["ram"]
logi<-c(1,2,3,4,5,6)
logi[c(TRUE,FALSE,TRUE,TRUE,FALSE,FALSE)]

#VECTOR OPERATIONS
a1<-c(1,2,3,4,5)
a2<-c(6,7,8,9,0)
a1+a2
a1-a2
a1*a2
a3<-c(a1,a2)
a3
a4<-c("ram","mohan","sohan")
a4[3]
a4[7]
a4[-2]
a4[2:3]
a4[c(2,3,2)]


#NAMING OF VECTOR
names(a4)=c("s1","s2","s3")
a4["s1"]

#VECTOR FUNCTIONS
#for replicating elements - rep()
rep(c(2,3,4),time=3)#repeats the vector 3 times
rep(c(2,3,4),each=2)#repaeys each element 2 times
rep(c(0,8),time=c(3,4))#repeats 0 and 8 element 3 and 4 times respectively
rep(c(1:4),length.out=8)#outputs the vector till the length specified


#for creating sequence
seq(from=3.5,to=7.5,by=0.5)#sequence  
seq(from=3.5,to=7.5,length.out=10)

#any and all function
x<-1:10
any(x>5)#returns true if there is atl;east one element satisfies
all(x>5)#returns true only when all elemnts satisfy the condition


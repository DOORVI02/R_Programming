#data objects allowing to store data in more than on direction
#ARRAY CREATION
#array_name<-array(data,dim())
v1<-c(1,4)
v2<-c(10,20,30,40,50,50,60)
v3<-array(c(v1,v2),dim=c(3,3,2))
print(v3)

#NAMING OF ROWS AND COLUMNS
col_name<-c("c1","c2","c3")
row_name<-c("r1","r2","r3")
mat_name<-c("mat1","mat2")
v3<-array(c(v1,v2),dim=c(3,3,2),dimnames=list(row_name,col_name,mat_name))
v3

#ACCESSING OF ELEMENTS
print(v3[3,2,2])#mat2 3rd row 2nd column


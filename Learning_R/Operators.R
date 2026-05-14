##OPERATORS IN R 
#Arithmetic : +,-,*,/,%%,%/%,^

#on variables
a<-9
b<-11
print(a+b)#addition
print(a-b)#subtraction
print(a*b)#Multiplication
print(a/b)#division
print(a%%b)#reminder
print(a%/%b)#quotient
print(a^b)#power of

#on vectors(element by element operation)
c1<-c(3,4,1)
c2<-c(8,3,9)

print(c1+c2)#addition
print(c1-c2)#subtraction
print(c1*c2)#Multiplication
print(c1/c2)#division
print(c1%%c2)#reminder
print(c1%/%c2)#quotient
print(c1^c2)#power of


#Relational:<,>,==,<=,>=,!=(always returns logical values-TRUE or FALSE)
#on variables
print(a<b)#less than
print(a>b)#greater than
print(a==b)#is equal to
print(a<=b)#less than equal to
print(a>=b)#greater than equal to
print(a!=b)#not equal to

#on vectors
print(c1<c2)#less than
print(c1>c2)#greater than
print(c1==c2)#is equal to
print(c1<=c2)#less than equal to
print(c1>=c2)#greater than equal to
print(c1!=c2)#not equal to

#Logical: & , |, !,&&, ||

vec<-c(TRUE, 5.6,2+5i)
vec2<-c(28,FALSE,3-9i)
print(vec&vec2)#& operator outputs the comparison of all elements one by one in vector
print(vec[1]&&vec2[1])#&& operator outputs the comparison of first element only in vector

#Assignment : =,<-,->,<<-,->>

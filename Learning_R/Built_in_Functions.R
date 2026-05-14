#R BUILT IN FUNCTIONS

x<-5
print(abs(x))#outputs absolute value
print(sqrt(45))#outputs square root

y<-4.6
print(ceiling(y))#outputs upper integer value
print(floor(y))#outputs lower integer value

z<-c(1,4,2,3,7)
print(trunc(z))#truncates

print(sin(z))#outputs sin value
print(log(2))#outputs logarithmic value
print(exp(z))#output exponential value

a<-"i am doorvi 02"
substr(a,3,5)#outputs substring a from index 3 to 5
print(tolower(a))#makes string in lower case
print(toupper(a))#makes string in upper case

pattstr<-c('abcd','bcbd','abcd')
patt<-'^abc'
print(grep(patt,pattstr))#searches pattern

nums<-c(0:10,40)
total<-sum(nums)
print(total)
print(min(nums))
print(max(nums))
print(range(nums))
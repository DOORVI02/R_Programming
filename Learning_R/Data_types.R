#DATA TYPES IN R -logical,numeric,integer,complex,character,raw

#numeric datatype (default)
#numeric=12,1312,-24,34
num<-10
class(num)
typeof(num)

#integer datatype
#integer=36L
intl<-15
class(intl)
typeof(intl)

#explicit typecasting

intl<-as.integer(intl)

#complex datatype
#complex=5=2i
comp<-2+3i
class(comp)
typeof(comp)

#logical datatype
#logical=TRUE,FALSE
logi<-TRUE
class(logi)

#character datatypes(stores both character and string)
#character='a',"hello",'26.05',"hello this is aunty no. 1"
char<-"i am heroine"
class(char)

#raw datatype (used to hold raw values that are undefined)
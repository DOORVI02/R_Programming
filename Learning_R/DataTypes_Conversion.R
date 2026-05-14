#Converting datatypes in R


#conversion to numeric
num1<-as.numeric(26L)
num1

#whenever a character is typecasted to numeric it shows NA
num2<-as.numeric("vghvjhvjhk67y8")
num2


#conversion to integer

intl<-as.integer(23.456)
intl#returns only non decimal part

intl2<-as.numeric(TRUE)
intl2 #converted to 0


#conversion to complex

comp1<-as.complex(780.234)
comp1#automatcally adds the imaginary part o when not provided


#conversion to logical
logcl<-as.logical(23)#returns true for all
logcl
logcl2<-as.logical(0)#returns false for 0 only
logcl2

#conversion to character

#everything gets converted to string
char1<-as.character(26)
char1
char2<-as.character(46L)
char2
char3<-as.character(TRUE)
char3

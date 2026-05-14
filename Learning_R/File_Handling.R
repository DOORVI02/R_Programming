#RREADY FILES -built-in dataset of R
library(help="datasets")
data(women)



# READING IN EXTERNAL DATA FILES

#Header- If a header is present, it’s always the first line of the file. This
#optional feature is used to provide names for each column of data.
#When importing a file into R, you need to tell the software whether
#a header is present so that it knows whether to treat the first line as
#variable names or, alternatively, observed data values.
#Delimiter -The all-important delimiter is a character used to separate the
#entries in each line. The delimiter character cannot be used for anything
#else in the file. This tells R when a specific entry begins and ends (in
#other words, its exact position in the table).
#Missing value -This is another unique character string used exclusively
#to denote a missing value. When reading the file, R will turn these
#entries into the form it recognizes: NA

#READING OFFLINE FILES
#READING A FILE USING read,table() function
mydatafile <- read.table(file="~/Documents/Github/R_Programming/Learning_R/student_dataset_10000_rows.csv",header=TRUE,sep=",",na.strings="*",stringsAsFactors=FALSE)
mydatafile

#LISTING FILES USING list.files() function
list.files("/Users/doorvisahu/Documents/Github/R_Programming/Learning_R")

#CHOOSING A FILE USING file.choose() function
file.choose("/Users/doorvisahu/Documents/Github/R_Programming/Learning_R/student_dataset_10000_rows.csv")
#we can directly choose files in read.table as well making file=file.choose()

#USING FACTOR FUNCTION ON A FILE
mydatafile$placement_status<-as.factor(mydatafile$placement_status)

#FOR CSV FILES WE CAN USE read.csv() instead of read.table() with same parameters

#READING ONLINE FILES
book.url<-"https://web.itu.edu.tr/~tokerem/The_Book_of_R.pdf"
book_of_R<-read.table(book.url)





#WRITING OUT DATA FILES AND PLOTS
# Step 1: Create or load a data object
my_file <- data.frame(name = c("Alice", "Bob", "Charlie"),age = c(25, 30, 35))

# Step 2: Write it to a file
write.table(x=my_file,"/Users/doorvisahu/Documents/Github/R_Programming/earning_R/output.txt",sep=",",na="??",row.names=TRUE)




# Ad Hoc OBJECT READ WRITE OPERATIONS
#creating a list
somelist<-data.frame(name = c("Alice", "Bob", "Charlie"), age = c(25, 30, 35),sex=factor(c("F","M","F")))
#using dput() to store the obejct as a plain text file
dput(x=somelist,file="/Users/doorvisahu/Documents/Github/R_Programming/Learning_R/file_list.txt")
#reading the file into another workspace using dget()
list_workspace<-dget(file="/Users/doorvisahu/Documents/Github/R_Programming/Learning_R/file_list.txt")
list_workspace



#data- Load contributed data set 
#read.table- Import table-format data file 
#list.files -Print specific folder contents 
#file.choose -Interactive file selection 
#read.csv -Import comma-delimited file 
#write.table- Write table-format file to disk 
#dput- Write R object to file (ASCII) 
#dget -Import ASCII object file
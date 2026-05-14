vec <- c(10, 20, 30, 40, 50)
print(vec[1])
print(vec[2:4])
print(vec[-1])
print(vec[-(2:3)])
print(vec[c(TRUE, FALSE, TRUE, FALSE, TRUE)])
print(vec[vec > 25])
mat <- matrix(1:9,nrow = 3,ncol = 3 ,byrow = TRUE)
mat 
mat[1, 2]
mat[2, ]
mat[, 3]
mat[1:2, 2:3]
mat[mat > 5]
mat[1, , drop = FALSE]
my_array <- array(1:18, dim = c(3, 3, 2))
print("Array of 3x3 matrices (2 layers):")
print(my_array)
print("First 3x3 matrix:")
print(my_array[,,1])
print("Second 3x3 matrix:")
print(my_array[,,2])
 
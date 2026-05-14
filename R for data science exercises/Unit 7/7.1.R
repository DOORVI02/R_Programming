#a
plot(0, 0, type = "n", xlim = c(-3, 3), ylim = c(7, 13),xlab = "", ylab = "")

# Dashed border using segments (one for each side)
#segments(-3,  7, -3, 13, lty = 2,col="grey")  # left
#segments( 3,  7,  3, 13, lty = 2,col="grey")  # right
#segments(-3, 13,  3, 13, lty = 2,col="grey")  # top
#segments(-3,  7,  3,  7, lty = 2,col="grey")  # bottom
# Alternative using lines
lines(c(-3, -3, 3, 3, -3), c(7, 13, 13, 7, 7), lty = 5,col="grey")
# Arrows pointing toward the text
arrows(-3, 13,  -1, 10.5, length = 0.1)  # top-left
arrows( 3, 13,   1, 10.5, length = 0.1)  # top-right
arrows(-3,  7,  -1,  9.5, length = 0.1)  # bottom-left
arrows( 3,  7,   1,  9.5, length = 0.1)  # bottom-right
arrows(-3, 10,  -1, 10,   length = 0.1)  # left
arrows( 3, 10,   1, 10,   length = 0.1)  # right

# Text label
text(0, 10, "SOMETHING\nPROFOUND", cex = 0.8)


#b
person_data<-data.frame(weight=c(55,85,75,42,93,63,58,75,89,67),height=c(161,185,174,154,188,178,170,167,181,178),sex<-factor(c("female","male","male","female", "male","male","female", "male","male","female")))
plot(person_data$weight,person_data$height, type = "p",main="person_data",xlab="weight",ylab="height")
points(person_data$weight[person_data$sex=="female"], person_data$height[person_data$sex=="female"],pch=1,col="magenta")
points(person_data$weight[person_data$sex=="male"], person_data$height[person_data$sex=="male"],pch=1,col="blue")
legend("bottomright", c("female", "male"), pch=c(1,1), col=c("magenta", "blue"))

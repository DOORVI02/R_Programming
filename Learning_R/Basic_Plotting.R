#plotting points using plot() function
foo<-c(1.1,2,3.5,3.9,4.2)
bar<-c(2,2.2,-1.3,0,0.2)
plot(foo,bar)#Using two different vectors
baz<-cbind(foo,bar)
baz
plot(baz)#Using a matrix

#GRAPHICAL PARAMETERS

# 1.type - Tells R how to plot the supplied coordinates (for example, as
# stand-alone points or joined by lines or both dots and lines).
# 2. main, xlab, ylab -Options to include plot title, the horizontal axis label,
# and the vertical axis label, respectively.
# 3. col - Color (or colors) to use for plotting points and lines.
# 4. pch - Stands for point character. This selects which character to use for
# plotting individual points.
# 5. cex -Stands for character expansion. This controls the size of plotted 
# point characters.
# 6. lty -Stands for line type. This specifies the type of line to use to 
# connect the points (for example, solid, dotted, or dashed).
# 7. lwd -Stands for line width. This controls the thickness of plotted lines.
# 8. xlim, ylim - This provides limits for the horizontal range and vertical
# range (respectively) of the plotting region.

#plot_type
plot(foo,bar,type="b")
plot(foo,bar,type="p")#default
plot(foo,bar,type="l")

#Title_and_AxisLabels
plot(foo,bar,type="b",main="example plot",xlab="x-axis",ylab = "y-axis")

#color
plot(foo,bar,type="b",main="example plot",xlab="x-axis",ylab = "y-axis",col="blue")

#line and point appearances
plot(foo,bar,type="b",main="My lovely plot",xlab="",ylab="",col=4,pch=8,lty=2,cex=2.3,lwd=3.3)
plot(foo,bar,type="b",main="My lovely plot",xlab="",ylab="",col=6,pch=15,lty=3,cex=0.7,lwd=2)

#plotting region limits
plot(foo,bar,type="b",main="My lovely plot",xlab="",ylab="",col=4,pch=8,lty=2,cex=2.3,lwd=3.3,xlim=c(-10,5),ylim=c(-3,3))
plot(foo,bar,type="b",main="My lovely plot",xlab="",ylab="",col=6,pch=15,lty=3,cex=0.7,lwd=2,xlim=c(3,5),ylim=c(-0.5,0.2))

#ADDING ELEMNETS TO AN EXISTING PLOTS

#points Adds points
#lines, abline, segments Adds lines
#text Writes text
#arrows Adds arrows
#legend Adds a legend
x<-1:20
y<-rep(c(1,2,3,4),times=5)
#step1-creating empty plotting region
plot(x,y,type="b",main="",xlab="x axis",ylab="y axis")
#step2-using abline() function to add slope or intercept
abline(h=c(-5,5),col="red",lty=2,lwd=2)
#step3-using segments() function to add shorter vertical lines between horizontal lines
segments(x0=c(5,15),y0=c(-5,-5),x1=c(5,15),y1=c(5,5),col="red",lty=3,lwd=2)
#step4-adding points with specific coordinates
points(x[y>=5],y[y>=5],pch=4,col="darkmagenta",cex=2)
#step5
points(x[y<=-5],y[y<=-5],pch=3,col="darkgreen",cex=2)
#step6-adding sweetspot points
points(x[(x>=5&x<=15)&(y>-5&y<5)],y[(x>=5&x<=15)&(y>-5&y<5)],pch=19,col="blue")
#step7
points(x[(x<5|x>15)&(y>-5&y<5)],y[(x<5|x>15)&(y>-5&y<5)])
#step8-drawing lines
lines(x,y,lty=4)
#step9
lines(x,y,lty=4)
#step10
text(x=8,y=15,labels="sweet spot")
#adding legend
legend("bottomleft",legend=c("overall process","sweet","standard","too big","too small","sweet y range","sweet x range"),pch=c(NA,19,1,4,3,NA,NA),lty=c(4,NA,NA,NA,NA,2,3),col=c("black","blue","black","darkmagenta","darkgreen","red","red"),lwd=c(1,NA,NA,NA,NA,2,2),pt.cex=c(NA,1,1,2,2,NA,NA))


#GGPLOT
library("ggplot2")
foo <- c(1.1,2,3.5,3.9,4.2)
bar <- c(2,2.2,-1.3,0,0.2)

#plotting using qplot() function
qplot(foo,bar)
qplot(foo,bar,main="My lovely qplot",xlab="x axis label",ylab="location y")
#diffrence between plot() and qplot()
baz <- plot(foo,bar)
baz#outputs NULL(doesn't store)
qux <- qplot(foo,bar)
qux#outputs the plot(stores)

#Setting Appearance Constants with Geoms
qplot(foo,bar,geom="blank") + geom_point() + geom_line()
qplot(foo,bar,geom="blank") + geom_point(size=3,shape=6,color="blue") +geom_line(color="red",linetype=2)

#Aesthetic Mapping with Geoms using aes() function
x <- 1:20
y <- c(-1.49,3.37,2.59,-2.78,-3.94,-0.92,6.43,8.51,3.41,-8.23,
          -12.01,-6.58,2.87,14.12,9.63,-4.58,-14.78,-11.67,1.17,15.62)
ptype <- rep(NA,length(x=x))
ptype[y>=5] <- "too_big"
ptype[y<=-5] <- "too_small"
ptype[(x>=5&x<=15)&(y>-5&y<5)] <- "sweet"
ptype[(x<5|x>15)&(y>-5&y<5)] <- "standard"
ptype <- factor(x=ptype)
qplot(x,y,color=ptype,shape=ptype) + geom_point(size=4) +
  geom_line(mapping=aes(group=1),color="black",lty=2) +
  geom_hline(mapping=aes(yintercept=c(-5,5)),color="red") +
  geom_segment(mapping=aes(x=5,y=-5,xend=5,yend=5),color="red",lty=3) +
  geom_segment(mapping=aes(x=15,y=-5,xend=15,yend=5),color="red",lty=3)



#important Code in This Chapter

#plot- Create/display base R plot 
#type -Set plot type 
#main, xlab, ylab -Set axis labels 
#col -Set point/line color 
#pch, cex- Set point type/size 
#lty, lwd -Set line type/width 
#xlim, ylim- Set plot region limits 
#abline -Add vertical/horizontal line 
#segments- Add specific line segments 
#points -Add points 
#lines -Add lines following cords 
#arrows -Add arrows 
#text -Add text 
#legend- Add/control legend 
#qplot -Create ggplot2 “quick plot” 
#geom_point- Add points geom 
#geom_line -Add lines geom 
#size, shape, color -Set geom constants 
#linetype- Set geom line type 
#mapping, aes- Geom aesthetic mapping 
#geom_hline -Add horizontal lines geom 
#geom_segment- Add line segments geom

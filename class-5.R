#subsetting a vector 
m<-c(10,20,30,40)
m[1]
m[2:3]
m[c(1,4)]
m[-3]
m[m>10]
#Subsetting a Matrix
m <- matrix(1:6, nrow = 2)
m
#      [,1] [,2] [,3]
# [1,]    1    3    5
# [2,]    2    4    6

m[1, 2]    # Row 1, Column 2 → 3
m[ , 3]    # All rows, Column 3 → 5 6
m[2, ]     # Row 2 → 2 4 6

#  Subsetting a Data Frame
df <- data.frame(Name = c("Ali", "Bea", "Cara"),
                 Age  = c(23, 25, 22))
df
df$Name       # Column "Name" → "Ali" "Bea" "Cara"
df[1, ]       # First row → Ali 23
df[ , 2]      # Second column → 23 25 22
df[1:2, "Age"]# Age of first 2 people → 23 25

#Access Items
rubel<-data.frame(
  Training=c("strenth","stamina","other"),
  Pulse=c(100,200,300),
  Duration=c(60,70,80)
)
rubel
n<-rubel[1]
class(n)
s<-rubel[["Training"]]
class(s)
g<-rubel$Training
class(g)
#check item
thislist <- list("apple","banana","cherry")
"apple" %in% thislist
"mango"%in% thislist
df<-data.frame(Name=c("alice","bob","hamid"),
               age=c(25,67,83))
"bob"%in% df$Name
100 %in%df$age


# Add a new row
x<- data.frame ( Training = c("Strength","Stamina","Other"),
                           Pulse = c(100,150,120),
                           Duration = c(60,30,45))
x
New_row_DF <- rbind(x, c("Strength",110,110))
# Print the new row
New_row_DF
#Added coloum
New_col_DF <- cbind(x, Steps =c(1000,6000,2000))
New_col_DF
#Use the rbind() function to combine two or more data frames in R vertically:
Data_Frame1 <- data.frame (Training = c("Strength","Stamina","Other"),
                             Pulse = c(100,150,120),
                             Duration = c(60,30,45))
Data_Frame2 <- data.frame (Training = c("Stamina","Stamina","Strength"),
                             Pulse = c(140,150,160),
                             Duration =c(30,30,20))
print(Data_Frame1)
print(Data_Frame2)
New_Data_Frame <- rbind(Data_Frame1, Data_Frame2)
New_Data_Frame2 <- cbind(Data_Frame1, Data_Frame2)
print(New_Data_Frame2)
#Random number
runif(10)
runif(10,min = 1,max = 100)
sample(1:50,5)
sample(99)
rnorm(5,mean = 100,sd=15)
#set seed
set.seed(123)
runif(5,min = 2,max=50)
set.seed(123)
runif(5,min = 2,max=50)











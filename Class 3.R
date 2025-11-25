#vector data structure in R 
#numeric vector
number<-c(10,20,30)
print(number)
class(number)
number1<-c(10,"nahid",30)
print(number1)
class(number1)
#character vector 
names<-c("rifath","rubel","arman")
print(names)
class(names)
numbers<-c(43,54,67,89,87,53,21)
numbers[1]
numbers[2:4]
numbers[-1]
#factor data Structure
blood <- c("A", "B", "O", "A", "AB")   # character vector
class(blood)
print(blood)
blood_factor <- factor(blood)
class(blood_factor)
print

#Biological example
group <- c("Control", "Tumor", "Control", "Tumor", "Tumor")
group_factor <- factor(group)
table(group_factor)
#List data stucture in R 
my_list <- list(
  name = "Alice",          # character
  age  = 25,               # numeric
  scores = c(90, 85, 88),  # vector
  passed = TRUE            # logical
)
class(my_list)
length(my_list)
print(my_list)
my_list$age
#Bioinformatics Example
#Store different data for one patient:
patient <- list(
    ID = "P001",
    GeneExpression = c(5.6, 7.2, 6.4),
    Mutated = TRUE
  )
patient$GeneExpression
# Create a numeric matrix (2 rows × 3 columns)
m <- matrix(c(2, 7, 8, 87, 50, 60), nrow = 2, ncol = 3)
m
#      [,1] [,2] [,3]
# [1,]    1    3    5
# [2,]    2    4    6
#By default, R fills matrices column-wise.
#Accessing Elements
#You can use row and column indexes:
  m[1, 2]   # Row 1, Column 2 → 3
m[2, ]    # Entire Row 2 → 2 4 6
m[, 3]    # Entire Column 3 → 5 6
#Useful Matrix Functions
dim(m)      # Dimensions → 2 3
nrow(m)     # Number of rows → 2
ncol(m)     # Number of cols → 3
t(m)        # Transpose (rows <-> columns)


















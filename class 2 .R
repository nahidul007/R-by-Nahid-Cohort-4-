#numeric number
x<-10
print(x)
class(x)
y<-15
class(y)
#integer number 
z<-20L
class(z)
print(z)
m<-3.14
class(m)
# Creating complex numbers
z1 <- 2 + 3i
z2 <- 5 - 4i
print(z1)
print(z2)
class(z1)
#character Data Type in R 
s<-"Alice"
class(s)
#Numeric to chracter 
x<-43
class(x)
r<-as.character(x)
class(x)
class(r)
#character to Numeric
y<-"3.14"
b<-as.numeric(y)
class(b)
#operational in R
x <- 10
y <- 3
x + y   # Addition → 13
x - y   # Subtraction → 7
x * y   # Multiplication → 30
x / y   # Division → 3.333...
x %% y  # Modulus (remainder) → 1
x %/% y # Integer division → 3
x ^ y   # Exponent (power) → 1000
#Relational Operator
x <- 5
y <- 10
x == y   # Equal to → FALSE
x != y   # Not equal to → TRUE
x > y    # Greater than → FALSE
x < y    # Less than → TRUE
x >= y   # Greater or equal → FALSE
x <= y   # Less or equal → TRUE
print(x==y)
#Logical Operator
#Used for combining logical values.
a <- TRUE
b <- FALSE

a & b   # AND → FALSE
a | b   # OR → TRUE
!a      # NOT → FALSE

# For vectors (element-wise & short-circuit versions)
x <- c(TRUE, FALSE, TRUE)
y <- c(FALSE, FALSE, TRUE)

x & y   # Element-wise AND → FALSE FALSE TRUE
x | y   # Element-wise OR  → TRUE FALSE TRUE

#1 means TRUE, 0 means FALSE
a<-1
b<-1
a*b # AND CONCEPT 
a+b

















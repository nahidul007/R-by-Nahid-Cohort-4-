#data frame introduction
df<-data.frame(
  name=c("nahid","talha","rifath"),
  age=c(23,29,21),
  passed=c(TRUE,FALSE,TRUE)
)
print(df)
str(df)
dim(df)
nrow(df)
ncol(df)
colnames(df)
df$score<-c(7,9,10)
print(df)
df$age<-NULL
print(df)
#1. Conditional Statements
x<-7
if(x>5){
  print("x is greater than 5")
}

y<-3
if(y>5){
  print("y is greater than 5")
}else{
  print("y is smaller than 5")
}
z<-10
if(z>10){
  print("z is greater than 10")
}else if (z==10){
  print("z is exactly 10")
}else{
  print("z is smaller than 10")
}
#for loop
for(i in 1:10){
  print(i+1)
}
for(i in 1:10){
  print(i*6)
}
for(i in 1:5){
  print(i*6)
}
#while loop 
count<-5
while(count<=100){
  print(count)
  count<-count*7
}
count<-5
while(count<=100){
  print(count)
  count<-count+7
}
count<-5
while(count<=100){
  print(count)
  count<-count*3
}
count<-1
while(count<=5){
  print(count)
  count<-count+1
}
count<-7
while(count<=500){
  print(count)
  count<-count*6
}

#Check gene expression level:
gene_expr <- 8.5

if (gene_expr > 10) {
  print("High expression")
} else if (gene_expr >= 5) {
  print("Medium expression")
} else {
  print("Low expression")
}







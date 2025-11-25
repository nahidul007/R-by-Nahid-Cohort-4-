library(tidyverse)
library(dplyr)
library(palmerpenguins)
data<-penguins
str(data)
head(data)
colnames(data)
#number of observation
data %>% summarize(n_obs=n())
data %>% count()
#if else (two level)
data1<-data %>% mutate(body_mass_cat=if_else(body_mass_g>=4000,
                                             "High","Low"))
#if else (more two level)
data2<-data %>% mutate(
  body_mass_new=if_else(body_mass_g<3500,"Low",
                if_else(body_mass_g>4500,"High",
                if_else(body_mass_g>4000,"Nahid",        
                "Medium"))))

getwd()
setwd("~/Desktop/R Programming")
getwd()
library(ggplot2)
dat<-mpg
dat1<-transform(dat,
                cyl=factor(cyl),
                drv=factor(drv),
                fl=factor(fl),
                year=factor(year),
                class=factor(class))
str(dat1)

#ggplot(data)+aes(x=var_x,y=var_y)+geom_x()
ggplot(dat1)#data
ggplot(dat1)+aes(x=displ,y=hwy)#variable
ggplot(dat1)+aes(x=displ,y=hwy)+geom_point()#types of plot 






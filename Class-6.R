#runif(5)
set.seed(123)
runif(6,min=4,max = 30)
set.seed(123)
runif(6,min=4,max = 30)
#install.packages("tidyverse")
library(tidyverse)
install.packages("dplyr")
library(dplyr)
install.packages("palmerpenguins")
library(palmerpenguins)
dat<-penguins
head(dat)
colnames(dat)
str(dat)
dim(dat)
summary(dat)
#Filter observation
#quantative
filter(dat,body_mass_g>4000)
#qualitative
d<-filter(dat,sex=="female")
#filter observation based on 2 cumulative condition
d1<-filter(dat,body_mass_g>4000 & sex=="female" )
#pipe operator( %>% )
d2<-dat %>% filter(body_mass_g>3000) %>% filter(sex=="female")
#Extract observation
dat %>% slice(c(2,5,37))
dat %>% slice_sample(prop = 1/2)
dat %>% slice_head(n=10)
dat %>% slice_tail(n=23)
dat %>% slice_min(body_mass_g,prop=0.25)
dat %>% slice_max(body_mass_g,prop=0.25)
dat %>% sample_n(size = 20)
dat %>% sample_frac(size = 1/3)






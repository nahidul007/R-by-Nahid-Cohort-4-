library(tidyverse)
library(dplyr)
library(palmerpenguins)
data<-penguins
#sort Obserbation
#acending order
data1<-data %>% arrange(body_mass_g)
#descending order
data2<-data %>% arrange(desc(body_mass_g))
#sort observation based on two variable 
data3<-data %>% arrange(sex,body_mass_g)
#select variables
data4<-data %>% select(c(2,4))
colnames(data)
data5<-data %>% select(body_mass_g,year)
data6<-data %>% select(-c(2,4))
### remove variable by their names
data7<-data %>% select(-c(body_mass_g,year))
#select all variable from species to sex
data8<-data %>% select(species:sex)
#Rename variable 
data9<-data %>% rename(body_mass=body_mass_g,
                       study_year=year)
#create or modify variable
data10<-data %>% mutate(body_mass_kg=body_mass_g/1000)
####
data11<-na.omit(data10)
#summarize observation
data %>% summarise(body_mass_mean= mean (body_mass_g,na.rm=TRUE),
                  body_mass_sd=sd(body_mass_g,na.rm = TRUE))


#Identify distinct values
data %>% distinct(species)
data %>% distinct(species,year)
#group by 
data %>% group_by(species) %>% summarise(body_mass_mean= mean (body_mass_g,na.rm=TRUE),
                                         body_mass_sd=sd(body_mass_g,na.rm = TRUE))

data %>% group_by(species,sex) %>% summarise(body_mass_mean= mean (body_mass_g,na.rm=TRUE),
                                         body_mass_sd=sd(body_mass_g,na.rm = TRUE))

#number of observation by species
data %>% count(species)
#####
colnames()
str()
dim()
head()
tail()
#######










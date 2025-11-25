library(tidyverse)
library(ggplot2)
dat<-mpg
head(dat)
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

#Line Plot
#ggplot(dat1)+aes(x=displ,y=hwy)+geom_point()

#ggplot(dat1,aes(x=displ,y=hwy))+geom_point()
ggplot(dat1)+aes(x=displ,y=hwy)+geom_line()
#combine line and point graph
ggplot(dat1)+aes(x=displ,y=hwy)+geom_point()+geom_line()

#Histogram
ggplot(dat1)+aes(hwy)+geom_histogram()

ggplot(dat1)+aes(hwy)+geom_histogram(bins=10)
#Density plot
ggplot(dat1)+aes(x=hwy)+geom_density()
#combine histogram and densities
ggplot(dat1)+aes(x=hwy)+geom_histogram()
ggplot(dat1)+aes(x=hwy)+geom_density()
ggplot(dat1)+aes(x=hwy,y=after_stat(density))+geom_histogram()+
  geom_density()
ggplot(dat1)+aes(x=hwy,color=drv,fill=drv)+geom_density()
ggplot(dat1)+aes(x=hwy,color=drv)+geom_density()
ggplot(dat1)+aes(x=hwy,color=drv,fill=drv)+geom_density(alpha=0.25)
#Dot plot 
ggplot(dat1)+aes("",y=hwy)+geom_dotplot(binaxis="y",
                                        stackdir="center")

ggplot(dat1)+aes("",y=hwy)+geom_dotplot(binaxis="y",
                                        stackdir="up")
ggplot(dat1)+aes("",y=hwy)+geom_dotplot(binaxis="y",
                                        stackdir="down")
ggplot(dat1)+aes(x=drv,y=hwy)+geom_dotplot(
  binaxis = "y",stackdir = "center",dotsize = 0.65
)
#Boxplot
ggplot(dat1)+aes(x="",y=hwy)+geom_boxplot()
ggplot(dat1)+aes(x=drv,y=hwy)+geom_boxplot()

ggplot(dat1)+aes(x=drv,y=hwy)+geom_boxplot(varwidth = TRUE)
ggplot(dat1)+aes(x=drv,y=hwy)+geom_boxplot(varwidth = TRUE)+
  geom_jitter()
ggplot(dat1)+aes(x=drv,y=hwy)+geom_boxplot(varwidth = TRUE)+
  geom_jitter(alpha=0.25)
ggplot(dat1)+aes(x=drv,y=hwy)+geom_boxplot(varwidth = TRUE)+
  geom_jitter(alpha=0.25)+facet_wrap(~year)
ggplot(dat1)+aes(x=drv,y=hwy,fill = drv)+geom_boxplot(varwidth = TRUE)+
  geom_jitter(alpha=0.25)+facet_wrap(~year)

ggplot(dat1)+aes(x=drv,y=hwy,fill = drv)+geom_boxplot(varwidth = TRUE)+
  geom_jitter(alpha=0.25)+facet_wrap(~year)+
  theme(legend.position ="none")
ggplot(dat1)+aes(x=drv,y=hwy,fill = drv)+geom_boxplot(varwidth = TRUE)+
  geom_jitter(alpha=0.25)+facet_wrap(~year)+
  theme(legend.position ="none")+scale_fill_manual(
    values = c("darkred","darkgreen","steelblue")
  )


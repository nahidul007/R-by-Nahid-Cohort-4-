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
#barplot
#qualitative varibale 
ggplot(dat1)+aes(x=drv)+geom_bar()
ggplot(dat1)+aes(x=fct_infreq(drv))+geom_bar()
ggplot(dat1)+aes(x=fct_rev(fct_infreq(drv)))+geom_bar()
ggplot(dat1)+aes(x=drv,fill = drv)+geom_bar()
ggplot(dat1)+aes(x=drv,fill = drv)+geom_bar()+
  theme(legend.position = "none")
ggplot(dat1)+aes(x=drv,fill = year)+geom_bar()
ggplot(dat1)+geom_bar(aes(x=drv,fill = year),position = "fill")
ggplot(dat1)+geom_bar(aes(x=drv,fill = year),position = "dodge")
#Raincloud Plot
#install.packages("ggdist")
library(ggdist)
#density plot
dat1 %>% ggplot(aes(x=drv,y=hwy,fill=drv))+stat_halfeye(
  adjust = 0.5,
  width=0.5,
  justification=-0.2,
)+geom_boxplot(
  width=0.12,
  outlier.color = NA,
  alpha=0.5)+geom_point(aes(colour = drv),
             size=1.3,
             alpha=.3,
             position=position_jitter(seed = 1,
                                      width = 0.09))+coord_flip()+
  theme(legend.position = "none")
#Title and axis labels
p<-ggplot(dat1)+aes(x=displ,y=hwy)+geom_point()

p+labs(
  title = "Fuel effiecieny for 38 popular models of car",
  subtitle = "period 2000-2008",
  caption = "class-10",
  x="Engine diplacement",
  y="Highway miles per gallon"
)+theme(
  plot.title = element_text(
    hjust = 0.5,
    size = 12,
    color = "red",
    face = "bold"
  ),plot.subtitle = element_text(
    hjust = 0.5,
    size = 10,
    color = "gray",
    face = "italic"
  )
)
#Axis 

p+scale_x_continuous(breaks = seq(from=1,to=7,by=0.5))+
  scale_y_continuous(breaks = seq(from=10,to=45,by=5))
p+scale_x_log10()+scale_y_log10()
p+scale_x_continuous(limits = c(3,6))+
  scale_y_continuous(limits = c(20,30))

ggplot(dat1)+aes(x=displ*1000,y=hwy*10000)+geom_point()+
  scale_y_continuous(labels = scales::comma)

ggplot(dat1)+aes(x=displ,y=hwy/100)+geom_point()+
  scale_y_continuous(labels = scales::percent)
#legend
p+aes(color=class)+theme(legend.position = "top")+
  labs(color="nahid")
#shape,color,size and transparency
ggplot(dat1)+aes(x=displ,y=hwy)+geom_point(shape=4)
ggplot(dat1)+aes(x=displ,y=hwy)+geom_point(shape=3)
ggplot(dat1)+aes(x=displ,y=hwy)+geom_point(shape=2)
ggplot(dat1)+aes(x=displ,y=hwy,shape = drv)+geom_point()

ggplot(dat1)+aes(x=displ,y=hwy)+geom_point(color="red")
ggplot(dat1)+aes(x=displ,y=hwy)+geom_point()+aes(colour = drv)
p+aes(colour = drv)#qualitative varible
p+aes(color=cty)#quantatitive variable
p+aes(color=cty>median(cty))
p+annotate("text",
           x=6,
           y=40,
           label="aj amar mon valo nei\n p-value <000.5")
#smooth and regression line 
p+geom_smooth()
p+geom_smooth(method = lm,se=FALSE)
p+aes(color=drv,shape=drv)+geom_smooth(method = lm,se=FALSE)
#Facet
p+facet_grid(~drv)
p+facet_grid(drv~year)
p+facet_grid(~drv)+geom_smooth(method = lm)
#Themes
p+theme_bw()
p+theme_dark()
p
#install.packages("plotly")
library(plotly)
ggplotly(p)
#Combine Plots 
p_a<-ggplot(dat1)+aes(x=displ,y=hwy)+geom_point()
p_b<-ggplot(dat1)+aes(x=hwy)+geom_histogram()
p_c<-ggplot(dat1)+aes(x=drv,y=hwy)+geom_boxplot()
#install.packages("patchwork")
library(patchwork)
p_a+p_b+p_c
p_a/p_b/p_c
p_a+p_b/p_c
(p_a+p_b)/p_c
#save Plot
ggplot(dat1)+aes(x=displ,y=hwy)+geom_point()
ggsave("class10.png")
getwd()
j<-ggplot(dat1)+aes(x=displ,y=hwy)+geom_point()
ggsave("nahid.png",plot = j)
ggsave("nahid.png",plot = j,width = 15,height = 6,units = "in")

#nahid.png
#jpg,tiff,svg,pdf









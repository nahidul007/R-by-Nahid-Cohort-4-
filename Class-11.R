library(tidyverse)
library(ggplot2)
data<-iris
str(data)
head(data)
#install.packages("esquisse")
library(esquisse)
ggplot(data) +
  aes(x = Sepal.Length, y = Sepal.Width, colour = Species) +
  geom_point() +
  scale_color_hue(direction = 1) +
  theme_minimal()

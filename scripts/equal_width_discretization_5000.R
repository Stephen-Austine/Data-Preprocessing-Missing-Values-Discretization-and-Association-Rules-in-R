
library(ggplot2)

# diamonds dataset
data(diamonds)

diamonds_subset <- head(diamonds, 5000)

# View 5000
head(diamonds_subset)


df_price<-cut(diamonds_subset$price, breaks=5, labels=FALSE)

#new df_price
diamonds_subset$df_price=df_price

View(diamonds_subset)

summary(diamonds_subset)

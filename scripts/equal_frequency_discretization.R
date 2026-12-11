library(ggplot2)

# diamonds dataset
data(diamonds)

diamonds_subset <- head(diamonds, 5000)

# View 5000
head(diamonds_subset)

breaks1<-cut(diamonds_subset$price,breaks=quantile(diamonds_subset$price,probs=seq(0,1,0.2)),labels=FALSE)

diamonds_subset$breaks1=breaks1

View(breaks1)
summary(breaks1)
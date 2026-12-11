library(ggplot2)

# diamonds dataset
data(diamonds)

diamonds_subset <- head(diamonds, 5000)

# View 5000
head(diamonds_subset)

kmeans_clusters <- kmeans(diamonds_subset$price, centers = 5)$cluster

View(kmeans_clusters)
summary(kmeans_clusters)

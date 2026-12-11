library(tidyverse)

view(diamonds)

summary(diamonds)

# Create a contingency table to show the number of times each itemset occurs in the dataset
contingency_table <- table(diamonds$cut, diamonds$clarity)

view(contingency_table)
 
summary(contingency_table)

# Calculate the support for each itemset
support <- contingency_table / sum(contingency_table)
View(support)

summary(support)

# Calculate the confidence for each association rule
confidence <- contingency_table[lower.tri(contingency_table)] / contingency_table[colSums(contingency_table) > 0]

confidence

summary(confidence)

# 2
library(ggplot2)
data(diamonds)# Create a contingency table to show the number of times each itemset occurs in the dataset
contingency_table <- table(diamonds$cut, diamonds$clarity)
# Calculate the support for each
itemsetsupport <- contingency_table / sum(contingency_table)
View(support)
head(support)

# 3 
#Lift# Calculate lift
lift <- (confidence / support[colSums(contingency_table) > 0]) * 100
# Calculate interest 
interest <- (support[lower.tri(contingency_table)] / support[colSums(contingency_table) > 0]) * 100
# Print the lift and interest for each association rule
print(lift)
print(interest)
View(lift)

#4
# Calculate the confidence for each association ruleconfidence <- contingency_table[lower.tri(contingency_table)] / contingency_table[colSums(contingency_table) > 0]
#The lower.tri() function is used to create a lower triangular matrix from the contingency table. 
#This means that only the cells below the diagonal of the matrix are used.
print(support)
print(confidence)



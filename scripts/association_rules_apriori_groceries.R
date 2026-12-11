
library(arules)

data(Groceries)

inspect(head(Groceries))

summary(Groceries)

rules <- apriori(
  transactions, 
  parameter = list(supp = 0.01, conf = 0.5)
)

inspect(rules)


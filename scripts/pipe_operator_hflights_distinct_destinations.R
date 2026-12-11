# e1

ratio <- function(x, y) x/y
1 %>% ratio(2)

p <- 9%>%
  sqrt()
p

library(hflights)

hflights %>% select(Dest) %>% n_distinct()

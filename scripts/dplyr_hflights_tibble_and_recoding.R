#install.packages("printr")
library("printr")
library(tidyr)
library(knitr)
library("dplyr")

library("hflights")
#install.packages("hflights")
str(hflights)

hflights <- tbl_df(hflights)
a <- glimpse(hflights)
is.table(a)
is.data.frame(a)
as.table(a)
tbl_df(hflights)
w <- tibble(hflights)
is.table(w)
is.data.frame(w)


f <- head(mtcars, 1000)
as_tibble(f)



lut <- c("AA" = "American", "AS" = "Alaska", "B6" = "JetBlue", "CO" = "Continental")
        # Use lut to translate the UniqueCarrier column of hflights
        hflights$UniqueCarrier <- lut[hflights$UniqueCarrier]
        # Inspect the resulting raw values of your variables
        glimpse(hflights)

is.table(lut)
is.data.frame(lut)
is.vector(lut)

select(hflights, Origin, Dest)
dim(hflights)
org_dest <- select(hflights, Origin, Dest)

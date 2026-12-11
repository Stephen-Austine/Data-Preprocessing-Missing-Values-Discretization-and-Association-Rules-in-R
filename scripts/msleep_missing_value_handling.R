#missing values in R (are un known values)
library(tidyverse)
library(ggplot2)
data("msleep")
head(msleep)

dim(msleep)
names(msleep)

sapply(msleep, function(x) sum(is.na(x)))

msleep %>%
  map(is.na) %>%
  map(sum) %>%
  map(~ . / nrow(msleep) * 100) %>%
  bind_cols()

msleep_data<-msleep%>%
  select(vore,sleep_rem,sleep_cycle,brainwt)

msleep_data

dim(msleep_data)

msleep_data <- msleep_data%>%
  drop_na(vore)

msleep_data %>%
  replace_na(list(sleep_rem = 0L))

msleep_data %>%
  fill(brainwt, .direction = "up")

msleep_data %>%
  mutate(sleep_cycle = 
           replace_na(sleep_cycle, median(sleep_cycle, na.rm = T)))

msleep_data <- msleep_data %>%
  replace_na(list(sleep_rem = 0L)) %>%
  fill(brainwt, .direction = "up") %>%
  mutate(sleep_cycle = 
           replace_na(sleep_cycle,
                      median(sleep_cycle, na.rm = T)))

msleep_data


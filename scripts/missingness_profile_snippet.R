msleep%>%
  map(is.na)%>%
  map(sum)%>%
  map(~ . / nrow(msleep))%>%
  bind_cols()



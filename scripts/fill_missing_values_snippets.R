msleep_data<-msleep_data%>%
  replace_na(list(sleep_rem=0L))%>%
  fill(brainwt, .direction = “up”)%>%
  mutate(sleep_cycle=
           replace_na(sleep_cycle,
                      median(sleep_cycle, na.rm= T)))
msleep_data

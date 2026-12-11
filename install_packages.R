# Installs the CRAN packages used in this repository.
pkgs <- c("VIM", "arules", "caret", "corrplot", "dplyr", "ggplot2", "hflights", "printr", "psych", "tidyr", "tidyverse")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)

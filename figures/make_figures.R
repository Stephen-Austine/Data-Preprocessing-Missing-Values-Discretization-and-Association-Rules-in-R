# Figure generator -- run from the repository root:  Rscript figures/make_figures.R
# Output PNGs are written to ./images (override with the OUT environment variable).
out <- Sys.getenv("OUT", unset = "images"); dir.create(out, showWarnings = FALSE, recursive = TRUE)
library(ggplot2)
# Equal-width vs equal-frequency discretization of diamond price (first 5000 rows), as in the original scripts
d <- head(diamonds, 5000)
d$equal_width <- cut(d$price, breaks = 5, labels = FALSE)
d$equal_freq  <- cut(d$price, breaks = quantile(d$price, probs = seq(0, 1, 0.2)), labels = FALSE, include.lowest = TRUE)
d$kmeans5     <- { set.seed(1); km <- kmeans(d$price, centers = 5); rank(tapply(d$price, km$cluster, mean))[km$cluster] }
long <- rbind(data.frame(Bin = d$equal_width, Method = "Equal-width (5 bins)"), data.frame(Bin = d$equal_freq, Method = "Equal-frequency (5 bins)"), data.frame(Bin = d$kmeans5, Method = "K-means (5 clusters)"))
png(file.path(out, "discretization_methods_comparison.png"), width = 1400, height = 600, res = 120)
print(ggplot(long, aes(factor(Bin))) + geom_bar(fill = "#2c7fb8") + facet_wrap(~Method) + theme_minimal(base_size = 13) + labs(x = "Bin", y = "Number of diamonds", title = "How many observations land in each bin? (diamonds, n = 5000)")); dev.off()

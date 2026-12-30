library(sf)
library(rnaturalearth)
library(rnaturalearthdata)
library(ggplot2)


raw <- read.csv(file.choose(), colClasses = "character", check.names = FALSE)


header_rows <- which(raw$Entity == "Entity")
year <- "2017"   

t1 <- raw[1:(header_rows[1] - 1), ]
t1 <- t1[t1$Year == year & t1$Code != "", ]
overall <- data.frame(Code = t1$Code,
                      Gender = "Overall",
                      Percentage = as.numeric(t1[["Depression (%)"]]))


t2 <- raw[(header_rows[1] + 1):(header_rows[2] - 1), ]
t2 <- t2[t2$Year == year & t2$Code != "", ]

male   <- data.frame(Code = t2$Code, Gender = "Male",
                     Percentage = as.numeric(t2[[5]]))
female <- data.frame(Code = t2$Code, Gender = "Female",
                     Percentage = as.numeric(t2[[6]]))

combined_data <- rbind(male, female, overall)

world <- ne_countries(scale = "medium", returnclass = "sf")

map_list <- lapply(c("Male", "Female", "Overall"), function(g) {
  m <- merge(world, combined_data[combined_data$Gender == g, ],
             by.x = "iso_a3_eh", by.y = "Code", all.x = TRUE)
  m$Gender <- g
  m
})
map_data <- do.call(rbind, map_list)
map_data$Gender <- factor(map_data$Gender,
                          levels = c("Male", "Female", "Overall"))

p <- ggplot(map_data) +
  geom_sf(aes(fill = Percentage), linewidth = 0.1) +
  facet_wrap(~ Gender, ncol = 1) +
  scale_fill_viridis_c(option = "plasma", na.value = "lightgray",
                       name = "Depression (%)") +
  theme_minimal() +
  labs(title = paste("Depression Prevalence by Country,", year),
       subtitle = "Male, female and overall")

print(p)


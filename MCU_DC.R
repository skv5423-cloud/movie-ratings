library(tidyverse)
movies <- read.csv("Data/raw/MCU_vs_DC_Movies.csv")

#clean movie data set by dropping unneccesary columns
movies <- movies %>% select (-c(Content_Rating, Runtime, Genre, Overview, Directors, Starring, Votes))

movies_clean <- movies %>%
  filter(!is.na(IMDB_rating))

mean_rating <- movies_clean %>%
  group_by(Comic)%>%
  summarise(avg_rating = mean(IMDB_rating))

mean_rating

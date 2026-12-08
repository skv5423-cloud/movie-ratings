library(tidyverse)
movies <- read.csv("Data/raw/MCU_vs_DC_Movies.csv")

#clean movie data set by dropping unneccesary columns
movies <- movies %>% select (-c(Content_Rating, Runtime, Genre, Overview, Directors, Starring, Votes))

#takes care of null value in imdb_rating
movies_clean <- movies %>%
  filter(!is.na(IMDB_rating))

#arrange by movie ratings
movies_clean <- movies_clean %>% 
  arrange(desc(IMDB_rating))

mean_rating <- movies_clean %>%
  group_by(Comic)%>%
  summarise(avg_rating = mean(IMDB_rating))

mean_rating

# Marvel movie distribution
marvel_ratings <- movies_clean %>%
  filter(Comic == 'MCU') 

ggplot(marvel_ratings, aes(x = IMDB_rating)) +
  geom_histogram(binwidth = 0.5) +
  labs(
    title = "Distribution of Marvel Movie Ratings",
    x = "IMDB rating"
    )

# DC movie distribution
dc_ratings <- movies_clean %>% 
  filter(Comic == "DC")

ggplot(dc_ratings, aes(x = IMDB_rating)) +
  geom_histogram(binwidth = 0.5)+
  labs(
    title = "Distribution of DC Movie Ratings",
    x = "IMDB rating"
  )
<<<<<<< HEAD

=======
>>>>>>> 4a38ea60303393204dee10387d24c73f1c694151

# Summary Statistics Table
movies_clean %>%
  group_by(Comic) %>%
  summarise(num_rows = n(),
            mean_rating = mean(IMDB_rating),
            median_rating = median(IMDB_rating),
            sd_ratings = sd(IMDB_rating),
            q1 = quantile(IMDB_rating, 0.25),
            q3 = quantile(IMDB_rating, 0.75),
            iqr = IQR(IMDB_rating))

# Movie Boxplots
ggplot(movies_clean, aes(x=Comic, y=IMDB_rating, fill=Comic))+
  geom_boxplot() +
  labs(
<<<<<<< HEAD
    title = "Distribution of Movie Ratings",
    x = "Comic",
    y = "Movie Rating"
  )


#t test for the mean 
test <- t.test (marvel_ratings$IMDB_rating,
        dc_ratings$IMDB_rating,
        alternative = "greater")
test

#bar chart to represent marel movies having a higher on average rating than dc
average_ratings <- movies_clean %>%
  group_by(Comic) %>%
  summarise(avg_rating = mean(IMDB_rating))
average_ratings

ggplot(average_ratings, aes(x = Comic, y = avg_rating, fill = Comic)) +
  geom_col(width = 0.5) +
  labs(
    title = "Average Movie Ratings By Comic",
    x = "Comic",
    y = "Mean Rating"
=======
    title = "Side by Side Box Plots of Marvel and DC Movies",
    y = "IMDB rating"
>>>>>>> 4a38ea60303393204dee10387d24c73f1c694151
  )

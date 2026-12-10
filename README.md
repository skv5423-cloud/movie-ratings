# DC vs Marvel Movie Ratings
STAT 184 final project analyzing DC and Marvel movie ratings.

Group members: Anwi Janga, Sophie Vu
Question: On average, do Marvel movies have higher ratings than DC movies?

Dataset: https://www.kaggle.com/datasets/agarwalyashhh/dc-and-mcu
License: Apache 2.0

Planning:
Cleaning
1. Join 2 datasets using join() making sure to only include movies
2. Drop unnecessary columns such as Content_Rating, Runtime, Genre, Overview, Directors, Starring, Votes using select()
3. Remove rows with null IMDB rating using filter()
4. Arrange the dataset in descending rating order using arrange(desc())

EDA
Use summary statistics on each movie type. We will include...

How to Render:

Adapted Code:
No source of AI was used on this project.
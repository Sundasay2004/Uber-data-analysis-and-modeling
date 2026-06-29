options(timeout = 600)
install.packages("ggplot2", method = "wininet")
install.packages("ggthemes", method = "wininet")
install.packages("lubridate", method = "wininet")
install.packages("dplyr", method = "wininet")
install.packages("tidyr", method = "wininet")
install.packages("DT", method = "wininet")
install.packages("scales", method = "wininet")

library(ggplot2) 
library(ggthemes) 
library(lubridate) 
library(dplyr) 
library(tidyr) 
library(DT) 
library(scales) 

colors = c("#CC1011", "#665555", "#05a399", "#cfcaca", "#f5e840",
           "#0683c9", "#e075b0")
library(scales)
show_col(colors)

library(readr)

apr_data <- read_csv("D:\\DB\\datasets\\uber-raw-data-apr14.csv\\uber-raw-data-apr14.csv")
may_data <- read_csv("D:\\DB\\datasets\\uber-raw-data-may14.csv\\uber-raw-data-may14.csv")
jun_data <- read_csv("D:\\DB\\datasets\\uber-raw-data-jun14.csv\\uber-raw-data-jun14.csv")
jul_data <- read_csv("D:\\DB\\datasets\\uber-raw-data-jul14.csv\\uber-raw-data-jul14.csv")
aug_data <- read_csv("D:\\DB\\datasets\\uber-raw-data-aug14.csv\\uber-raw-data-aug14.csv")
sep_data <- read_csv("D:\\DB\\datasets\\uber-raw-data-sep14.csv\\uber-raw-data-sep14.csv")

head(apr_data)
head(may_data)
head(jun_data)
head(jul_data)
head(aug_data)
head(sep_data)

#combine
data_2014 <- rbind(apr_data,may_data,jun_data) 
nrow(data_2014)
View(data_2014)
dim(data_2014)

#first few rows 
head(data_2014) # Shows the beginning (April)
tail(data_2014) # Shows the end (June/September)

#format 
data_2014$Date.Time <- mdy_hms(data_2014$`Date/Time`)
data_2014$Time <- format(data_2014$Date.Time, format = "%H:%M:%S")
data_2014$day <- factor(day(data_2014$Date.Time))
data_2014$month <- factor(month(data_2014$Date.Time, label = TRUE))
data_2014$year <- factor(year(data_2014$Date.Time))
data_2014$dayofweek <- factor(wday(data_2014$Date.Time, label = TRUE))
View(data_2014)

# trips happen per day
summary(data_2014$dayofweek)
summary(data_2014$month)

data_2014$hour   <- factor(hour(hms(data_2014$Time))) 
data_2014$minute <- factor(minute(hms(data_2014$Time))) 
data_2014$second <- factor(second(hms(data_2014$Time)))

#Viewing the final formatted data
View(data_2014)
write_csv(data_2014, "D:/datasets/Uber_Formatted_Final.csv")
head(data_2014, 10)
#Final check of the new columns
str(data_2014)
#view graph
library(ggplot2)
ggplot(data_2014, aes(x=hour)) + 
  geom_bar(fill = "Pink") + 
  ggtitle("Uber Pickups by Hour") +
  theme_minimal()

#summrize by hours
hour_data <- data_2014 %>% 
  group_by(hour) %>% 
  dplyr::summarize(Total = n())  
datatable(hour_data) 

library(dplyr)
library(scales)
# Group the data by hour and count the total trips
hour_data <- data_2014 %>%
  group_by(hour) %>%
  summarize(Total = n())
head(hour_data)
ggplot(hour_data, aes(x = hour, y = Total)) +  
  geom_bar(stat = "identity", fill = "green", color = "yellow") + 
  ggtitle("Trips Every Hour") + 
  theme(legend.position = "none") + 
  scale_y_continuous(labels = comma)

month_hour <- data_2014 %>% 
  group_by(month, hour) %>% 
  dplyr::summarize(Total = n(), .groups = "drop")
# Check the first few rows of new table
head(month_hour)
ggplot(month_hour, aes(hour, month, fill = Total)) +
  geom_tile(color = "blue") +
  ggtitle("Heatmap of Trips by Month and Hour") +
  scale_fill_gradient(low = "pink", high = "yellow", labels = comma) +
  theme_minimal()

# summary table
day_month_group <- data_2014 %>% 
  group_by(month, day) %>% 
  dplyr::summarize(Total = n(), .groups = "drop") 
# Create the Stacked Bar Chart
ggplot(day_month_group, aes(x = day, y = Total, fill = month)) +  
  geom_bar(stat = "identity") + 
  ggtitle("Trips by Day and Month") + 
  scale_y_continuous(labels = comma) + 
  scale_fill_manual(values = colors) +
  theme_minimal()

# 1. Create the summary table
month_group <- data_2014 %>% 
  group_by(month) %>% 
  dplyr::summarize(Total = n())  
# 2. Display the interactive table (check your 'Viewer' tab in RStudio)
datatable(month_group) 
# 3. Create the bar chart
ggplot(month_group, aes(x = month, y = Total, fill = month)) +  
  geom_bar(stat = "identity") + 
  ggtitle("Total Uber Trips by Month (2014)") + 
  theme_minimal() +
  theme(legend.position = "none") + 
  scale_y_continuous(labels = comma) + 
  scale_fill_manual(values = colors)


# Plotting Trips by Base, grouped by Day of the Week
ggplot(data_2014, aes(x = Base, fill = dayofweek)) +  
  geom_bar(position = "dodge") + 
  ggtitle("Uber Trips by Base and Day of the Week") + 
  scale_y_continuous(labels = comma) + 
  scale_fill_manual(values = colors) +
  theme_minimal()

# Group by hour and count the total pickups
hour_data <- data_2014 %>% 
  group_by(hour) %>% 
  summarize(Total = n()) %>%
  mutate(Percentage = (Total / sum(Total)) * 100)
datatable(hour_data)


# Plotting the Hourly Data
library(ggplot2)
library(scales)
ggplot(hour_data, aes(x = hour, y = Total)) +  
  geom_bar(stat = "identity", fill = "pink", color = "green") + 
  ggtitle("Total Uber Trips Every Hour (Combined Data)") + 
  xlab("Hour of Day (0-23)") +
  ylab("Total Pickups") +
  scale_y_continuous(labels = comma) + 
  theme_minimal() +
  theme(legend.position = "none")


# Summarize by Month and Hour
month_hour <- data_2014 %>% 
  group_by(month, hour) %>% 
  dplyr::summarize(Total = n(), .groups = "drop")
head(month_hour)
ggplot(month_hour, aes(x = hour, y = month, fill = Total)) +
  geom_tile(color = "white") +
  ggtitle("Heatmap of Uber Trips: Month vs. Hour") +
  # Using a "Hot" color scale to show intensity
  scale_fill_gradient(low = "white", high = "firebrick", labels = comma) +
  theme_minimal() +
  xlab("Hour of Day") +
  ylab("Month")

# 1. Prepare the numbers for the model (Hour and TotalTrips)
cluster_input <- model_data %>% select(hour, TotalTrips)

# 2. Scale the data (Required so 'TotalTrips' doesn't overpower 'hour')
cluster_scaled <- scale(cluster_input)

# 3. Run the K-Means algorithm
set.seed(123)
km_result <- kmeans(cluster_scaled, centers = 3, nstart = 25)

# 4. THE CRITICAL STEP: Create the 'cluster' column in your data frame
# This takes the 'cluster' vector from the km_result and adds it to model_data
model_data$cluster <- as.factor(km_result$cluster)

# 5. NOW you can run the group_by without the error
cluster_summary <- model_data %>%
  group_by(cluster) %>%
  summarize(
    Average_Trips = mean(TotalTrips),
    Min_Trips = min(TotalTrips),
    Max_Trips = max(TotalTrips)
  )
# View the final result
print(cluster_summary)
colnames(model_data)
ggplot(model_data, aes(x = hour, y = TotalTrips, color = cluster)) +
  geom_point(size = 3, alpha = 0.7) +
  scale_color_manual(values = colors) + 
  ggtitle("Uber Demand Clusters (High, Med, Low)") +
  theme_minimal()



# ==========================================
# K-MEANS CLUSTERING ON UBER TIME PATTERNS
# ==========================================

library(cluster)
library(ggplot2)
library(dplyr)
library(DT)
library(scales)
library(lubridate)

cat("Starting corrected K-means clustering on Uber time data...\n")
# Step 1: Keep only valid datetime rows
kmeans_base_data <- data_2014 %>%
  filter(!is.na(Date.Time))

cat("Valid datetime rows retained for clustering:\n")
print(nrow(kmeans_base_data))
# Step 2: Create clean numeric time variables
kmeans_base_data <- kmeans_base_data %>%
  mutate(
    hour_num  = hour(Date.Time),
    day_num   = day(Date.Time),
    month_num = month(Date.Time),
    wday_num  = wday(Date.Time, week_start = 1),   # Monday = 1
    month_lbl = month(Date.Time, label = TRUE, abbr = TRUE),
    day_lbl   = wday(Date.Time, label = TRUE, abbr = TRUE, week_start = 1)
  )

cat("Numeric time variables created successfully.\n")

# Step 3: Aggregate trips by month + weekday + hour
# One row = one time bucket
time_cluster_data <- kmeans_base_data %>%
  group_by(month_num, month_lbl, wday_num, day_lbl, hour_num) %>%
  summarise(trips = n(), .groups = "drop") %>%
  arrange(month_num, wday_num, hour_num)

cat("Time-based aggregated dataset created successfully.\n")
print(dim(time_cluster_data))

datatable(head(time_cluster_data, 20), options = list(pageLength = 10))


# Step 4: Prepare K-means input
kmeans_input <- time_cluster_data %>%
  transmute(
    hour_num  = as.numeric(hour_num),
    wday_num  = as.numeric(wday_num),
    month_num = as.numeric(month_num),
    trips     = as.numeric(trips)
  )

# Keep only complete cases, and keep matching rows in time_cluster_data
valid_idx <- complete.cases(kmeans_input)
kmeans_input <- kmeans_input[valid_idx, ]
time_cluster_model_data <- time_cluster_data[valid_idx, ]

cat("Rows used for model training:\n")
print(nrow(kmeans_input))

# Step 5: Scale features
kmeans_scaled <- scale(kmeans_input)

cat("Feature matrix prepared and scaled.\n")
# Step 6: Find best K using Elbow + Silhouette
set.seed(123)

max_k <- min(8, nrow(kmeans_scaled) - 1)

if (max_k < 2) {
  stop("Not enough rows for K-means clustering after preprocessing.")
}

k_range <- 2:max_k

wss <- sapply(k_range, function(k) {
  kmeans(kmeans_scaled, centers = k, nstart = 25, iter.max = 100)$tot.withinss
})

dist_mat <- dist(kmeans_scaled)

silhouette_scores <- sapply(k_range, function(k) {
  km_tmp <- kmeans(kmeans_scaled, centers = k, nstart = 25, iter.max = 100)
  mean(cluster::silhouette(km_tmp$cluster, dist_mat)[, 3])
})

k_eval <- data.frame(
  k = k_range,
  wss = wss,
  silhouette = silhouette_scores
)

datatable(k_eval, options = list(pageLength = 10))

# Elbow plot
ggplot(k_eval, aes(x = k, y = wss)) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  ggtitle("Elbow Method for K-means") +
  xlab("Number of Clusters (K)") +
  ylab("Within-Cluster Sum of Squares") +
  theme_minimal()

# Silhouette plot
ggplot(k_eval, aes(x = k, y = silhouette)) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  ggtitle("Silhouette Score for K-means") +
  xlab("Number of Clusters (K)") +
  ylab("Average Silhouette Score") +
  theme_minimal()

best_k <- k_eval$k[which.max(k_eval$silhouette)]
cat("Best K selected from silhouette score:", best_k, "\n")

# Step 7: Train final K-means model
et.seed(123)
kmeans_time_model <- kmeans(kmeans_scaled, centers = best_k, nstart = 50, iter.max = 100)
cat("Final K-means model trained successfully.\n")
# Assign clusters back to the SAME rows used in training
time_cluster_model_data$cluster <- factor(kmeans_time_model$cluster)

# Step 8: Convert cluster centers back to original scale
scaled_center <- attr(kmeans_scaled, "scaled:center")
scaled_scale  <- attr(kmeans_scaled, "scaled:scale")
cluster_centers_original <- as.data.frame(
  sweep(kmeans_time_model$centers, 2, scaled_scale, "*")
)

cluster_centers_original <- as.data.frame(
  sweep(cluster_centers_original, 2, scaled_center, "+")
)

cluster_centers_original$cluster <- factor(1:nrow(cluster_centers_original))

cluster_centers_original <- cluster_centers_original %>%
  select(cluster, everything())

datatable(cluster_centers_original, options = list(pageLength = 10))

cat("Cluster centers converted back to original scale.\n")

# Step 9: Cluster summary
cluster_summary <- time_cluster_model_data %>%
  group_by(cluster) %>%
  summarise(
    observations = n(),
    avg_hour = round(mean(hour_num), 2),
    avg_weekday = round(mean(wday_num), 2),
    avg_month = round(mean(month_num), 2),
    avg_trips = round(mean(trips), 2),
    min_trips = min(trips),
    max_trips = max(trips),
    .groups = "drop"
  )

datatable(cluster_summary, options = list(pageLength = 10))

# Step 10: Add readable labels
if (nrow(cluster_summary) == 2) {
  cluster_labels <- cluster_summary %>%
    arrange(avg_trips) %>%
    mutate(pattern_label = c("Low Demand Time", "High Demand Time"))
} else if (nrow(cluster_summary) == 3) {
  cluster_labels <- cluster_summary %>%
    arrange(avg_trips) %>%
    mutate(pattern_label = c("Low Demand Time", "Moderate Demand Time", "High Demand Time"))
} else {
  cluster_labels <- cluster_summary %>%
    arrange(avg_trips) %>%
    mutate(pattern_label = paste("Pattern", row_number()))
}

datatable(cluster_labels, options = list(pageLength = 10))

# Merge readable labels back
time_cluster_model_data <- time_cluster_model_data %>%
  left_join(cluster_labels %>% select(cluster, pattern_label), by = "cluster")


# Step 11: Visualizations
# 11A. Hour vs trips
ggplot(time_cluster_model_data, aes(x = hour_num, y = trips, color = cluster)) +
  geom_point(size = 2, alpha = 0.8) +
  ggtitle("K-means Clusters: Hour vs Trip Volume") +
  xlab("Hour of Day") +
  ylab("Trips") +
  theme_minimal()

# 11B. Facet by weekday
ggplot(time_cluster_model_data, aes(x = hour_num, y = trips, color = cluster)) +
  geom_point(size = 1.8, alpha = 0.75) +
  facet_wrap(~ day_lbl, ncol = 4) +
  ggtitle("K-means Clusters by Weekday and Hour") +
  xlab("Hour of Day") +
  ylab("Trips") +
  theme_minimal()

# 11C. Cluster heatmap across month and weekday
ggplot(time_cluster_model_data, aes(x = hour_num, y = day_lbl, fill = cluster)) +
  geom_tile() +
  facet_wrap(~ month_lbl, ncol = 3) +
  ggtitle("Cluster Heatmap by Month, Weekday, and Hour") +
  xlab("Hour of Day") +
  ylab("Day of Week") +
  theme_minimal()

# 11D. Average trips per cluster
ggplot(cluster_summary, aes(x = cluster, y = avg_trips, fill = cluster)) +
  geom_col() +
  ggtitle("Average Trips per Cluster") +
  xlab("Cluster") +
  ylab("Average Trips") +
  theme_minimal() +
  theme(legend.position = "none")

# 11E. Pattern labels bar chart
ggplot(cluster_labels, aes(x = pattern_label, y = avg_trips, fill = cluster)) +
  geom_col() +
  ggtitle("Demand Pattern by Cluster") +
  xlab("Pattern Label") +
  ylab("Average Trips") +
  theme_minimal()

cat("Corrected K-means clustering workflow completed successfully.\n")
cat("Objects created:\n")
cat("1. time_cluster_data\n")
cat("2. time_cluster_model_data\n")
cat("3. k_eval\n")
cat("4. kmeans_time_model\n")
cat("5. cluster_centers_original\n")
cat("6. cluster_summary\n")
cat("7. cluster_labels\n")

# VISUALIZATION OF FINAL K-MEANS MODEL
library(ggplot2)
library(dplyr)
library(DT)
library(scales)
library(lubridate)

cat("Creating final visualizations for K-means model...\n")
# 1. View important result tables
View(cluster_centers_original)
View(cluster_summary)
View(cluster_labels)
View(head(time_cluster_model_data, 30))

datatable(cluster_centers_original, options = list(pageLength = 10))
datatable(cluster_summary, options = list(pageLength = 10))
datatable(cluster_labels, options = list(pageLength = 10))

# 2. PCA visualization of clusters
pca_result <- prcomp(kmeans_scaled, center = TRUE, scale. = TRUE)

pca_plot_data <- as.data.frame(pca_result$x[, 1:2])
pca_plot_data$cluster <- factor(kmeans_time_model$cluster)

p_pca <- ggplot(pca_plot_data, aes(x = PC1, y = PC2, color = cluster)) +
  geom_point(size = 3, alpha = 0.8) +
  ggtitle("PCA View of K-means Clusters") +
  xlab("Principal Component 1") +
  ylab("Principal Component 2") +
  theme_minimal()

print(p_pca)

# 3. Hour vs Trips colored by cluster
_hour_trips <- ggplot(time_cluster_model_data, aes(x = hour_num, y = trips, color = cluster)) +
  geom_point(size = 2.5, alpha = 0.8) +
  ggtitle("Clusters by Hour and Trip Volume") +
  xlab("Hour of Day") +
  ylab("Trips") +
  theme_minimal()

print(p_hour_trips)

# 4. Clusters by weekday and hour
_weekday_hour <- ggplot(time_cluster_model_data, aes(x = hour_num, y = trips, color = cluster)) +
  geom_point(size = 2, alpha = 0.75) +
  facet_wrap(~ day_lbl, ncol = 4) +
  ggtitle("Clusters by Weekday and Hour") +
  xlab("Hour of Day") +
  ylab("Trips") +
  theme_minimal()

print(p_weekday_hour)

# 5. Heatmap of clusters by month, weekday, and hour
_heatmap <- ggplot(time_cluster_model_data, aes(x = hour_num, y = day_lbl, fill = cluster)) +
  geom_tile() +
  facet_wrap(~ month_lbl, ncol = 3) +
  ggtitle("Cluster Heatmap by Month, Weekday, and Hour") +
  xlab("Hour of Day") +
  ylab("Day of Week") +
  theme_minimal()

print(p_heatmap)

# 6. Average trips per cluster
# ------------------------------------------
p_avg_cluster <- ggplot(cluster_summary, aes(x = cluster, y = avg_trips, fill = cluster)) +
  geom_col() +
  ggtitle("Average Trips per Cluster") +
  xlab("Cluster") +
  ylab("Average Trips") +
  theme_minimal() +
  theme(legend.position = "none")

print(p_avg_cluster)

# 7. Demand pattern label plot
# ------------------------------------------
p_pattern <- ggplot(cluster_labels, aes(x = pattern_label, y = avg_trips, fill = cluster)) +
  geom_col() +
  ggtitle("Demand Pattern by Cluster") +
  xlab("Pattern Label") +
  ylab("Average Trips") +
  theme_minimal()

print(p_pattern)


# 8. Cluster distribution count
cluster_count <- time_cluster_model_data %>%
  count(cluster)

datatable(cluster_count, options = list(pageLength = 10))

p_count <- ggplot(cluster_count, aes(x = cluster, y = n, fill = cluster)) +
  geom_col() +
  ggtitle("Number of Time Buckets in Each Cluster") +
  xlab("Cluster") +
  ylab("Count of Time Buckets") +
  theme_minimal() +
  theme(legend.position = "none")

print(p_count)

cat("All K-means visualizations created successfully.\n")

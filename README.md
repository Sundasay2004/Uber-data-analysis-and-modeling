# 🚖 Uber Trip Demand Analysis and Time Pattern Clustering using R

## 📌 Overview

This project analyzes the **Uber Pickup Dataset (2014)** using the **R programming language** to discover patterns in Uber trip demand. The analysis follows a complete data science workflow, including data preprocessing, feature engineering, exploratory data analysis (EDA), data visualization, and unsupervised machine learning.

The project combines the **April, May, and June 2014** Uber datasets into a single dataset and explores how trip demand varies across different hours, days of the week, and months. Finally, a **K-Means Clustering** model is applied to identify different demand patterns based on time-related features.

---

# 🎯 Objectives

The main objectives of this project are:

* Import and combine Uber trip datasets
* Clean and preprocess raw data
* Extract useful time-based features
* Perform exploratory data analysis
* Visualize Uber trip patterns
* Analyze hourly, daily, and monthly demand
* Identify demand clusters using K-Means Clustering
* Interpret cluster results using statistical summaries and visualizations

---

# 📂 Dataset

The project uses the **Uber Pickup Dataset (2014)**.

The following monthly datasets are loaded:

* April 2014
* May 2014
* June 2014
* July 2014
* August 2014
* September 2014

However, the analysis performed in this project combines **April, May, and June** into a single dataset for processing and visualization.

Each dataset contains information including:

* Date and Time of pickup
* Latitude
* Longitude
* Uber Base

---

# 🛠 Technologies Used

* R Programming
* ggplot2
* dplyr
* tidyr
* lubridate
* readr
* DT
* scales
* cluster

---

# 📚 Project Workflow

## 1. Data Import

Multiple CSV files are imported using **readr**.

The monthly datasets are loaded into R for further analysis.

---

## 2. Data Integration

The April, May, and June datasets are merged into one dataset using:

* `rbind()`

This creates a single dataset for analysis.

---

## 3. Data Preprocessing

The raw dataset is cleaned and formatted before analysis.

The preprocessing steps include:

* Converting Date/Time into proper datetime format
* Creating a Time column
* Formatting dates
* Organizing data for analysis

---

## 4. Feature Engineering

Several new features are extracted from the Date/Time column, including:

* Hour
* Minute
* Second
* Day
* Month
* Year
* Day of Week

These engineered features are later used for visualization and clustering.

---

## 5. Exploratory Data Analysis (EDA)

Exploratory Data Analysis is performed to understand Uber pickup behavior.

The analysis focuses on questions such as:

* Which hour has the highest number of pickups?
* Which month contains the highest trip volume?
* Which Uber Base handles the most trips?
* How does demand change throughout the day?

---

## 6. Data Aggregation

Using **dplyr**, the data is grouped into meaningful summaries.

Examples include:

* Trips by hour
* Trips by month
* Trips by day
* Trips by Uber Base
* Month and hour combinations

These summaries are used for visualization and machine learning.

---

# 📊 Visualizations

Several visualizations are created using **ggplot2**.

### Hourly Pickup Distribution

Displays Uber pickups for every hour of the day.

---

### Hourly Trip Count

Shows the total number of trips recorded during each hour.

---

### Month vs Hour Heatmap

Illustrates pickup intensity across different months and hours.

---

### Monthly Trip Distribution

Compares the total number of Uber trips for each month included in the analysis.

---

### Trips by Uber Base

Compares Uber pickup activity among different Uber operational bases.

---

### Interactive Tables

Interactive summary tables are generated using the **DT** package for easier exploration of grouped data.

---

# 🤖 Machine Learning

## K-Means Clustering

This project applies **K-Means Clustering**, an unsupervised machine learning algorithm, to identify different Uber demand patterns.

The clustering model uses time-related variables including:

* Hour
* Day of Week
* Month
* Trip Count

---

## Feature Scaling

Before clustering, the selected features are standardized using:

* `scale()`

Feature scaling ensures that variables with larger numerical ranges do not dominate the clustering process.

---

## Selecting the Optimal Number of Clusters

Two evaluation techniques are used to determine the best number of clusters.

### Elbow Method

The Elbow Method evaluates different values of K using Within-Cluster Sum of Squares (WSS).

### Silhouette Score

The Silhouette Score measures how well each observation fits within its assigned cluster.

The optimal number of clusters is selected based on the highest silhouette score.

---

## Cluster Analysis

After training the model, the project calculates summary statistics for each cluster, including:

* Average trips
* Minimum trips
* Maximum trips
* Average hour
* Average weekday
* Average month

Each cluster is assigned a descriptive demand label such as:

* Low Demand Time
* Moderate Demand Time
* High Demand Time

---

## PCA Visualization

Principal Component Analysis (PCA) is used to visualize the clustering results in two dimensions.

This makes it easier to observe the separation between different demand clusters.

---

# 📈 Results

The analysis identifies several important patterns in Uber demand.

Some key findings include:

* Uber demand changes significantly throughout the day.
* Certain hours consistently experience higher pickup activity.
* Trip volume varies across different months.
* Different Uber Bases handle different numbers of trips.
* K-Means clustering successfully groups similar time periods based on demand.
* Cluster analysis distinguishes between low, moderate, and high demand periods.

---

# 📁 Project Structure

```text
Uber-Trip-Demand-Analysis/
│
├── data/
│   ├── uber-raw-data-apr14.csv
│   ├── uber-raw-data-may14.csv
│   ├── uber-raw-data-jun14.csv
│   ├── uber-raw-data-jul14.csv
│   ├── uber-raw-data-aug14.csv
│   └── uber-raw-data-sep14.csv
│
├── analysis.R
├── README.md
└── images/
```

---

# 📚 Data Science Concepts Used

* Data Collection
* Data Integration
* Data Preprocessing
* Data Cleaning
* Feature Engineering
* Date-Time Processing
* Exploratory Data Analysis (EDA)
* Data Aggregation
* Data Visualization
* Interactive Reporting
* Feature Scaling
* Unsupervised Machine Learning
* K-Means Clustering
* Elbow Method
* Silhouette Analysis
* Principal Component Analysis (PCA)
* Cluster Interpretation

---

# 🚀 Future Improvements

Possible future improvements include:

* Combine all six months into a single analysis.
* Perform location-based analysis using latitude and longitude.
* Build an interactive dashboard using Shiny.
* Compare K-Means with other clustering algorithms such as DBSCAN or Hierarchical Clustering.
* Extend the analysis with additional time-series or predictive models.

---

# 👩‍💻 Author

**Sundas Malik**

Bachelor of Data Science (BDS)

COMSATS University Islamabad

---

## ⭐ Repository Highlights

* Complete Data Science workflow in R
* Real-world Uber trip dataset
* Data preprocessing and feature engineering
* Exploratory Data Analysis (EDA)
* Professional visualizations with ggplot2
* Interactive tables using DT
* K-Means clustering for demand pattern discovery
* Elbow Method and Silhouette Score for cluster evaluation
* PCA visualization of clusters
* Business-oriented interpretation of Uber demand patterns

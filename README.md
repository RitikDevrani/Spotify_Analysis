# Spotify Data Analysis (SQL Project)
## Project Overview

This project performs data analysis on Spotify music data using SQL to understand trends related to songs, artists, popularity, and album types.

The analysis helps identify top performing songs, most popular artists, song duration patterns, and music trends over time. The project demonstrates how SQL can be used to extract insights from structured datasets.

## Objectives

The main objectives of this project are:

• Analyze Spotify music dataset using SQL queries

• Identify top performing songs and artists

• Understand popularity trends in music

• Analyze song duration and popularity relationship

• Compare explicit and non-explicit songs

• Generate insights useful for music trend analysis

## Dataset Description

The dataset contains information about songs available on Spotify such as:

• Date

• Song Name

• Artist

• Popularity Score

• Song Duration

• Album Type

• Total Tracks in Album

• Release Date

• Explicit Content Indicator

• Album Cover URL

## Technologies Used

This project uses the following tools:

• MySQL

• SQL Queries

• MySQL Workbench

• CSV Dataset

## Project Workflow
1 Data Import

The dataset was imported into MySQL using LOAD DATA INFILE after creating the database and table structure.

Example:

  CREATE DATABASE Spotify_Analysis;
  
  USE Spotify_Analysis;
  
  CREATE TABLE Spotify(
  
  date VARCHAR(50),
  
  position INT,
  
  song VARCHAR(150),
  
  artist VARCHAR(100),
  
  popularity INT,
  
  duration_ms INT,
  
  album_type VARCHAR(100),
  
  total_tracks INT,
  
  release_date VARCHAR(100),
  
  is_explicit VARCHAR(100),
  
  album_cover_url VARCHAR(100)
  
  );

2 Data Cleaning

Data preprocessing steps included:

• Converting date columns into proper date format

• Handling inconsistent date formats

• Preparing the dataset for analysis

Example:

UPDATE Spotify
  
  SET date = STR_TO_DATE(date,'%m/%d/%Y');

3 Exploratory Data Analysis (SQL Queries)

Multiple SQL queries were written to analyze the dataset.

Some important analysis includes:

• Top performing songs

• Most popular artists

• Average song duration

• Explicit vs Non-explicit songs

• Album type distribution

• Songs released per year

• Artist song frequency

Example query:

  SELECT artist, AVG(popularity) AS Avg_Popularity
  
  FROM Spotify
  
  GROUP BY artist
  
  
  ORDER BY Avg_Popularity DESC
  
  LIMIT 10;

## Key Insights

Some important insights from the analysis:

• Certain artists appear frequently in the Top 50 global charts

• Songs with medium duration often show higher popularity

• Explicit songs make up a noticeable portion of popular tracks

• Album releases vary significantly across years

• Some artists dominate the charts with multiple songs

Project Structure

Spotify-Data-Analysis

• Spotify_Analysis.sql

• Top-50-world.csv

• README.md

## How to Run This Project
1 Clone the Repository

    https://github.com/your-username/spotify-data-analysis.git

2 Open MySQL Workbench

Create a new database and run the SQL script.

3 Import the Dataset

Place the dataset file inside the MySQL uploads folder and run:

  LOAD DATA INFILE 'Top-50-world.csv'
  
  INTO TABLE Spotify;

4 Run the Queries

Execute the SQL queries in the script to generate insights.

Future Improvements

Possible future enhancements include:

• Building Power BI dashboard for music analysis

• Creating visualizations for music trends

• Performing advanced SQL analytics

• Applying machine learning to predict song popularity

## Author

• Ritik Devrani

• Diploma in Computer Science

• BCA (IGNOU)

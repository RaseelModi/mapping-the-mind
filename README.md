# mapping-the-mind

**How To Use**

Open the src.R file in src/ and run the script. Upon being prompted to select the dataset, select mental_health.csv on data/ to run the program and achieve expected results.

**INTRODUCTION**

Mental Health is an essential part of overall well being and influences how humans go through their daily life. It affects how we interact with others and how we interact with ourselves as well.
In recent years issues like depression, anxiety, and stress are increasing at an alarming rate. They are affecting individuals of all ages and gender worldwide. Many of the countries in the world report mental problem cases every year.
Despite all this, the awareness about this issue is very limited in many regions of the world.
This Data visualisation project helps to make the complex data of mental health problems easier to understand and comprehend.


**ABOUT THE PROJECT**

*Project Overview* :

This project focuses on the analysis of mental health trends around the globe. It uses real world data to compare the trends Gender wise in recent years.

*Project Significance* :

This project helps us in understanding the global mental health trends and spread awareness about the alarmingly degrading mental health of individuals.
This project is an example of how data science can be applied to social issues.

**OBJECTIVES OF THE PROJECT**

1. To analyse global mental health data of recent years: study of prevalence of mental health issues globally .
2. To analyse gender based differences: Compare mental health data between males and females.
3. To Identify highest and lowest affected regions of the world: Highlight extreme values.
4. To create visual representation of data using R studio: Use of data science in social issues.

**TOOLS AND TECHNOLOGIES USED**

1. R Programming Language
2. RStudio
3. Kaggle Dataset
4. R Libraries:

● ggplot2 – For creating bar charts and visual graphs.
● dplyr – For data manipulation and summarization.
● sf – For handling spatial (map) data.
● rnaturalearth – For obtaining world map data.
● rnaturalearthdata – Supporting map dataset package.

**SYSTEM REQUIREMENTS**

1. Hardware Requirements:

● A computer.
● Minimum 4 GB RAM.
● At least 2 GB free storage space.
● Stable internet connection (for downloading packages and dataset).

2. Software Requirements:

● R Programming Language (latest stable version).
● RStudio (latest version).
● Required R libraries:
● ggplot2
● dplyr
● sf
● rnaturalearth
● rnaturalearthdata
● Web browser (for Kaggle dataset download and documentation).

3. Operating System: Windows 10/11

**PROBLEM STATEMENT**

1. How can global mental health data be effectively analyzed and visualized to identify patterns and differences across countries and genders?

Mental health problems are increasing rapidly across the world. Many of the countries are affected with one issue or the other but as a whole are affected at a very large amount in every other way.
Although, this being the case, there is very less to no awareness about the consequences of mental health issues.
The suffering individuals are uneducated about the consequences as well.
And gender based differences provided generally do not give clear outputs resulting in the lack of gender based data visualisation of mental health issues.

*THE FOUR W’S* :
● Who: People suffering from mental health issues, and researchers and policymakers.
● What: Increase in mental health issues and the difficulty in comparing the trends in other countries and among women and men.
● Where: Various countries around the globe.
● Why: To better understand and raise awareness and identify areas of high risk through appropriate visualization.

**PROJECT DESIGN & DESCRIPTION**

*Structure of the project:*
1. Data Collection:

Data collected from Kaggle which contains country and genderwise mental health information.
Data stored in CSV format.

2. Data processing:

Imported dataset into R.
Cleaned missing or incorrect values.
Grouped data by country and gender.
Calculated averages and percentages.

3. Data Visualisation:

Created bar charts using ggplot2.
Created a world map using sf and rnaturalearth.
Added legends and color scales.

4. Output:

Visual outputs displayed in RStudio.
Results documented in Google Docs.

**Data Retrieval**

Source: https://www.kaggle.com/datasets/thedevastator/uncover-global-trends-in-mental-health-disorder


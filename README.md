# Student Performance Analysis: Predicting At-Risk Students

## Overview

Early identification of academically at-risk students allows schools to provide targeted support before poor performance leads to long-term academic challenges. This project combines **SQL exploratory data analysis** with **Python machine learning** to identify patterns associated with student success and predict which students may require academic intervention.

For this project, students with a **GPA below 2.5** are classified as **at risk**, representing a realistic threshold for early intervention.

The project demonstrates an end-to-end data science workflow, from database creation and exploratory analysis to predictive modeling and business recommendations.

---

## Business Problem

Educational institutions often have limited resources for tutoring and intervention programs. Identifying students who may be at risk of not graduating enables educators to provide support earlier, improving student outcomes while making more effective use of available resources.

This project explores whether academic, behavioral, and support-related factors can be used to predict student risk and support data-informed intervention strategies.

---

## Project Objectives

* Design and build a relational database using MySQL
* Perform exploratory data analysis (EDA) using SQL
* Identify factors associated with student performance
* Create an "At Risk" classification target based on GPA
* Train and compare multiple classification models
* Evaluate model performance using standard classification metrics
* Translate analytical findings into actionable business recommendations

---

## Dataset

**Source:** [Student Performance Dataset](https://www.kaggle.com/datasets/rabieelkharoua/students-performance-dataset)

The dataset contains information describing student academic performance and factors that may influence educational outcomes, including:

* Academic Performance (GPA)
* Study Habits
* Parental Involvement
* Extracurricular Activities

As well as:

* Demographic Details

---

## Tools & Technologies

| Category        | Technologies                                     |
| --------------- | ------------------------------------------------ |
| Programming     | Python, SQL                                      |
| Database        | MySQL                                            |
| Libraries       | Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn |
| Development     | VS Code, Jupyter Notebook                        |

---

## Project Structure

```text
student-performance-analysis/
│
├── data/
│   └── raw/
│       └── student_performance.csv
│
├── images/
│   ├── logistic_regression_confusion_matrix.png
│   ├── decision_tree_confusion_matrix.png
│   ├── decision_tree_feature_importance.png
│   ├── decision_tree_structure.png
│   ├── random_forest_confusion_matrix.png
│   ├── random_forest_feature_importance.png
│   └── model_performance_summary.png
│
├── notebooks/
│   └── student_risk_model.ipynb
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_table.sql
│   ├── 03_cleaning.sql
│   └── 04_analysis_queries.sql
│
└── README.md
```

---

## Skills Demonstrated

* Relational database design and data management using MySQL
* Exploratory data analysis (EDA) using SQL and Python
* Data validation and quality assessment
* Data cleaning and preprocessing
* Built reusable helper functions to standardize exploratory analysis, visualization generation, and machine learning evaluation across multiple models
* Feature engineering and target variable creation
* Statistical data analysis and pattern identification
* Supervised machine learning for binary classification
* Model training using Logistic Regression, Decision Tree, and Random Forest
* Model evaluation using Accuracy, Precision, Recall, F1 Score, and Confusion Matrices
* Feature importance analysis and model interpretability
* Data visualization using Matplotlib and Seaborn
* Business-focused data storytelling and recommendation development
* Reproducible project organization and documentation

---

## SQL Exploratory Data Analysis

The SQL portion of the project investigates relationships between student performance and key educational factors through a series of exploratory queries.

Topics explored include:

* Population academic performance
* Study habits
* Attendance patterns
* Tutoring participation
* Parental involvement
* Extracurricular participation
* At-risk student profile analysis

These analyses establish the business context before predictive modeling begins.

---

## Machine Learning Workflow

The predictive modeling notebook follows a complete supervised machine learning workflow:

1. Import cleaned dataset
2. Validate data quality
3. Create the binary target variable
4. Select predictive features
5. Split data into training and testing sets
6. Train multiple classification models
7. Evaluate model performance
8. Compare model results
9. Interpret feature importance
10. Develop business recommendations

---

## Models Evaluated

* Logistic Regression
* Decision Tree Classifier
* Random Forest Classifier

Each model was evaluated using:

* Accuracy
* Precision
* Recall
* F1 Score
* False Negatives

---

## Results

![Model Performance Summary](images/model_performance_summary.png)

All three models demonstrated strong predictive performance, with accuracy exceeding 91%. While Logistic Regression achieved the highest overall accuracy (93.53%), the Random Forest model delivered the highest recall (96.15%), making it the most effective at identifying at-risk students while minimizing missed intervention opportunities. Because early identification was the primary objective of this project, Random Forest was selected as the recommended model.

---

## Key Findings

* Attendance emerged as the strongest predictor of student risk, highlighting the importance of consistent class participation in academic success.
* Study time, parental support, tutoring participation, and extracurricular involvement were all associated with improved academic performance, demonstrating that student success is influenced by both academic habits and support systems.
* The Random Forest model achieved the highest recall (96.15%), making it the strongest performer for identifying at-risk students and supporting early intervention efforts.

---

## Business Recommendations

Based on the findings of this analysis, educational institutions could take the following actions to support early academic intervention:

* Deploy the Random Forest model as an early warning tool to identify students who may be at risk of falling below a 2.5 GPA, allowing educators to prioritize outreach before academic performance declines further.
* Monitor student attendance proactively, as attendance emerged as the strongest predictor of academic risk. Sudden increases in absences should trigger early check-ins with students and, when appropriate, referrals to academic support services.
* Prioritize tutoring and academic support for high-risk students identified by the model, enabling schools to allocate limited intervention resources where they are likely to have the greatest impact.
* Use the identified risk factors to inform educator decision-making, encouraging teachers and advisors to consider patterns in study habits, parental support, and extracurricular involvement alongside attendance when identifying students who may benefit from additional support.
* Regularly evaluate intervention outcomes by monitoring changes in student performance over time, allowing schools to refine intervention strategies and improve future student success.

These predictions should supplement, not replace, professional judgment by educators.

---

## Future Improvements

Potential future enhancements include:

* Validate the model using data from multiple schools or academic years to evaluate how well it generalizes across different student populations and educational environments.
* Incorporate additional academic and behavioral indicators, such as assignment completion rates, attendance trends over time, course difficulty, or standardized test scores, to improve predictive performance and provide a more comprehensive view of student risk.
* Evaluate model performance using k-fold cross-validation to obtain a more robust estimate of predictive performance across multiple train/test splits.
* Explore additional classification algorithms, specifically a gradient boosting algorithm, to determine whether predictive performance can be further improved.
* Deploy the model as an interactive dashboard or web application to provide educators with real-time risk predictions, feature importance insights, and decision-support tools for early intervention.

---

## How to Reproduce This Project

1. Clone this repository
2. Run `01_create_database.sql`
3. Run `02_create_table.sql`
4. Import `student_performance.csv` into MySQL
5. Execute `03_cleaning.sql`
6. Execute `04_analysis_queries.sql`
7. Open `student_risk_model.ipynb`
8. Run the notebook from top to bottom

---

## Data Quality

The dataset was evaluated prior to analysis for:

* Missing values
* Duplicate records
* Invalid numeric values
* Invalid categorical values

No significant data quality issues were identified.

---

## Author

**Lauren Lassila**

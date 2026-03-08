🍽️ Canteen Demand Predictor

DSAPP Flutter Project
Food Demand & Wastage Prediction System for Canteens

🎯 Project Objective

The objective of this project is to reduce food wastage in canteens by tracking daily food preparation and consumption data and using historical patterns to predict future food demand.

This system helps canteen staff prepare the right quantity of food, avoiding both shortages and excess waste.

🏗 System Architecture

The system consists of three main components:

1️⃣ Flutter Mobile Application (Frontend)

Built using Flutter and Dart, the mobile application allows users to:

Add daily food preparation and consumption data

View historical records

Analyze food wastage

Get predictions for future food demand

Screens Implemented

🏠 Home Screen

➕ Add Entry Screen

📜 History Screen

📈 Prediction Screen

📊 Summary Screen

2️⃣ Backend API

The backend is deployed on Render Cloud and provides REST APIs.

Backend URL

https://dsappbackend.onrender.com
API Endpoints
API	Purpose
/add-entry	Add daily food data
/history	Retrieve past records
/predict	Predict future food demand
/wastage-summary	Calculate wastage statistics
3️⃣ Database

The backend stores food data with fields such as:

Field	Description
date	Date of entry
item_name	Name of the food item
prepared_qty	Quantity prepared
consumed_qty	Quantity consumed
Wastage Calculation
wastage = prepared_qty - consumed_qty

This data helps the system understand food demand trends.

⚙️ Application Features
1️⃣ Add Food Entry

Users can input:

Date

Food Item

Prepared Quantity

Consumed Quantity

The data is stored in the backend database.

2️⃣ History Tracking

Users can view previous records including:

Food item

Prepared quantity

Consumed quantity

Date

This helps in analyzing consumption patterns.

3️⃣ Wastage Summary

The system calculates:

Total food wastage

Average wastage

Most wasted food item

Least wasted food item

This helps identify inefficient food preparation.

4️⃣ Demand Prediction

Using historical data, the system predicts:

Which food items should be prepared more

Which items should be prepared less

This enables data-driven food planning.

📊 Example Workflow

The canteen prepares 100 idlies

Only 80 idlies are consumed

Wastage = 100 - 80 = 20

After collecting data for multiple days, the system learns consumption patterns and may recommend:

👉 Prepare 85 idlies instead of 100

This helps reduce wastage while meeting demand.

🛠 Technologies Used
Frontend

Flutter

Dart

Material UI

Backend

Python

FastAPI

Database

PostgreSQL

Hosting

Render Cloud

🌍 Benefits of the System

✔ Reduces food wastage
✔ Saves operational costs for canteens
✔ Helps in demand planning
✔ Enables data-driven decision making
✔ Simple mobile interface for easy use

🚀 Future Improvements

Possible enhancements for this project include:

Integration of advanced AI/ML demand prediction models

Data visualization graphs for food trends

Admin dashboard

Authentication and login system

Notification alerts for shortages

Weekly and monthly wastage reports

📌 One-Line Summary

Canteen Demand Predictor is a mobile application that tracks food preparation and consumption data, analyzes wastage patterns, and predicts future demand to minimize food waste in canteens.

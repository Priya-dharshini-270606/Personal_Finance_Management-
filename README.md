# 💰 Personal Finance Management System

A web-based **Personal Finance Management System** designed to help users manage and track their income, expenses, and financial activities in one place.

## 📌 Project Overview

Managing personal finances manually can make it difficult to understand spending habits and maintain accurate financial records. This project provides a simple web application for recording and managing personal financial transactions.

Users can add income and expenses, view transaction details, and manage their financial records through a user-friendly interface.

## 🎯 Objectives

- Track income and expenses.
- Manage financial transactions.
- Organize personal financial records.
- Provide a simple and user-friendly interface.
- Store financial data in a MySQL database.

## ✨ Features

- User-friendly interface.
- Add income and expenses.
- View transaction history.
- Edit and delete transactions.
- Categorize expenses.
- Track financial activities.
- Store and retrieve financial records using MySQL.

## 🛠️ Technologies Used

- **HTML** – Structures the web pages.
- **CSS** – Styles the interface and manages the page layout.
- **JavaScript** – Handles client-side interactions and dynamic functionality.
- **Python Flask** – Handles backend routes, application logic, and HTTP requests.
- **MySQL** – Stores and manages financial transaction records.

## 🔄 Project Workflow

```text
User
  ↓
Frontend Interface (HTML, CSS, JavaScript)
  ↓
Flask Backend
  ↓
Request Handling and Data Processing
  ↓
MySQL Database
  ↓
Flask Response
  ↓
Frontend Interface
```

## 📂 Project Structure

Update this structure to match the actual files and folders in your repository.

```text
Personal_Finance_Management/
│
├── app.py
├── index.html
├── dashboard.html
├── style.css
├── script.js
├── database.sql
├── requirements.txt
└── README.md
```

## 🚀 How to Run

### 1. Clone the Repository

```bash
git clone https://github.com/Priya-dharshini-270606/Personal_Finance_Management-.git
```

### 2. Navigate to the Project Directory

```bash
cd Personal_Finance_Management-
```

### 3. Install Backend Dependencies

```bash
pip install -r requirements.txt
```

If a `requirements.txt` file is not available, install the dependencies listed in your project configuration.

### 4. Configure MySQL

- Start your MySQL server.
- Create the required database.
- Execute the provided SQL script, if applicable.
- Configure the database connection in the Flask application.

**Security:** Store database credentials and the Flask secret key in environment variables instead of hardcoding them in the source code.

### 5. Start the Flask Application

```bash
python app.py
```

Use the host and port configured in your Flask application. If the application uses Flask's development server, open the corresponding local address in your browser.

## 🔮 Future Improvements

- Add financial analytics and data visualizations.
- Generate monthly and yearly spending reports.
- Implement budget tracking.
- Introduce user authentication and authorization.
- Add financial goal tracking.
- Improve input validation and error handling.
- Deploy the application online.

## 👩‍💻 Author

**Priyadharshini Venkatesan**

B.Tech – Artificial Intelligence & Data Science  
Shiv Nadar University, Chennai

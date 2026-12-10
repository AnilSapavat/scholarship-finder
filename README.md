> **“Education is the passport to the future, for tomorrow belongs to those who prepare for it today.”**

# 🎓✨ SCHOLARSHIP FINDER

> _Discover. Filter. Apply. Empower your academic journey._

**Scholarship Finder** is a full-stack MERN platform designed to help students effortlessly discover and manage scholarships tailored to their personal profile. With intelligent filters, stealth-based scraping, and a responsive UI — this app makes the scholarship hunt simple and accessible.

---

## 📌 Tech Stack

![React](https://img.shields.io/badge/-React-61DAFB?logo=react&logoColor=black)
![Node.js](https://img.shields.io/badge/-Node.js-339933?logo=node.js&logoColor=white)
![Express](https://img.shields.io/badge/-Express-black?logo=express&logoColor=white)
![MongoDB](https://img.shields.io/badge/-MongoDB-4EA94B?logo=mongodb&logoColor=white)
![Mongoose](https://img.shields.io/badge/-Mongoose-AA2929?logo=mongoose&logoColor=white)
![Puppeteer](https://img.shields.io/badge/-Puppeteer-40b5a4?logo=puppeteer&logoColor=black)
![JWT](https://img.shields.io/badge/-JWT-000000?logo=jsonwebtokens&logoColor=white)
![Axios](https://img.shields.io/badge/-Axios-5A29E4?logo=axios&logoColor=white)
![Framer Motion](https://img.shields.io/badge/-Framer%20Motion-black?logo=framer&logoColor=white)
![Nodemon](https://img.shields.io/badge/-Nodemon-76D04B?logo=nodemon)


## ❓ Why Scholarship Finder?

> Each year, thousands of students miss out on scholarships due to limited visibility or overwhelming manual searches.

**Scholarship Finder** solves that by:
- Aggregating updated data from trusted sites in real-time
- Providing intelligent filters for precise searching
- Offering a clean, intuitive UI with secure login and save options

---

## 🌟 Key Features

### 🤖 Headless Scraping Engine
- Built using **Puppeteer** and **puppeteer-extra-plugin-stealth** to mimic human browsing
- Avoids bot detection while scraping top scholarship sources

### 🧠 Filterable Interface
- Browse scholarships based on:
  - Country
  - Age
  - Degree
  - Award Amount

### 💾 Save for Later
- Logged-in users can bookmark scholarships

### 🔐 Authentication
- **JWT-based login and registration**
- Secure session handling and protected routes

### 🧩 Modular Design
- Separate frontend and backend
- Easily scalable and maintainable

---

## 🚀 Getting Started

### ⚙️ Prerequisites

- Node.js (v14+)
- MongoDB (local or cloud like Atlas)

### 📦 Installation

```bash
# Clone the repo
git clone https://github.com/your-username/scholarship-finder.git
cd scholarship-finder

# Backend
cd backend
npm install
npm start

# Frontend
cd ../frontend
npm install
npm start
```

### ⚡ Quick Start (Windows)

Double-click **`start.bat`** in the project root, or run `npm start` from the root folder.
It checks MongoDB, installs dependencies on first run, starts the backend (port 5000) and
frontend (port 3000) in their own windows, and opens the app in the browser.

Load scholarship data once (takes a few minutes): open http://localhost:5000/scholarships/fetch
or run `npm run fetch`. To stop, close the Backend and Frontend windows.


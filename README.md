# 🧪 2110583 – Practical Software Testing and Quality Assurance  
## 📘 Section 119 – Midterm Examination  

### 🧑🏻‍💻 Submitted by: Worachart Poungtubtim (6733226921)

This repository contains the **midterm examination submission** for the course **2110583 – Practical Software Testing and Quality Assurance (Section 119)**.

The project implements automated test scripts using **Robot Framework** and **SeleniumLibrary** to test a web-based student registration form.

---

# 📋 Exam Description

The objective of this midterm exam is to design and implement automated UI tests for a **Student Registration Form** using Robot Framework.

The automation validates various form behaviors including:

- Successful form submission with valid inputs
- Validation of required fields
- Invalid input handling
- Dynamic dropdown behavior
- Multiple input selections
- File upload verification

**Source Website:**  
[Student Registration Form](https://demoqa.com/automation-practice-form)

---

# ✅ Test Scenarios Implemented

The automated test suite covers the following scenarios:

### Valid Scenarios
- Registration form submission with **all input fields**
- Registration form submission with **required fields only**
- **Multiple subjects** input
- **Subjects removable** functionality
- **City dropdown behavior** based on selected state
- Upload **PNG picture**
- Upload **JPG picture**

### Invalid Scenarios
- Missing **First Name**
- Missing **Last Name**
- Missing **Gender**
- Missing **Mobile Number**
- Mobile number **less than 10 digits**
- Mobile number containing **alphabetic characters**
- Email **missing @ symbol**
- Email with **invalid TLD (Top-Level Domain)**

---

# 🛠 Tech Stack

- [Robot Framework](https://robotframework.org/)
- [SeleniumLibrary](https://robotframework.org/SeleniumLibrary/)
- [Selenium WebDriver](https://www.selenium.dev/documentation/)  

---

# 📁 Project Structure

```
project-root
│
├─ tests
│   └─ registration.robot
│
├─ resources
│   ├─ registration_page.robot
│   └─ helpers.robot
│
├─ testdata
│   ├─ environment.robot
│   ├─ registration_variables.robot
│   ├─ sample_png.png
│   └─ sample_jpg.jpg
│
└─ README.md
```

---

# ⚙️ Environment Configuration

The environment configuration file is located at:

```
testdata/environment.robot
```

This file defines environment variables used by the test suite such as:

- target website URL
- browser type

Example:

```
${WEB_URL}        https://demoqa.com/automation-practice-form
${WEB_BROWSER}    chrome
```

---

# ▶️ How to Run the Tests

### 1️⃣ Install dependencies

```
pip install robotframework
pip install robotframework-seleniumlibrary
```

---

### 2️⃣ Run the full test suite

```
robot .\tests\registration.robot
```

---

### 3️⃣ Run a specific test case

```
robot -t "Verify Registration Form With All Input Fields" .\tests\registration.robot
```

---

# 📝 Notes

- The test automation follows the **Page Object style using Robot Framework resources**.
- Common reusable keywords are placed inside **helper and resource files**.
- Locators and test data are separated into **resource and testdata layers** for maintainability.
- Scroll helper keywords are used to improve element interaction reliability.

---

Course: **2110583 – Practical Software Testing and Quality Assurance**  
Section: **119**
cat > README.md <<EOF
# Student Management System (JSP + MySQL)

A simple **Student Management System** built using **JSP, Servlet, JDBC, and MySQL**.  
This project allows performing CRUD operations (Create, Read, Update, Delete) on student records.

---

## 🚀 Features
- Add a new student
- View all students
- Update student details
- Delete student records
- Styled using basic HTML & CSS (can be enhanced with Bootstrap)

---

## 🛠️ Technologies Used
- **Frontend:** JSP, HTML, CSS
- **Backend:** Servlet, JDBC
- **Database:** MySQL
- **Server:** Apache Tomcat
- **IDE:** Eclipse

---

## ⚙️ Setup Instructions

1. Clone the repository:
   \`\`\`bash
   git clone https://github.com/logeshwari-codes/StudentManagement-in-JSP.git
   \`\`\`

2. Import project into **Eclipse** as a Dynamic Web Project.

3. Configure **Tomcat Server** in Eclipse.

4. Create database in MySQL:
   \`\`\`sql
   CREATE DATABASE studentdb;
   USE studentdb;

   CREATE TABLE student (
       id INT PRIMARY KEY AUTO_INCREMENT,
       firstname VARCHAR(50),
       lastname VARCHAR(50),
       email VARCHAR(100),
       address VARCHAR(100),
       phone VARCHAR(15)
   );
   \`\`\`

5. Update **DB connection settings** in your JSP/Servlet file:
   ```java
   Connection con = DriverManager.getConnection(
       "jdbc:mysql://localhost:3306/studentdb","root","your_password");

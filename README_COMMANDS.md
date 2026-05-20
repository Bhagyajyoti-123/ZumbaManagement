# Zumba Management System — All Commands

---

## STEP 1 — Open CMD and navigate to your folder

```cmd
cd "C:\Users\b7019\OneDrive\Documents\full stack(tech training)"
```

---

## STEP 2 — Copy project from this zip into the folder

After downloading and extracting the project zip here, your structure should be:

```
full stack(tech training)/
└── ZumbaManagement/
    ├── pom.xml
    ├── database_setup.sql
    └── src/
        └── main/
            ├── java/com/zumba/...
            └── webapp/...
```

---

## STEP 3 — Set up MySQL Database

Open **MySQL Workbench** or run in CMD (replace `root` with your MySQL username):

```cmd
mysql -u root -p < "C:\Users\b7019\OneDrive\Documents\full stack(tech training)\ZumbaManagement\database_setup.sql"
```

Or paste the contents of `database_setup.sql` manually into MySQL Workbench and execute.

> **Important:** Open `src/main/java/com/zumba/dao/DBConnection.java` and set your MySQL password on line:
> `private static final String PASSWORD = "root";`

---

## STEP 4 — Navigate into the project

```cmd
cd "C:\Users\b7019\OneDrive\Documents\full stack(tech training)\ZumbaManagement"
```

---

## STEP 5 — Build the project with Maven

```cmd
mvn clean package
```

This compiles and creates `target/ZumbaManagement.war`

---

## STEP 6 — Deploy to Apache Tomcat

Copy the WAR file to Tomcat's webapps folder:

```cmd
copy "target\ZumbaManagement.war" "C:\apache-tomcat-10.x.x\webapps\"
```

*(Replace `apache-tomcat-10.x.x` with your actual Tomcat folder name)*

Then start Tomcat:

```cmd
"C:\apache-tomcat-10.x.x\bin\startup.bat"
```

---

## STEP 7 — Open in Browser

```
http://localhost:8080/ZumbaManagement/
```

---

## STEP 8 — Package as JAR (Maven Package Goal)

```cmd
mvn package
```

The WAR/JAR will be in: `target/ZumbaManagement.war`

---

## GIT COMMANDS (to push to GitHub)

### First time setup (run once):

```cmd
cd "C:\Users\b7019\OneDrive\Documents\full stack(tech training)\ZumbaManagement"

git init

git config user.name "Your Name"
git config user.email "your@email.com"
```

### Create a .gitignore first:

```cmd
echo target/ > .gitignore
echo *.class >> .gitignore
echo *.war >> .gitignore
```

### Add all files and commit:

```cmd
git add .

git commit -m "Initial commit: Zumba Management System with Servlets, JDBC, JSP, Maven"
```

### Push to GitHub (create a repo on github.com first, then):

```cmd
git remote add origin https://github.com/YOUR_USERNAME/ZumbaManagement.git

git branch -M main

git push -u origin main
```

---

## STOP Tomcat

```cmd
"C:\apache-tomcat-10.x.x\bin\shutdown.bat"
```

---

## Quick Maven Reference

| Goal | Command |
|------|---------|
| Compile only | `mvn compile` |
| Run tests | `mvn test` |
| Build WAR | `mvn package` |
| Clean build folder | `mvn clean` |
| Clean + Build | `mvn clean package` |


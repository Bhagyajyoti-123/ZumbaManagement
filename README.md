# Zumba Management System
### A-Z of Backend and Database Development — Phase-End Project

---

## Tech Stack
| Layer      | Technology                              |
|------------|-----------------------------------------|
| Language   | Java 11                                 |
| Web Layer  | Servlets 4.0 + JSP 2.3 + JSTL 1.2     |
| Database   | MySQL 8.x + JDBC                        |
| Build Tool | Maven 3.x (WAR packaging)               |
| Server     | Apache Tomcat 10.x                      |
| IDE        | Eclipse (Dynamic Web Project)           |

---

## Project Structure

```
ZumbaManagement/
├── pom.xml
├── db_setup.sql
└── src/
    └── main/
        ├── java/com/zumba/
        │   ├── model/
        │   │   ├── Batch.java
        │   │   └── Participant.java
        │   ├── dao/
        │   │   ├── DBConnection.java
        │   │   ├── BatchDAO.java
        │   │   └── ParticipantDAO.java
        │   └── servlet/
        │       ├── BatchServlet.java
        │       └── ParticipantServlet.java
        └── webapp/
            ├── index.html
            ├── add-batch.html
            ├── add-participant.html
            ├── WEB-INF/
            │   └── web.xml
            └── jsp/
                ├── batch-list.jsp
                ├── batch-edit.jsp
                ├── participant-list.jsp
                └── participant-edit.jsp
```

---

## Setup Instructions

### Step 1 — Install Prerequisites
- Java JDK 11+
- Apache Maven 3.6+
- MySQL 8.x
- Apache Tomcat 10.x
- Eclipse IDE for Enterprise Java Developers

---

### Step 2 — Set Up the Database

Open MySQL Workbench (or any MySQL client) and run:

```sql
source /path/to/ZumbaManagement/db_setup.sql
```

Or use the MySQL CLI:

```bash
mysql -u root -p < db_setup.sql
```

This creates the `zumba_db` database with `batches` and `participants` tables
and inserts 4 sample batches + 5 participants.

---

### Step 3 — Configure the Database Connection

Open `src/main/java/com/zumba/dao/DBConnection.java` and update:

```java
private static final String DB_URL  = "jdbc:mysql://localhost:3306/zumba_db?useSSL=false&serverTimezone=UTC";
private static final String DB_USER = "root";          // ← your MySQL username
private static final String DB_PASS = "root";          // ← your MySQL password
```

---

### Step 4 — Import Project into Eclipse

1. Open Eclipse → **File → Import → Maven → Existing Maven Projects**
2. Browse to the `ZumbaManagement/` folder → click **Finish**
3. Eclipse will download all dependencies via Maven automatically
4. Wait for the build to complete (watch the Progress view)

---

### Step 5 — Add Tomcat Server in Eclipse

1. Go to **Window → Preferences → Server → Runtime Environments**
2. Click **Add** → select **Apache Tomcat v10.0** → browse to your Tomcat installation
3. Click **Finish**

---

### Step 6 — Run the Application

1. Right-click the project → **Run As → Run on Server**
2. Select your Tomcat server → **Finish**
3. Eclipse will open a browser at: `http://localhost:8080/ZumbaManagement/`

---

### Step 7 — Build a WAR file (Maven Package)

From the project root in terminal:

```bash
mvn clean package
```

The WAR file is generated at:  
`target/ZumbaManagement.war`

Deploy it by copying to Tomcat's `webapps/` folder.

---

## Application URLs

| URL                                             | Description                  |
|-------------------------------------------------|------------------------------|
| `/ZumbaManagement/`                              | Home page                    |
| `/ZumbaManagement/add-batch.html`                | Add new batch form           |
| `/ZumbaManagement/add-participant.html`          | Add new participant form     |
| `/ZumbaManagement/BatchController?action=list`   | List all batches             |
| `/ZumbaManagement/ParticipantController?action=list` | List all participants    |

---

## CRUD Operations Summary

### Batches
| Operation | Method | URL Parameter        |
|-----------|--------|----------------------|
| List      | GET    | action=list          |
| Add       | POST   | action=add           |
| Edit form | GET    | action=edit&bid=X    |
| Update    | POST   | action=update        |
| Delete    | GET    | action=delete&bid=X  |

### Participants
| Operation    | Method | URL Parameter           |
|--------------|--------|-------------------------|
| List all     | GET    | action=list             |
| By batch     | GET    | action=byBatch&bid=X    |
| Add          | POST   | action=add              |
| Edit form    | GET    | action=edit&pid=X       |
| Update       | POST   | action=update           |
| Delete       | GET    | action=delete&pid=X     |

---

## Submission Checklist

- [ ] Source code zipped
- [ ] `db_setup.sql` included
- [ ] Screenshots of: Home, Batch List, Add Batch, Participant List, Add Participant, Edit pages
- [ ] WAR file packaged with `mvn clean package`

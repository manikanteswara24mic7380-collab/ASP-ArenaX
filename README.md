# ArenaX
Advanced Server Side Programming • VIT-AP

ArenaX is a proposed esports tournament platform. Players will find competitions, enter solo or as teams and follow match results. Organizers will manage registrations and fixtures.

## Week 1
The home page shows a featured competition, a server-rendered schedule and a notice. Choose a game to filter fixtures. Sample dates roll forward from the server's current date in India. Registration and database storage are planned for later labs.

## Run locally
1. Use Java 21 and Tomcat. Stop Tomcat before copying files.
2. For a first installation, copy the contents of src/main/webapp into a new C:\xampp\tomcat\webapps\ArenaX folder. WEB-INF and assets should sit directly inside ArenaX.
3. Start Tomcat and visit http://localhost:8080/ArenaX/ using your configured HTTP port.

Alternatively, run mvn clean package and place target/ArenaX.war in Tomcat's webapps directory. Choose one deployment method. Back up existing work before changing deployments.

## Planned lab sequence
1. Home and schedule
2. Tournament search with JDBC and Microsoft SQL Server
3. Tournament details
4. Account creation
5. Login and sessions
6. Team management
7. Tournament registration
8. Match scheduling and brackets
9. Standings
10. Role-based dashboard

Keep database credentials outside the repository.

# Lab 1 • Render a schedule using JSP

Aim — generate HTML on the server and filter events with a GET form.

Open src/main/webapp/WEB-INF/views/home/1-Home.jsp. The page directive imports date utilities. The declaration defines day(), a formatting helper. The scriptlet creates the fixture list and reads the game parameter. The loop prints one article per matching event using JSP expressions. Only game names from the list are displayed.

WEB-INF/web.xml maps /home to the protected JSP and sets home as the welcome route. Use the application URL to access it.

## Demonstration
1. Load the homepage and count four events.
2. Select BGMI. The URL includes game=BGMI and only Squad Series appears.
3. Click All games to restore the schedule.
4. Change a prize in the JSP, redeploy and reload.

## Viva
- Why use GET? Filtering reads data and gives a shareable URL.
- Where does Java execute? Tomcat compiles the JSP into a servlet and executes it on the server.
- What persists after a restart? Fixtures come from source code. Week 2 will introduce SQL Server.

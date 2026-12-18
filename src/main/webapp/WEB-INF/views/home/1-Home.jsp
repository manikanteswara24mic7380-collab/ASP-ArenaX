<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.time.*,java.time.format.DateTimeFormatter,java.util.Locale" %>
<%!
    String day(LocalDate date) {
        return date.format(DateTimeFormatter.ofPattern("EEE, dd MMM", Locale.ENGLISH));
    }
%>
<%
    LocalDate today = LocalDate.now(ZoneId.of("Asia/Kolkata"));
    // Sample fixtures for Lab 1. Each row contains game, cup, format, time and prize.
    String[][] events = {
        {"Valorant","Campus Open","5v5","18:30","10,000"},
        {"BGMI","Squad Series","Squads","20:00","6,000"},
        {"CS2","Overtime Cup","5v5","17:00","5,000"},
        {"Free Fire","Last Circle","Solo","19:30","3,000"}
    };
    String filter = request.getParameter("game");
    int selected = -1;
    for (int i=0; i<events.length; i++) {
        if(events[i][0].equals(filter)) selected=i;
    }
%>
<!doctype html>
<html lang="en"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>ArenaX | Tournament schedule</title>
<link rel="stylesheet" href="assets/home.css">
</head><body>
<header><nav><strong>ARENA<i>X</i></strong><a href="#schedule">Schedule</a><a href="#notice">Notices</a><small>INDIA &nbsp; / &nbsp; IST</small></nav></header>
<main>
<section>
<span>FEATURED &nbsp; / &nbsp; VALORANT</span>
<h1>Campus Open</h1>
<p><%= day(today.plusDays(1)) %> · 18:30 IST &nbsp; / &nbsp; 5v5 &nbsp; / &nbsp; ₹10,000 prize pool</p>
<a class="action" href="home?game=Valorant#schedule">View fixture ↘</a>
</section>
<div id="schedule"><h2>Upcoming tournaments</h2><small>Sample schedule · <%= day(today) %></small></div>
<form method="get" action="home#schedule">
<button <%= selected==-1?"aria-pressed='true'":"" %>>All games</button>
<% for(int i=0;i<events.length;i++){ %>
<button name="game" value="<%= events[i][0] %>" <%= selected==i?"aria-pressed='true'":"" %>><%= events[i][0] %></button>
<% } %>
</form>
<% for(int i=0;i<events.length;i++){
    if(selected!=-1 && selected!=i) continue;
    String[] e=events[i];
%>
<article>
<b><%= e[0].substring(0,2).toUpperCase(Locale.ROOT) %></b>
<div><strong><%= e[1] %></strong><small><%= e[0] %> · <%= e[2] %></small></div>
<div><%= day(today.plusDays(i+1)) %><small><%= e[3] %> IST</small></div>
<div>₹<%= e[4] %><small>Prize pool</small></div>
</article>
<% } %>
<aside id="notice"><span>NOTICE</span> Team captains should check in 15 minutes before the scheduled start. These practice fixtures are for the lab demo.</aside>
</main></body></html>

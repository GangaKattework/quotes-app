<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String id = request.getParameter("id");
  java.util.List<String> quotes = new java.util.ArrayList<>();
  String name = "Unknown";
  if("gandhi".equals(id)) {
    name = "Mahatma Gandhi";
    quotes.add("Be the change that you wish to see in the world.");
    quotes.add("The best way to find yourself is to lose yourself in the service of others.");
    quotes.add("An eye for an eye only ends up making the whole world blind.");
  } else if("apj".equals(id)) {
    name = "Dr. A.P.J. Abdul Kalam";
    quotes.add("Dream, dream, dream. Dreams transform into thoughts and thoughts result in action.");
    quotes.add("If you want to shine like a sun, first burn like a sun.");
    quotes.add("You have to dream before your dreams can come true.");
  } else {
    quotes.add("No quotes found.");
  }
%>
<html>
<head><title>Quotes - <%= name %></title></head>
<body>
  <h2>Quotes by <%= name %></h2>
  <ul>
  <% for(String q: quotes) { %>
    <li><%= q %></li>
  <% } %>
  </ul>
  <a href="index.jsp">← Back</a>
</body>
</html>

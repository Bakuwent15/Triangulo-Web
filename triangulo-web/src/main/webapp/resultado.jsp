<%@ page import="com.example.model.Triangulo" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Resultado - Triángulo</title>
</head>
<body>
  <h1>Resultado</h1>

  <%
    String BaseStr = request.getParameter("Base");
    String AlturaStr = request.getParameter("Altura");

    String Error = null;
    double Base = 0;
    double Altura = 0;

    try {
      Base = Double.parseDouble(BaseStr);
      Altura = Double.parseDouble(AlturaStr);

      if (Base <= 0 || Altura <= 0) {
          Error = "La base y la altura deben ser números positivos.";
      }
    } catch (NumberFormatException e) {
      Error = "Por favor ingresa valores numéricos válidos para base y altura.";
    }

    if (Error != null) {
  %>
      <p style="color:red;"><%= Error %></p>
      <p><a href="index.jsp">Volver</a></p>
  <%
    } else {
      Triangulo T = new Triangulo(Base, Altura);
      double Area = T.CalcularArea();
      double Perimetro = T.CalcularPerimetro();
  %>
      <p>Base (b): <strong><%= Base %></strong></p>
      <p>Altura (h): <strong><%= Altura %></strong></p>
      <p>Área (A = (b*h)/2): <strong><%= Area %></strong></p>
      <p>Perímetro (P = 3*b): <strong><%= Perimetro %></strong></p>
      <p><a href="index.jsp">Calcular de nuevo</a></p>
  <%
    }
  %>
</body>
</html>

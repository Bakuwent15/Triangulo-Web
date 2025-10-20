<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Triángulo Equilátero - Calcular</title>
</head>
<body>
  <h1>Calcular Área y Perímetro de un Triángulo Equilátero</h1>
  <form action="resultado.jsp" method="post">
    <label for="Base">Base (b):</label><br>
    <input type="text" id="Base" name="Base" required><br><br>

    <label for="Altura">Altura (h):</label><br>
    <input type="text" id="Altura" name="Altura" required><br><br>

    <button type="submit">Calcular</button>
  </form>
</body>
</html>


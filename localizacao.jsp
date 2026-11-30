<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Localização - Igreja Subimos com Jesus</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<header>
    <h1>Igreja Subimos com Jesus</h1>
    <nav>
        <a href="index.jsp">Início</a>
        <a href="cultos.jsp">Cultos</a>
        <a href="localizacao.jsp">Localização</a>
        <a href="contato.jsp">Contato</a>
    </nav>
</header>

<main style="padding: 40px; text-align: center;">

    <h1>Nossas Unidades</h1>
    <p>Encontre a igreja mais próxima de você!</p>

    <div style="display: flex; justify-content: center; gap: 25px; flex-wrap: wrap; margin-top: 35px;">

    <%
    try {
        Class.forName("org.mariadb.jdbc.Driver");

        String sql = "SELECT * FROM unidade ORDER BY id_unidade";

        try (
            Connection conexao = DriverManager.getConnection(
                "jdbc:mariadb://localhost:3306/subimos_com_jesus",
                "root",
                ""
            );
            PreparedStatement stmt = conexao.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery()
        ) {

            while (rs.next()) {
    %>

    <div style="background: white; color: #222; padding: 30px; width: 300px; border-radius: 12px; border-top: 5px solid #b69b65; box-shadow: 0 4px 12px #0002;">

        <h2><%= rs.getString("nome") %></h2>

        <p style="margin-top: 15px;">
            <%= rs.getString("endereco") %>
        </p>

        <p><%= rs.getString("bairro") %></p>

        <p>
            <%= rs.getString("cidade") %> -
            <%= rs.getString("estado") %>
        </p>

        <a href="<%= rs.getString("link_mapa") %>"
           target="_blank"
           rel="noopener noreferrer"
           style="display: inline-block; margin-top: 20px; background: #b69b65; color: #222; padding: 12px 20px; border-radius: 8px; text-decoration: none; font-weight: bold;">

            Ver no Google Maps

        </a>

    </div>

    <%
            }
        }
    } catch (Exception e) {
        application.log("Erro ao consultar unidades", e);
        out.println("<p>Erro ao carregar as unidades.</p>");
    }
    %>

    </div>

    <p style="margin-top: 40px;">
        Estamos esperando por você e sua família!
    </p>

</main>

<footer>
    <p>Igreja Subimos com Jesus</p>
</footer>

</body>
</html>
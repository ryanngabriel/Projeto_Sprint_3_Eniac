<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Cultos - Igreja Subimos com Jesus</title>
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

    <h1>Horários dos Cultos</h1>
    <p>Venha celebrar e fortalecer sua fé conosco!</p>

    <div style="display: flex; justify-content: center; gap: 25px; flex-wrap: wrap; margin-top: 35px;">

    <%
    try {
        Class.forName("org.mariadb.jdbc.Driver");

        String sql = "SELECT unidade.nome, unidade.endereco, unidade.bairro, culto.dia_semana, culto.horario FROM culto INNER JOIN unidade ON culto.id_unidade = unidade.id_unidade";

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

        <h3><%= rs.getString("dia_semana") %></h3>

        <h2 style="color: #9c804b;">
            <%= rs.getString("horario").substring(0,5) %>
        </h2>

        <p><%= rs.getString("endereco") %></p>

        <p><%= rs.getString("bairro") %></p>

    </div>

    <%
            }
        }
    } catch (Exception e) {
        application.log("Erro ao consultar cultos", e);
        out.println("<p>Erro ao carregar os horários dos cultos.</p>");
    }
    %>

    </div>

    <p style="margin-top: 40px;">
        Será uma alegria receber você e sua família!
    </p>

</main>

<footer>
    <p>Igreja Subimos com Jesus</p>
</footer>

</body>
</html>
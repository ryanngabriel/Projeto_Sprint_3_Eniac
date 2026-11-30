<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Contato - Igreja Subimos com Jesus</title>
    <link rel="stylesheet" href="style.css">

    <style>
        .contatos {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-top: 35px;
        }

        .cartao-contato {
            background: white;
            color: #222;
            padding: 30px;
            width: 240px;
            border-radius: 12px;
            border-top: 5px solid #b69b65;
            box-shadow: 0 4px 12px #0002;
            text-decoration: none;
            transition: 0.3s;
            overflow-wrap: anywhere;
        }

        .cartao-contato:hover {
            transform: translateY(-5px);
            background: #f5efe4;
        }
    </style>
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

    <h1>Fale Conosco</h1>
    <p>Estamos felizes em receber sua mensagem!</p>

    <div class="contatos">

    <%
    try {
        Class.forName("org.mariadb.jdbc.Driver");

        String sql = "SELECT DISTINCT telefone, email FROM unidade";

        try (
            Connection conexao = DriverManager.getConnection(
                "jdbc:mariadb://localhost:3306/subimos_com_jesus",
                "root",
                ""
            );
            PreparedStatement stmt = conexao.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery()
        ) {

            java.util.Set<String> telefones = new java.util.HashSet<>();
            java.util.Set<String> emails = new java.util.HashSet<>();

            while (rs.next()) {

                String telefone = rs.getString("telefone");
                String email = rs.getString("email");

                if (telefone != null) {
                    telefone = telefone.replaceAll("[^0-9]", "");

                    if (telefone.length() == 11 || telefone.length() == 10) {
                        telefone = "55" + telefone;
                    }

                    if (telefone.matches("55[0-9]{10,11}") && telefones.add(telefone)) {
    %>

    <a class="cartao-contato"
       href="https://wa.me/<%= telefone %>"
       target="_blank"
       rel="noopener noreferrer">

        <h2>WhatsApp</h2>
        <p>Entre em contato conosco</p>

    </a>

    <%
                    }
                }

                if (email != null &&
                    email.matches("[A-Za-z0-9._%+\\-]+@[A-Za-z0-9.\\-]+\\.[A-Za-z]{2,}") &&
                    emails.add(email)) {
    %>

    <a class="cartao-contato"
       href="mailto:<%= email %>">

        <h2>E-mail</h2>
        <p><%= email %></p>

    </a>

    <%
                }
            }
        }

    } catch (Exception e) {
        application.log("Erro ao consultar contatos", e);
        out.println("<p>Erro ao carregar os contatos.</p>");
    }
    %>

    <a class="cartao-contato"
       href="https://www.instagram.com/subimoscomjesus/"
       target="_blank"
       rel="noopener noreferrer">

        <h2>Instagram</h2>
        <p>@subimoscomjesus</p>

    </a>

    </div>

    <div style="background: #e9dfcc; padding: 25px; margin-top: 40px; border-radius: 10px;">

        <p>Será sempre uma alegria receber você em nossa igreja.</p>
        <strong>Que Deus esteja com vocês!</strong>

    </div>

</main>

<footer>
    <p>Igreja Subimos com Jesus</p>
</footer>

</body>
</html>
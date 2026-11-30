<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Igreja Subimos com Jesus</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f8f4eb;
            color: #40352b;
        }

        header {
            background: white;
            padding: 25px;
            text-align: center;
        }

        header h1 {
            color: #a47c38;
            margin-bottom: 20px;
        }

        nav a {
            color: #40352b;
            text-decoration: none;
            margin: 12px;
            font-weight: bold;
            display: inline-block;
        }

        nav a:hover {
            color: #b58b43;
        }

        .hero {
            min-height: 480px;
            background: linear-gradient(
                rgba(40,30,20,0.55),
                rgba(40,30,20,0.55)
            ), url('https://images.unsplash.com/photo-1438232992991-995b7058bbb3?auto=format&fit=crop&w=1920&q=85') center/cover;
            background-color: #8d7759;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            color: white;
            padding: 40px;
        }

        .hero h2 {
            font-size: 45px;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 21px;
            margin-bottom: 30px;
        }

        .botao {
            background: #b58b43;
            color: white;
            padding: 16px 30px;
            border-radius: 8px;
            text-decoration: none;
        }

        .sobre {
            text-align: center;
            padding: 60px 25px;
        }

        .sobre h2 {
            color: #a47c38;
            margin-bottom: 20px;
        }

        .sobre p {
            max-width: 700px;
            margin: auto;
            line-height: 1.8;
        }

        footer {
            background: #40352b;
            color: white;
            text-align: center;
            padding: 25px;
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

<section class="hero">
    <h2>Seja bem-vindo(a)!</h2>
    <p>Um lugar de fé, comunhão e crescimento com Deus.</p>
    <a class="botao" href="cultos.jsp">
        Conheça nossos cultos
    </a>
</section>

<section class="sobre">
    <h2>Uma igreja para toda a família</h2>
    <p>
        Nossa missão é compartilhar o amor de Deus,
        fortalecer a fé e acolher todas as pessoas.
        Venha fazer parte da nossa comunidade!
    </p>
</section>

<footer>
    Igreja Subimos com Jesus | 2026
</footer>

</body>
</html>
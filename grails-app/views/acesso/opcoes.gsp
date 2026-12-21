
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Acesso | Agenda Alunos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            margin: 0;
            background: #f3f7f3;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            font-family: Arial, sans-serif;
        }

        .acesso-container {
            width: 100%;
            max-width: 650px;
            background: white;
            padding: 45px 35px;
            border-radius: 20px;
            box-shadow: 0 10px 35px rgba(0,0,0,.08);
        }

        .icone {
            color: #16834a;
            font-size: 42px;
        }

        h1 {
            color: #263b2d;
            font-weight: bold;
        }

        .subtitulo {
            color: #77827a;
        }

        .opcao {
            border: 1px solid #e2e9e3;
            border-radius: 13px;
            padding: 25px;
            margin-top: 20px;
        }

        .opcao h4 {
            color: #263b2d;
            font-weight: bold;
        }

        .opcao p {
            color: #77827a;
        }

        .btn-acesso {
            display: block;
            width: 100%;
            padding: 11px;
            border-radius: 9px;
            background: #16834a;
            color: white;
            text-decoration: none;
            font-weight: bold;
            text-align: center;
        }

        .btn-acesso:hover {
            background: #116b3b;
            color: white;
        }

        .btn-cadastro {
            display: block;
            width: 100%;
            padding: 11px;
            border-radius: 9px;
            border: 1px solid #16834a;
            color: #16834a;
            text-decoration: none;
            font-weight: bold;
            text-align: center;
        }

        .btn-cadastro:hover {
            background: #f0f8f2;
            color: #116b3b;
        }

        .voltar {
            display: inline-block;
            margin-top: 25px;
            color: #16834a;
            text-decoration: none;
        }

        .voltar:hover {
            text-decoration: underline;
        }

        @media (max-width: 576px) {
            .acesso-container {
                padding: 30px 20px;
            }
        }
    </style>
</head>

<body>

<div class="acesso-container">

    <div class="text-center mb-4">

        <i class="bi bi-journal-check icone"></i>

        <h1 class="mt-3">Bem-vindo!</h1>

        <p class="subtitulo">
            Perfil selecionado:
            <strong>
                <g:if test="${tipo == 'ALUNO'}">Aluno</g:if>
                <g:else>Professor</g:else>
            </strong>
        </p>

    </div>

    <div class="opcao">

        <h4>Já possui uma conta?</h4>

        <p>Faça login para continuar.</p>

        <g:link controller="login"
                action="auth"
                params="[tipo: tipo]"
                class="btn-acesso">
            <i class="bi bi-box-arrow-in-right me-2"></i>
            Entrar na minha conta
        </g:link>

    </div>

    <div class="opcao">

        <h4>Ainda não possui uma conta?</h4>

        <p>Cadastre-se gratuitamente para começar.</p>

        <g:link controller="registro"
                action="create"
                params="[tipo: tipo]"
                class="btn-cadastro">
            <i class="bi bi-person-plus me-2"></i>
            Criar minha conta
        </g:link>

    </div>

    <div class="text-center">
        <g:link controller="acesso" action="index" class="voltar">
            <i class="bi bi-arrow-left me-1"></i>
            Voltar à seleção de perfil
        </g:link>
    </div>

</div>

</body>
</html>

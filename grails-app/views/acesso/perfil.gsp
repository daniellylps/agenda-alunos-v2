<!-- TESTE TELA DE ACESSO NOVA -->
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Bem-vindo | Agenda Alunos</title>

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

        .container-acesso {
            background: white;
            width: 100%;
            max-width: 750px;
            padding: 50px 35px;
            border-radius: 20px;
            box-shadow: 0 10px 35px rgba(0,0,0,.08);
            text-align: center;
        }

        .icone-principal {
            color: #16834a;
            font-size: 48px;
            margin-bottom: 15px;
        }

        h1 {
            color: #263b2d;
            font-weight: bold;
        }

        .subtitulo {
            color: #77827a;
            margin-bottom: 35px;
        }

        .perfil {
            display: block;
            padding: 30px 15px;
            border: 1px solid #e2e9e3;
            border-radius: 15px;
            color: #263b2d;
            text-decoration: none;
            transition: .2s;
        }

        .perfil:hover {
            border-color: #16834a;
            background: #f3f9f5;
            transform: translateY(-4px);
        }

        .perfil i {
            font-size: 42px;
            color: #16834a;
        }

        .perfil h4 {
            margin-top: 15px;
            font-weight: bold;
        }

        .perfil p {
            color: #77827a;
            margin-bottom: 0;
        }

        @media (max-width: 576px) {
            .container-acesso {
                padding: 35px 20px;
            }
        }
    </style>
</head>

<body>

<div class="container-acesso">

    <div class="icone-principal">
        <i class="bi bi-journal-check"></i>
    </div>

    <h1>Seja bem-vindo!</h1>

    <p class="subtitulo">
        Selecione seu perfil de acesso para continuar.
    </p>

    <g:if test="${flash.error}">
        <div class="alert alert-warning" role="alert">${flash.error}</div>
    </g:if>

    <div class="row g-3">

        <div class="col-12 col-md-6">
            <g:link controller="acesso"
                    action="opcoes"
                    params="[tipo: 'ALUNO']"
                    class="perfil">

                <i class="bi bi-mortarboard"></i>

                <h4>Aluno</h4>

                <p>Organize seus estudos e atividades.</p>

            </g:link>
        </div>

        <div class="col-12 col-md-6">
            <g:link controller="acesso"
                    action="opcoes"
                    params="[tipo: 'PROFESSOR']"
                    class="perfil">

                <i class="bi bi-person-workspace"></i>

                <h4>Professor</h4>

                <p>Organize suas disciplinas e atividades.</p>

            </g:link>
        </div>

    </div>

</div>

</body>
</html>

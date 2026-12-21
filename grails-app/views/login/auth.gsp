```gsp
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Entrar | Agenda Alunos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        * { box-sizing: border-box; }

        body {
            min-height: 100vh;
            margin: 0;
            background: #f3f7f3;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            font-family: Arial, sans-serif;
        }

        .login-container {
            width: 100%;
            max-width: 950px;
            min-height: 560px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 12px 40px rgba(25, 70, 40, .10);
        }

        .login-brand {
            background: #16834a;
            color: white;
            padding: 55px 45px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .brand-icon { font-size: 42px; margin-bottom: 25px; }

        .login-brand h1 {
            font-size: 34px;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .login-brand p {
            color: rgba(255,255,255,.85);
            line-height: 1.7;
        }

        .login-form-area {
            padding: 65px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-form-area h2 {
            color: #263b2d;
            font-size: 28px;
            font-weight: 700;
        }

        .login-subtitle {
            color: #77827a;
            margin-bottom: 25px;
        }

        .perfil-escolhido {
            background: #f0f8f2;
            border: 1px solid #cfe5d5;
            color: #16834a;
            padding: 11px;
            border-radius: 8px;
            margin-bottom: 22px;
            font-weight: 600;
        }

        .form-label {
            color: #35483a;
            font-weight: 600;
        }

        .form-control {
            padding: 12px;
            border-radius: 9px;
        }

        .form-control:focus {
            border-color: #16834a;
            box-shadow: 0 0 0 .2rem rgba(22,131,74,.12);
        }

        .btn-login {
            width: 100%;
            padding: 12px;
            background: #16834a;
            border: none;
            border-radius: 9px;
            color: white;
            font-weight: 600;
            margin-top: 12px;
        }

        .btn-login:hover { background: #116b3b; }

        .register-link {
            color: #16834a;
            font-weight: 600;
            text-decoration: none;
        }

        .register-link:hover { text-decoration: underline; }

        .register-area {
            text-align: center;
            margin-top: 25px;
            color: #77827a;
            font-size: 14px;
        }

        .back-area {
            text-align: center;
            margin-top: 22px;
        }

        @media (max-width: 700px) {
            body { padding: 15px; }
            .login-container { grid-template-columns: 1fr; }
            .login-brand {
                padding: 30px;
                text-align: center;
            }
            .login-brand h1 { font-size: 27px; }
            .brand-icon { margin-bottom: 10px; }
            .login-form-area { padding: 35px 25px; }
        }
    </style>
</head>

<body>

<div class="login-container">

    <section class="login-brand">
        <div class="brand-icon">
            <i class="bi bi-journal-check"></i>
        </div>

        <h1>Agenda Alunos</h1>

        <p>
            Organize sua rotina, planeje seus estudos
            e acompanhe suas atividades em um só lugar.
        </p>
    </section>

    <section class="login-form-area">

        <h2>Bem-vindo!</h2>

        <p class="login-subtitle">
            Entre na sua conta para continuar.
        </p>

        <g:if test="${params.tipo == 'ALUNO' || params.tipo == 'PROFESSOR'}">
            <div class="perfil-escolhido">
                <g:if test="${params.tipo == 'ALUNO'}">
                    <i class="bi bi-mortarboard"></i> Acesso selecionado: Aluno
                </g:if>
                <g:else>
                    <i class="bi bi-person-workspace"></i> Acesso selecionado: Professor
                </g:else>
            </div>
        </g:if>

        <g:if test="${flash.message}">
            <div class="alert alert-danger">
                ${flash.message}
            </div>
        </g:if>

        <form action="${postUrl ?: '/login/authenticate'}" method="POST">

            <div class="mb-3">
                <label for="username" class="form-label">Usuário</label>
                <input
                    type="text"
                    class="form-control"
                    id="username"
                    name="username"
                    placeholder="Digite seu login"
                    required
                    autofocus
                >
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Senha</label>
                <input
                    type="password"
                    class="form-control"
                    id="password"
                    name="password"
                    placeholder="Digite sua senha"
                    required
                >
            </div>

            <button type="submit" class="btn-login">
                Entrar
            </button>

        </form>

        <div class="register-area">
            Ainda não possui uma conta?

            <br>

            <g:if test="${params.tipo == 'ALUNO' || params.tipo == 'PROFESSOR'}">
                <g:link controller="registro" action="create"
                        params="[tipo: params.tipo]"
                        class="register-link">
                    Cadastre-se gratuitamente
                </g:link>
            </g:if>
            <g:else>
                <g:link controller="acesso" action="index"
                        class="register-link">
                    Escolha seu perfil para se cadastrar
                </g:link>
            </g:else>
        </div>

        <div class="back-area">
            <g:link controller="acesso" action="index" class="register-link">
                <i class="bi bi-arrow-left"></i>
                Voltar à seleção de perfil
            </g:link>
        </div>

    </section>

</div>

</body>
</html>
```
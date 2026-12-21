
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta charset="UTF-8">
    <title>Criar conta | Agenda-Alunos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f3f7f3;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px 12px;
            font-family: Arial, sans-serif;
        }

        .cadastro-container {
            background: white;
            width: 100%;
            max-width: 650px;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.08);
        }

        .titulo {
            color: #198754;
            font-weight: bold;
            text-align: center;
        }

        .subtitulo {
            color: #777;
            text-align: center;
            margin-bottom: 28px;
        }

        .form-label {
            font-weight: 600;
            color: #444;
        }

        .form-control {
            padding: 11px;
        }

        .perfil-escolhido {
            background: #f0f8f2;
            border: 1px solid #cfe5d5;
            color: #198754;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 22px;
            text-align: center;
            font-weight: bold;
        }

        .btn-cadastrar {
            background: #198754;
            color: white;
            width: 100%;
            padding: 12px;
            font-weight: bold;
        }

        .btn-cadastrar:hover {
            background: #146c43;
            color: white;
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="cadastro-container">

    <h2 class="titulo">Agenda-Alunos</h2>
    <p class="subtitulo">Crie sua conta para começar a organizar sua rotina.</p>

    <g:if test="${flash.error}">
        <div class="alert alert-danger">${flash.error}</div>
    </g:if>

    <g:if test="${flash.message}">
        <div class="alert alert-success">${flash.message}</div>
    </g:if>

    <g:if test="${tipo == 'ALUNO' || tipo == 'PROFESSOR'}">

        <div class="perfil-escolhido">
            <g:if test="${tipo == 'ALUNO'}">
                <i class="bi bi-mortarboard"></i> Perfil selecionado: Aluno
            </g:if>
            <g:else>
                <i class="bi bi-person-workspace"></i> Perfil selecionado: Professor
            </g:else>
        </div>

        <form action="${createLink(controller: 'registro', action: 'save')}" method="POST">

            <input type="hidden" name="tipo" value="${tipo}">

            <div class="mb-3">
                <label class="form-label">Nome completo</label>
                <input type="text" name="nome" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">E-mail</label>
                <input type="email" name="email" class="form-control" required>
            </div>

            <g:if test="${tipo == 'ALUNO'}">
                <div class="mb-3">
                    <label class="form-label">Matrícula</label>
                    <input type="text" name="matricula" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Curso</label>
                    <input type="text" name="curso" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Turma</label>
                    <input type="text" name="turma" class="form-control" required>
                </div>
            </g:if>

            <div class="mb-3">
                <label class="form-label">CPF</label>
                <input type="text" name="cpf" class="form-control" required>
            </div>

            <hr>

            <h5 class="mb-3">Dados de acesso</h5>

            <div class="mb-3">
                <label class="form-label">Login</label>
                <input type="text" name="login" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Senha</label>
                <input type="password" name="senha" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Confirmar senha</label>
                <input type="password" name="confirmarSenha" class="form-control" required>
            </div>

            <button type="submit" class="btn btn-cadastrar">
                Criar conta
            </button>

        </form>

    </g:if>

    <g:else>
        <div class="alert alert-warning">
            Nenhum perfil foi selecionado. Volte e escolha Aluno ou Professor.
        </div>

        <div class="text-center">
            <g:link controller="acesso" action="index" class="text-success">
                Voltar à seleção de perfil
            </g:link>
        </div>
    </g:else>

    <div class="login-link">
        Já possui uma conta?
        <a href="${createLink(controller: 'acesso', action: 'index')}" class="text-success">
            Voltar ao início
        </a>
    </div>

</div>

</body>
</html>

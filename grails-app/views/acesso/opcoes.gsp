<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Opções de acesso | Agenda Alunos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>
    <style>
        * { box-sizing: border-box; }
        body { min-height:100vh; margin:0; padding:24px; display:flex; align-items:center; justify-content:center; background:#f3f7f3; font-family:Arial,sans-serif; }
        .access-card { width:100%; max-width:760px; padding:48px 34px; background:#fff; border-radius:20px; box-shadow:0 12px 38px rgba(25,70,40,.09); text-align:center; }
        .brand-icon { color:#16834a; font-size:46px; }
        h1 { margin:12px 0 8px; color:#263b2d; font-weight:700; }
        .subtitle { color:#77827a; margin-bottom:30px; }
        .choice { display:block; height:100%; padding:26px 18px; border:1px solid #e0e9e2; border-radius:14px; color:#263b2d; text-decoration:none; transition:.2s; }
        .choice:hover { border-color:#16834a; background:#f4faf5; transform:translateY(-3px); }
        .choice i { display:block; margin-bottom:12px; color:#16834a; font-size:34px; }
        .choice strong { display:block; font-size:18px; }
        .choice span { display:block; margin-top:7px; color:#77827a; font-size:14px; }
        .back-link { display:inline-block; margin-top:26px; color:#16834a; text-decoration:none; font-weight:600; }
        @media(max-width:576px) { .access-card { padding:34px 20px; } }
    </style>
</head>
<body>
<div class="access-card">
    <div class="brand-icon"><i class="bi bi-journal-check"></i></div>
    <h1>Como deseja continuar?</h1>
    <p class="subtitle">
        Perfil selecionado: <strong><g:if test="${tipo == 'ALUNO'}">Aluno</g:if><g:else>Professor</g:else></strong>.
        Escolha uma opção abaixo.
    </p>

    <g:if test="${flash.error}">
        <div class="alert alert-warning" role="alert">${flash.error}</div>
    </g:if>

    <div class="row g-3">
        <div class="col-12 col-md-6">
            <g:link controller="login" action="auth" params="[tipo: tipo]" class="choice">
                <i class="bi bi-box-arrow-in-right"></i>
                <strong>Entrar</strong>
                <span>Já tenho uma conta e quero acessar.</span>
            </g:link>
        </div>
        <div class="col-12 col-md-6">
            <g:link controller="registro" action="create" params="[tipo: tipo]" class="choice">
                <i class="bi bi-person-plus"></i>
                <strong>Criar conta</strong>
                <span>Quero realizar meu cadastro.</span>
            </g:link>
        </div>
    </div>

    <g:link controller="acesso" action="index" class="back-link">
        <i class="bi bi-arrow-left"></i> Voltar à seleção de perfil
    </g:link>
</div>
</body>
</html>

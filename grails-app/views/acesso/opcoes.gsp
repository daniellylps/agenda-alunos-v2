<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>

    <title>Criar Conta | Agenda Alunos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        * {
            box-sizing: border-box;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        }

        body, html {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background-color: #ffffff;
        }

        .split-container {
            display: flex;
            min-height: 100vh;
            width: 100%;
        }

        /* LADO ESQUERDO: Painel Verde Minimalista */
        .left-panel {
            width: 48%;
            background: linear-gradient(180deg, #14532d 0%, #0f3f22 100%);
            color: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 60px;
            position: relative;
            overflow: hidden;
        }

        .left-panel::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 140px;
            background: radial-gradient(circle at 50% 120%, rgba(25, 100, 55, 0.4) 0%, transparent 70%);
            pointer-events: none;
        }

        .brand-section {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-logo-icon {
            font-size: 28px;
            color: #ffffff;
        }

        .brand-title h4 {
            margin: 0;
            font-weight: 700;
            font-size: 22px;
            letter-spacing: -0.5px;
        }

        .brand-title small {
            font-size: 12px;
            opacity: 0.8;
            display: block;
            margin-top: 1px;
        }

        .hero-section {
            max-width: 460px;
        }

        .hero-section h1 {
            font-size: 38px;
            font-weight: 800;
            line-height: 1.25;
            margin-bottom: 18px;
            letter-spacing: -0.8px;
        }

        .hero-section p {
            font-size: 16px;
            color: #d1fae5;
            line-height: 1.55;
            margin: 0;
            opacity: 0.9;
        }

        .footer-section {
            font-size: 12px;
            color: #6bb283;
            opacity: 0.85;
        }

        /* LADO DIREITO: Formulário de Cadastro */
        .right-panel {
            width: 52%;
            background-color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 28px;
        }

        .form-box {
            width: 100%;
            max-width: 460px;
        }

        .header-box {
            text-align: center;
            margin-bottom: 22px;
        }

        .header-box .badge-brand {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            color: #14532d;
            font-size: 14px;
            margin-bottom: 16px;
        }

        .auth-tabs {
            display: flex;
            background: #f3f4f6;
            padding: 4px;
            border-radius: 10px;
            margin-bottom: 24px;
        }

        .auth-tab {
            flex: 1;
            text-align: center;
            padding: 8px 12px;
            font-size: 14px;
            font-weight: 600;
            color: #6b7280;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.2s;
        }

        .auth-tab:hover {
            color: #14532d;
        }

        .auth-tab.active {
            background: #ffffff;
            color: #14532d;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
        }

        .form-title h2 {
            font-size: 24px;
            font-weight: 700;
            color: #14532d;
            margin: 0 0 6px 0;
        }

        .form-title p {
            font-size: 13px;
            color: #6b7280;
            margin-bottom: 20px;
        }

        .form-label {
            font-size: 13px;
            font-weight: 600;
            color: #1f2937;
            margin-bottom: 5px;
        }

        .form-control {
            border: 1px solid #d1d5db;
            border-radius: 8px;
            padding: 9px 13px;
            font-size: 14px;
            color: #1f2937;
            transition: border-color 0.15s ease-in-out, box-shadow 0.15s ease-in-out;
        }

        .form-control:focus {
            border-color: #15803d;
            box-shadow: 0 0 0 3px rgba(21, 128, 61, 0.12);
            outline: 0;
        }

        .form-check-input:checked {
            background-color: #15803d;
            border-color: #15803d;
        }

        .form-check-label {
            font-size: 12.5px;
            color: #4b5563;
        }

        .form-check-label a {
            color: #15803d;
            text-decoration: none;
            font-weight: 500;
        }

        .form-check-label a:hover {
            text-decoration: underline;
        }

        .btn-primary-action {
            background-color: #15803d;
            border: none;
            color: #ffffff;
            font-weight: 600;
            font-size: 15px;
            padding: 11px;
            border-radius: 8px;
            width: 100%;
            transition: background-color 0.15s;
        }

        .btn-primary-action:hover {
            background-color: #14532d;
        }

        .footer-link {
            text-align: center;
            margin-top: 16px;
            font-size: 13px;
            color: #4b5563;
        }

        .footer-link a {
            color: #15803d;
            text-decoration: none;
            font-weight: 600;
        }

        .footer-link a:hover {
            text-decoration: underline;
        }

        @media (max-width: 992px) {
            .left-panel {
                display: none;
            }
            .right-panel {
                width: 100%;
            }
        }
    </style>
</head>
<body>

<g:set var="tipoPerfil" value="${(params.tipo ?: tipo ?: 'ALUNO').toUpperCase()}"/>

<div class="split-container">

    <!-- PAINEL ESQUERDO -->
    <div class="left-panel">
        <div class="brand-section">
            <i class="bi bi-journal-check brand-logo-icon"></i>
            <div class="brand-title">
                <h4>Agenda Alunos</h4>
                <small>
                    <g:if test="${tipoPerfil == 'ALUNO'}">Área do Estudante</g:if>
                    <g:else>Área Docente</g:else>
                </small>
            </div>
        </div>

        <div class="hero-section">
            <g:if test="${tipoPerfil == 'ALUNO'}">
                <h1>Organize seu tempo.<br/>Valorize seu aprendizado.</h1>
                <p>Sua rotina acadêmica completa em um só lugar. Gerencie disciplinas, atividades e tarefas com facilidade.</p>
            </g:if>
            <g:else>
                <h1>Gerencie suas disciplinas.<br/>Acompanhe suas turmas.</h1>
                <p>Cadastre-se como professor para criar disciplinas, publicar atividades e organizar o andamento acadêmico.</p>
            </g:else>
        </div>

        <div class="footer-section">
            Agenda Alunos © 2026 • Organização e planejamento
        </div>
    </div>

    <!-- PAINEL DIREITO -->
    <div class="right-panel">
        <div class="form-box">

            <div class="header-box">
                <span class="badge-brand">
                    <i class="bi bi-journal-check text-success"></i> Agenda Alunos
                </span>

                <div class="auth-tabs">
                    <g:link controller="login" action="auth" params="[tipo: tipoPerfil]" class="auth-tab">Entrar</g:link>
                    <a href="#" class="auth-tab active">Cadastrar</a>
                </div>
            </div>

            <div class="form-title">
                <h2>
                    Criar conta de
                    <g:if test="${tipoPerfil == 'ALUNO'}">Aluno</g:if>
                    <g:else>Professor</g:else>
                </h2>
                <p>
                    <g:if test="${tipoPerfil == 'ALUNO'}">Preencha seus dados acadêmicos e de acesso.</g:if>
                    <g:else>Preencha seus dados pessoais e de acesso.</g:else>
                </p>
            </div>

            <g:if test="${flash.message}">
                <div class="alert alert-warning py-2 px-3 small" role="alert">
                    ${flash.message}
                </div>
            </g:if>

            <g:form controller="registro" action="save" method="POST">
                <input type="hidden" name="tipo" value="${tipoPerfil}"/>

                <!-- Dados comuns (Aluno e Professor) -->
                <div class="mb-3">
                    <label for="nome" class="form-label">Nome completo</label>
                    <input type="text" name="nome" id="nome" class="form-control" placeholder="Seu nome completo" required="required"/>
                </div>

                <div class="row g-3 mb-3">
                    <div class="col-12 col-sm-6">
                        <label for="email" class="form-label">E-mail</label>
                        <input type="email" name="email" id="email" class="form-control" placeholder="seu.email@exemplo.com" required="required"/>
                    </div>
                    <div class="col-12 col-sm-6">
                        <label for="cpf" class="form-label">CPF</label>
                        <input type="text" name="cpf" id="cpf" class="form-control" placeholder="000.000.000-00" required="required"/>
                    </div>
                </div>

                <!-- Campos exclusivos do Aluno (conforme diagrama) -->
                <g:if test="${tipoPerfil == 'ALUNO'}">
                    <div class="row g-3 mb-3">
                        <div class="col-12 col-sm-4">
                            <label for="matricula" class="form-label">Matrícula</label>
                            <input type="text" name="matricula" id="matricula" class="form-control" placeholder="Nº matrícula" required="required"/>
                        </div>
                        <div class="col-12 col-sm-4">
                            <label for="curso" class="form-label">Curso</label>
                            <input type="text" name="curso" id="curso" class="form-control" placeholder="Ex: Informática" required="required"/>
                        </div>
                        <div class="col-12 col-sm-4">
                            <label for="turma" class="form-label">Turma</label>
                            <input type="text" name="turma" id="turma" class="form-control" placeholder="Ex: 3º ano A" required="required"/>
                        </div>
                    </div>
                </g:if>

                <!-- Dados do Usuário (conforme diagrama) -->
                <div class="row g-3 mb-3">
                    <div class="col-12 col-sm-6">
                        <label for="login" class="form-label">Login</label>
                        <input type="text" name="login" id="login" class="form-control" placeholder="Seu usuário de acesso" required="required"/>
                    </div>
                    <div class="col-12 col-sm-6">
                        <label for="senha" class="form-label">Senha</label>
                        <input type="password" name="senha" id="senha" class="form-control" placeholder="Mín. 6 caracteres" required="required"/>
                    </div>
                </div>

                <div class="form-check mb-4 mt-2">
                    <input class="form-check-input" type="checkbox" id="termos" required="required"/>
                    <label class="form-check-label" for="termos">
                        Li e aceito os <a href="#">Termos de Uso</a> e <a href="#">Política de Privacidade</a>
                    </label>
                </div>

                <button type="submit" class="btn-primary-action">
                    <g:if test="${tipoPerfil == 'ALUNO'}">Finalizar cadastro de aluno</g:if>
                    <g:else>Finalizar cadastro de professor</g:else>
                </button>

                <div class="footer-link">
                    Já tenho conta?
                    <g:link controller="login" action="auth" params="[tipo: tipoPerfil]">Entrar</g:link>
                </div>
            </g:form>

        </div>
    </div>

</div>

</body>
</html>
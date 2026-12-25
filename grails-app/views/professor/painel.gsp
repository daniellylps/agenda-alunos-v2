<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Painel do Professor | Agenda Alunos</title>
</head>
<body>
<div class="dashboard-page">
    <section class="dashboard-welcome">
        <div>
            <span class="dashboard-eyebrow"><i class="bi bi-mortarboard"></i> PAINEL DO PROFESSOR</span>
            <h1>Olá, ${professor.nome}!</h1>
            <p>Gerencie suas disciplinas e acompanhe as atividades acadêmicas.</p>
        </div>
        <div class="welcome-decoration"><i class="bi bi-easel2"></i></div>
    </section>

    <section class="dashboard-section">
        <div class="dashboard-section-heading">
            <div>
                <span class="dashboard-eyebrow">ÁREA DE TRABALHO</span>
                <h2>O que deseja acessar?</h2>
                <p>Atalhos para as principais funcionalidades do sistema.</p>
            </div>
        </div>

        <div class="row g-3">
            <div class="col-12 col-md-6 col-xl-4">
                <g:link controller="disciplina" action="index" class="feature-card">
                    <div class="feature-icon icon-book"><i class="bi bi-journal-bookmark"></i></div>
                    <h3>Minhas disciplinas</h3>
                    <p>Consulte e organize as disciplinas cadastradas.</p>
                    <span class="feature-action">Acessar disciplinas <i class="bi bi-arrow-right"></i></span>
                </g:link>
            </div>
            <div class="col-12 col-md-6 col-xl-4">
                <g:link controller="atividade" action="index" class="feature-card">
                    <div class="feature-icon icon-calendar"><i class="bi bi-calendar-event"></i></div>
                    <h3>Atividades</h3>
                    <p>Cadastre e acompanhe as atividades acadêmicas.</p>
                    <span class="feature-action">Acessar atividades <i class="bi bi-arrow-right"></i></span>
                </g:link>
            </div>
            <div class="col-12 col-md-6 col-xl-4">
                <g:link controller="aluno" action="index" class="feature-card">
                    <div class="feature-icon icon-people"><i class="bi bi-people"></i></div>
                    <h3>Alunos</h3>
                    <p>Consulte os cadastros de alunos disponíveis.</p>
                    <span class="feature-action">Consultar alunos <i class="bi bi-arrow-right"></i></span>
                </g:link>
            </div>
        </div>
    </section>

    <section class="profile-panel">
        <div class="profile-panel-heading">
            <div class="profile-avatar"><i class="bi bi-person-workspace"></i></div>
            <div>
                <span class="dashboard-eyebrow">DADOS CADASTRAIS</span>
                <h2>Meu perfil</h2>
            </div>
        </div>
        <div class="profile-details">
            <div><span>Nome</span><strong>${professor.nome}</strong></div>
            <div><span>E-mail</span><strong>${professor.email}</strong></div>
            <div><span>CPF</span><strong>${professor.cpf}</strong></div>
        </div>
    </section>
</div>
</body>
</html>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Painel do Aluno | Agenda Alunos</title>
</head>
<body>
<div class="dashboard-page">
    <section class="dashboard-welcome">
        <div>
            <span class="dashboard-eyebrow"><i class="bi bi-sun"></i> PAINEL DO ALUNO</span>
            <h1>Olá, ${aluno.nome}!</h1>
            <p>Que tal organizar o que precisa fazer e reservar um tempo para você?</p>
        </div>
        <div class="welcome-decoration"><i class="bi bi-calendar2-check"></i></div>
    </section>

    <section class="dashboard-section">
        <div class="dashboard-section-heading">
            <div>
                <span class="dashboard-eyebrow">SEU ESPAÇO</span>
                <h2>Organize sua rotina</h2>
                <p>Acesse suas ferramentas para acompanhar compromissos e responsabilidades.</p>
            </div>
        </div>

        <div class="row g-3">
            <div class="col-12 col-md-6 col-xl-4">
                <g:link controller="atividade" action="index" class="feature-card">
                    <div class="feature-icon icon-calendar"><i class="bi bi-calendar-week"></i></div>
                    <h3>Minha rotina</h3>
                    <p>Consulte as atividades e os compromissos cadastrados.</p>
                    <span class="feature-action">Ver atividades <i class="bi bi-arrow-right"></i></span>
                </g:link>
            </div>
            <div class="col-12 col-md-6 col-xl-4">
                <g:link controller="tarefa" action="index" class="feature-card">
                    <div class="feature-icon icon-task"><i class="bi bi-check2-square"></i></div>
                    <h3>Minhas tarefas</h3>
                    <p>Acompanhe suas tarefas e o andamento de cada uma.</p>
                    <span class="feature-action">Ver tarefas <i class="bi bi-arrow-right"></i></span>
                </g:link>
            </div>
            <div class="col-12 col-md-6 col-xl-4">
                <g:link controller="disciplina" action="index" class="feature-card">
                    <div class="feature-icon icon-book"><i class="bi bi-journal-bookmark"></i></div>
                    <h3>Minhas disciplinas</h3>
                    <p>Consulte as disciplinas relacionadas à sua vida acadêmica.</p>
                    <span class="feature-action">Ver disciplinas <i class="bi bi-arrow-right"></i></span>
                </g:link>
            </div>
        </div>
    </section>

    <section class="profile-panel">
        <div class="profile-panel-heading">
            <div class="profile-avatar"><i class="bi bi-person"></i></div>
            <div>
                <span class="dashboard-eyebrow">DADOS CADASTRAIS</span>
                <h2>Meu perfil</h2>
            </div>
        </div>
        <div class="profile-details">
            <div><span>Nome</span><strong>${aluno.nome}</strong></div>
            <div><span>Curso</span><strong>${aluno.curso}</strong></div>
            <div><span>Turma</span><strong>${aluno.turma}</strong></div>
            <div><span>Matrícula</span><strong>${aluno.matricula}</strong></div>
        </div>
    </section>
</div>
</body>
</html>

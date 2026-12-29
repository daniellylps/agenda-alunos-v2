
<!doctype html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>

    <title><g:layoutTitle default="Agenda Alunos"/></title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>

    <asset:stylesheet src="application.css"/>
    <g:layoutHead/>
</head>

<body>

<g:set var="paginaPublica"
       value="${controllerName in ['acesso', 'registro', 'login']}"/>

<g:if test="${paginaPublica}">

    <!-- PÁGINAS PÚBLICAS -->
    <main class="public-page">
        <g:layoutBody/>
    </main>

</g:if>
<g:else>

    <!-- ESTRUTURA DO SISTEMA -->
    <div class="app-wrapper">

        <!-- MENU LATERAL -->
        <aside class="sidebar">

            <div class="sidebar-brand">
                <div class="brand-icon">
                    <i class="bi bi-journal-check"></i>
                </div>

                <div>
                    <h5>Agenda Alunos</h5>
                    <small>Organize sua rotina</small>
                </div>
            </div>

            <div class="sidebar-content">

                <span class="menu-label">MENU PRINCIPAL</span>

                <nav class="sidebar-nav">

                    <a href="${createLink(uri: '/')}" class="sidebar-link">
                        <i class="bi bi-house-door"></i>
                        <span>Início</span>
                    </a>

                    <a href="${createLink(controller: 'usuario', action: 'index')}" class="sidebar-link">
                        <i class="bi bi-person-circle"></i>
                        <span>Minha Conta</span>
                    </a>

                    <a href="${createLink(controller: 'aluno')}" class="sidebar-link">
                        <i class="bi bi-person-badge"></i>
                        <span>Alunos</span>
                    </a>

                    <a href="${createLink(controller: 'professor')}" class="sidebar-link">
                        <i class="bi bi-person-workspace"></i>
                        <span>Professores</span>
                    </a>

                    <a href="${createLink(controller: 'disciplina')}" class="sidebar-link">
                        <i class="bi bi-book"></i>
                        <span>Disciplinas</span>
                    </a>

                    <a href="${createLink(controller: 'atividade')}" class="sidebar-link">
                        <i class="bi bi-calendar-event"></i>
                        <span>Atividades</span>
                    </a>

                    <a href="${createLink(controller: 'tarefa')}" class="sidebar-link">
                        <i class="bi bi-check2-square"></i>
                        <span>Tarefas</span>
                    </a>

                </nav>
            </div>

            <!-- RODAPÉ DO MENU -->
            <div class="sidebar-footer">
                <i class="bi bi-lightbulb"></i>
                <span>
                    Organize seu tempo.<br/>
                    Valorize seu aprendizado.
                </span>
            </div>

        </aside>

        <!-- CONTEÚDO PRINCIPAL -->
        <main class="main-content">

            <!-- CABEÇALHO -->
            <header class="top-header">

                <button class="mobile-menu-button"
                        type="button"
                        data-bs-toggle="collapse"
                        data-bs-target="#mobileSidebar"
                        aria-label="Abrir menu">

                    <i class="bi bi-list"></i>
                </button>

                <div class="header-title">
                    <span>AGENDA ALUNOS</span>
                    <h6>Seu espaço de organização</h6>
                </div>

                <div class="header-user">
                    <div class="header-avatar">
                        <i class="bi bi-person"></i>
                    </div>
                </div>

            </header>

            <!-- MENU PARA CELULAR -->
            <div class="mobile-navigation collapse" id="mobileSidebar">

                <a href="${createLink(uri: '/')}">
                    <i class="bi bi-house-door"></i> Início
                </a>

                <a href="${createLink(controller: 'usuario', action: 'index')}">
                    <i class="bi bi-person-circle"></i> Minha Conta
                </a>

                <a href="${createLink(controller: 'aluno')}">
                    <i class="bi bi-person-badge"></i> Alunos
                </a>

                <a href="${createLink(controller: 'professor')}">
                    <i class="bi bi-person-workspace"></i> Professores
                </a>

                <a href="${createLink(controller: 'disciplina')}">
                    <i class="bi bi-book"></i> Disciplinas
                </a>

                <a href="${createLink(controller: 'atividade')}">
                    <i class="bi bi-calendar-event"></i> Atividades
                </a>

                <a href="${createLink(controller: 'tarefa')}">
                    <i class="bi bi-check2-square"></i> Tarefas
                </a>

            </div>

            <!-- PÁGINA -->
            <section class="page-content">
                <g:layoutBody/>
            </section>

            <!-- RODAPÉ -->
            <footer class="app-footer">
                Agenda Alunos © 2026 - Organização e planejamento acadêmico.
            </footer>

        </main>
    </div>

</g:else>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

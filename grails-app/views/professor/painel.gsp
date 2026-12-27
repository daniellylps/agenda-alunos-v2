<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8">
    <title>Painel do Professor | Agenda-Alunos</title>
</head>
<body>

<div class="container py-4">

    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold text-success mb-1">
                <i class="bi bi-person-workspace me-2"></i>Painel do Professor
            </h2>
            <p class="text-muted mb-0">
                Bem-vindo(a), <strong>${professor?.nome}</strong> — gerencie suas disciplinas, atividades e turmas.
            </p>
        </div>

        <div class="d-flex gap-2 mt-3 mt-md-0">
            <g:link controller="disciplina" action="create" class="btn btn-success">
                <i class="bi bi-plus-circle me-1"></i> Nova Disciplina
            </g:link>
            <g:link controller="atividade" action="create" class="btn btn-outline-success">
                <i class="bi bi-calendar-plus me-1"></i> Nova Atividade
            </g:link>
        </div>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100" style="border-left: 5px solid #198754 !important;">
                <div class="card-body">
                    <span class="text-muted small text-uppercase fw-semibold">Minhas Disciplinas</span>
                    <h3 class="fw-bold text-success mt-2 mb-0">${disciplinas?.size() ?: 0}</h3>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100" style="border-left: 5px solid #146c43 !important;">
                <div class="card-body">
                    <span class="text-muted small text-uppercase fw-semibold">Atividades Criadas</span>
                    <h3 class="fw-bold text-success mt-2 mb-0">${atividades?.size() ?: 0}</h3>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100" style="border-left: 5px solid #0f5132 !important;">
                <div class="card-body">
                    <span class="text-muted small text-uppercase fw-semibold">Alunos Matriculados</span>
                    <h3 class="fw-bold text-success mt-2 mb-0">${alunos?.size() ?: 0}</h3>
                </div>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm mb-4">
        <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
            <span class="fw-semibold"><i class="bi bi-book me-2"></i>Minhas Disciplinas</span>
            <g:link controller="disciplina" action="index" class="btn btn-sm btn-light text-success fw-semibold">
                Ver todas
            </g:link>
        </div>
        <div class="card-body p-0">
            <g:if test="${disciplinas}">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Nome</th>
                                <th>Série</th>
                                <th>Curso</th>
                                <th>Alunos</th>
                                <th class="text-end">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <g:each in="${disciplinas}" var="d">
                                <tr>
                                    <td class="fw-semibold">${d.nome}</td>
                                    <td>${d.serie}</td>
                                    <td>${d.curso}</td>
                                    <td><span class="badge bg-success-subtle text-success">${d.alunos?.size() ?: 0}</span></td>
                                    <td class="text-end">
                                        <g:link controller="disciplina" action="show" id="${d.id}" class="btn btn-sm btn-outline-success">
                                            Ver
                                        </g:link>
                                        <g:link controller="disciplina" action="edit" id="${d.id}" class="btn btn-sm btn-success">
                                            Editar
                                        </g:link>
                                    </td>
                                </tr>
                            </g:each>
                        </tbody>
                    </table>
                </div>
            </g:if>
            <g:else>
                <div class="p-4 text-center text-muted">
                    Nenhuma disciplina cadastrada para você ainda.
                </div>
            </g:else>
        </div>
    </div>

    <div class="card border-0 shadow-sm mb-4">
        <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
            <span class="fw-semibold"><i class="bi bi-journal-check me-2"></i>Atividades</span>
            <g:link controller="atividade" action="index" class="btn btn-sm btn-light text-success fw-semibold">
                Ver todas
            </g:link>
        </div>
        <div class="card-body p-0">
            <g:if test="${atividades}">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Título</th>
                                <th>Disciplina</th>
                                <th>Data</th>
                                <th>Prioridade</th>
                                <th>Status</th>
                                <th class="text-end">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <g:each in="${atividades}" var="a">
                                <tr>
                                    <td class="fw-semibold">${a.titulo}</td>
                                    <td>${a.disciplina?.nome}</td>
                                    <td><g:formatDate format="dd/MM/yyyy" date="${a.data}"/></td>
                                    <td><span class="badge bg-light text-dark border">${a.prioridade}</span></td>
                                    <td><span class="badge bg-success-subtle text-success">${a.status}</span></td>
                                    <td class="text-end">
                                        <g:link controller="atividade" action="edit" id="${a.id}" class="btn btn-sm btn-outline-success">
                                            Editar
                                        </g:link>
                                    </td>
                                </tr>
                            </g:each>
                        </tbody>
                    </table>
                </div>
            </g:if>
            <g:else>
                <div class="p-4 text-center text-muted">
                    Nenhuma atividade cadastrada nas suas disciplinas.
                </div>
            </g:else>
        </div>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="card-header bg-success text-white">
            <span class="fw-semibold"><i class="bi bi-people me-2"></i>Alunos Matriculados</span>
        </div>
        <div class="card-body p-0">
            <g:if test="${alunos}">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Nome</th>
                                <th>Matrícula</th>
                                <th>Curso</th>
                                <th>Turma</th>
                                <th>E-mail</th>
                            </tr>
                        </thead>
                        <tbody>
                            <g:each in="${alunos}" var="al">
                                <tr>
                                    <td class="fw-semibold">${al.nome}</td>
                                    <td>${al.matricula}</td>
                                    <td>${al.curso}</td>
                                    <td>${al.turma}</td>
                                    <td>${al.email}</td>
                                </tr>
                            </g:each>
                        </tbody>
                    </table>
                </div>
            </g:if>
            <g:else>
                <div class="p-4 text-center text-muted">
                    Nenhum aluno matriculado nas suas disciplinas até o momento.
                </div>
            </g:else>
        </div>
    </div>

</div>

</body>
</html>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Alunos | Agenda Alunos</title>
</head>
<body>

<div class="task-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-person-badge"></i> GERENCIAMENTO ACADÊMICO</span>
            <h1>Alunos cadastrados</h1>
            <p>Consulte os registros e acompanhe as informações dos estudantes.</p>
        </div>
        <g:link controller="aluno" action="create" class="task-primary-button">
            <i class="bi bi-plus-lg"></i> Novo aluno
        </g:link>
    </section>

    <section class="task-list-card">
        <div class="task-card-heading">
            <div>
                <h2>Registro de estudantes</h2>
                <p>${alunoCount ?: alunoList?.size() ?: 0} registro(s) cadastrado(s)</p>
            </div>
            <span class="task-heading-icon"><i class="bi bi-people"></i></span>
        </div>

        <g:if test="${alunoList}">
            <div class="table-responsive">
                <table class="table task-table align-middle mb-0">
                    <thead>
                        <tr>
                            <th scope="col">Aluno</th>
                            <th scope="col">Matrícula</th>
                            <th scope="col">Curso</th>
                            <th scope="col">Turma</th>
                            <th scope="col" class="text-end">Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <g:each in="${alunoList}" var="aluno">
                            <tr>
                                <td>
                                    <strong class="task-name">${aluno.nome}</strong>
                                    <small class="task-description">${aluno.email}</small>
                                </td>
                                <td>${aluno.matricula}</td>
                                <td>${aluno.curso}</td>
                                <td>${aluno.turma}</td>
                                <td class="text-end text-nowrap">
                                    <g:link controller="aluno" action="show" id="${aluno.id}" class="task-icon-button" title="Visualizar">
                                        <i class="bi bi-eye"></i>
                                    </g:link>
                                    <g:link controller="aluno" action="edit" id="${aluno.id}" class="task-icon-button" title="Editar">
                                        <i class="bi bi-pencil"></i>
                                    </g:link>
                                </td>
                            </tr>
                        </g:each>
                    </tbody>
                </table>
            </div>
        </g:if>
        <g:else>
            <div class="p-4 text-center task-muted">
                Nenhum aluno cadastrado até o momento.
            </div>
        </g:else>
    </section>

    <div class="task-back-link">
        <g:link uri="/"><i class="bi bi-arrow-left"></i> Voltar ao início</g:link>
    </div>
</div>

</body>
</html>
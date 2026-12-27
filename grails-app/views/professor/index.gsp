<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Professores | Agenda Alunos</title>
</head>
<body>

<div class="task-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-person-workspace"></i> GERENCIAMENTO ACADÊMICO</span>
            <h1>Professores cadastrados</h1>
            <p>Consulte os registros e as informações dos professores.</p>
        </div>
        <g:link controller="professor" action="create" class="task-primary-button">
            <i class="bi bi-plus-lg"></i> Novo professor
        </g:link>
    </section>

    <section class="task-list-card">
        <div class="task-card-heading">
            <div>
                <h2>Registro de professores</h2>
                <p>${professorCount ?: professorList?.size() ?: 0} registro(s) cadastrado(s)</p>
            </div>
            <span class="task-heading-icon"><i class="bi bi-person-workspace"></i></span>
        </div>

        <g:if test="${professorList}">
            <div class="table-responsive">
                <table class="table task-table align-middle mb-0">
                    <thead>
                        <tr>
                            <th scope="col">Professor</th>
                            <th scope="col">CPF</th>
                            <th scope="col">Disciplinas</th>
                            <th scope="col" class="text-end">Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <g:each in="${professorList}" var="professor">
                            <tr>
                                <td>
                                    <strong class="task-name">${professor.nome}</strong>
                                    <small class="task-description">${professor.email}</small>
                                </td>
                                <td>${professor.cpf}</td>
                                <td>${professor.disciplinas?.size() ?: 0}</td>
                                <td class="text-end text-nowrap">
                                    <g:link controller="professor" action="show" id="${professor.id}" class="task-icon-button" title="Visualizar">
                                        <i class="bi bi-eye"></i>
                                    </g:link>
                                    <g:link controller="professor" action="edit" id="${professor.id}" class="task-icon-button" title="Editar">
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
                Nenhum professor cadastrado até o momento.
            </div>
        </g:else>
    </section>

    <div class="task-back-link">
        <g:link uri="/"><i class="bi bi-arrow-left"></i> Voltar ao início</g:link>
    </div>
</div>

</body>
</html>
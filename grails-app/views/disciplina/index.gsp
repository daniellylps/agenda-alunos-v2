<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Disciplinas | Agenda Alunos</title>
</head>
<body>

<div class="task-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-book"></i> GERENCIAMENTO ACADÊMICO</span>
            <h1>Disciplinas</h1>
            <p>Consulte e gerencie as disciplinas cadastradas.</p>
        </div>
        <g:link controller="disciplina" action="create" class="task-primary-button">
            <i class="bi bi-plus-lg"></i> Nova disciplina
        </g:link>
    </section>

    <section class="task-list-card">
        <div class="task-card-heading">
            <div>
                <h2>Lista de disciplinas</h2>
                <p>${disciplinaCount ?: disciplinaList?.size() ?: 0} registro(s) cadastrado(s)</p>
            </div>
            <span class="task-heading-icon"><i class="bi bi-book-half"></i></span>
        </div>

        <g:if test="${disciplinaList}">
            <div class="table-responsive">
                <table class="table task-table align-middle mb-0">
                    <thead>
                        <tr>
                            <th scope="col">Disciplina</th>
                            <th scope="col">Série</th>
                            <th scope="col">Curso</th>
                            <th scope="col">Professor</th>
                            <th scope="col" class="text-end">Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <g:each in="${disciplinaList}" var="disciplina">
                            <tr>
                                <td>
                                    <strong class="task-name">${disciplina.nome ?: 'Sem nome'}</strong>
                                </td>
                                <td>${disciplina.serie ?: '-'}</td>
                                <td>${disciplina.curso ?: '-'}</td>
                                <td>
                                    <g:if test="${disciplina.professor}">
                                        ${disciplina.professor.nome}
                                    </g:if>
                                    <g:else>
                                        <span class="task-muted">Não vinculado</span>
                                    </g:else>
                                </td>
                                <td class="text-end text-nowrap">
                                    <g:link controller="disciplina" action="show" id="${disciplina.id}" class="task-icon-button" title="Visualizar">
                                        <i class="bi bi-eye"></i>
                                    </g:link>
                                    <g:link controller="disciplina" action="edit" id="${disciplina.id}" class="task-icon-button" title="Editar">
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
                Nenhuma disciplina cadastrada até o momento.
            </div>
        </g:else>
    </section>

    <div class="task-back-link">
        <g:link uri="/"><i class="bi bi-arrow-left"></i> Voltar ao início</g:link>
    </div>
</div>

</body>
</html>
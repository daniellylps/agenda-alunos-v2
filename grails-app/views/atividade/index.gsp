<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Atividades | Agenda Alunos</title>
</head>
<body>

<div class="task-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-calendar-event"></i> ORGANIZAÇÃO ACADÊMICA</span>
            <h1>Minhas atividades</h1>
            <p>Consulte e organize suas atividades em um só lugar.</p>
        </div>
        <g:link controller="atividade" action="create" class="task-primary-button">
            <i class="bi bi-plus-lg"></i> Nova atividade
        </g:link>
    </section>

    <section class="task-list-card">
        <div class="task-card-heading">
            <div>
                <h2>Lista de atividades</h2>
                <p>${atividadeCount ?: atividadeList?.size() ?: 0} registro(s) cadastrado(s)</p>
            </div>
            <span class="task-heading-icon"><i class="bi bi-calendar-check"></i></span>
        </div>

        <g:if test="${atividadeList}">
            <div class="table-responsive">
                <table class="table task-table align-middle mb-0">
                    <thead>
                        <tr>
                            <th scope="col">Atividade</th>
                            <th scope="col">Data</th>
                            <th scope="col">Horário</th>
                            <th scope="col">Categoria</th>
                            <th scope="col">Prioridade</th>
                            <th scope="col">Status</th>
                            <th scope="col" class="text-end">Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <g:each in="${atividadeList}" var="atividade">
                            <tr>
                                <td>
                                    <strong class="task-name">${atividade.titulo}</strong>
                                    <g:if test="${atividade.disciplina}">
                                        <small class="task-description">${atividade.disciplina.nome}</small>
                                    </g:if>
                                </td>
                                <td>
                                    <g:if test="${atividade.data}">
                                        <g:formatDate format="dd/MM/yyyy" date="${atividade.data}"/>
                                    </g:if>
                                    <g:else>
                                        <span class="task-muted">Não definida</span>
                                    </g:else>
                                </td>
                                <td>
                                    <g:if test="${atividade.horaInicio || atividade.horaFim}">
                                        ${atividade.horaInicio ?: ''} – ${atividade.horaFim ?: ''}
                                    </g:if>
                                    <g:else>—</g:else>
                                </td>
                                <td>${atividade.categoria ?: '—'}</td>
                                <td>${atividade.prioridade ?: '—'}</td>
                                <td>
                                    <span class="task-status ${atividade.status == 'Em andamento' ? 'status-progress' : 'status-pending'}">
                                        ${atividade.status ?: 'Pendente'}
                                    </span>
                                </td>
                                <td class="text-end text-nowrap">
                                    <g:link controller="atividade" action="show" id="${atividade.id}" class="task-icon-button" title="Visualizar">
                                        <i class="bi bi-eye"></i>
                                    </g:link>
                                    <g:link controller="atividade" action="edit" id="${atividade.id}" class="task-icon-button" title="Editar">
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
                Nenhuma atividade cadastrada até o momento.
            </div>
        </g:else>
    </section>

    <div class="task-back-link">
        <g:link uri="/"><i class="bi bi-arrow-left"></i> Voltar ao início</g:link>
    </div>
</div>

</body>
</html>
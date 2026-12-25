@{ model="List<agenda.alunos.Tarefa> tarefaList; Number tarefaCount" }
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Minhas tarefas | Agenda Alunos</title>
</head>
<body>
<div class="task-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-check2-square"></i> ORGANIZAÇÃO PESSOAL</span>
            <h1>Minhas tarefas</h1>
            <p>Registre o que precisa fazer e acompanhe seu progresso.</p>
        </div>
        <g:link controller="tarefa" action="create" class="task-primary-button"><i class="bi bi-plus-lg"></i> Nova tarefa</g:link>
    </section>

    <g:if test="${flash.message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle me-2"></i>${flash.message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Fechar"></button>
        </div>
    </g:if>

    <section class="task-list-card">
        <div class="task-card-heading">
            <div>
                <h2>Lista de tarefas</h2>
                <p>${tarefaCount ?: 0} registro(s) cadastrado(s)</p>
            </div>
            <span class="task-heading-icon"><i class="bi bi-list-check"></i></span>
        </div>

        <g:if test="${tarefaList}">
            <div class="table-responsive">
                <table class="table task-table align-middle mb-0">
                    <thead><tr>
                        <th scope="col">Tarefa</th>
                        <th scope="col">Início</th>
                        <th scope="col">Conclusão</th>
                        <th scope="col">Status</th>
                        <th scope="col" class="text-end">Ações</th>
                    </tr></thead>
                    <tbody>
                    <g:each in="${tarefaList}" var="item">
                        <tr>
                            <td>
                                <strong class="task-name">${item.titulo}</strong>
                                <g:if test="${item.descricao}"><small class="task-description">${item.descricao}</small></g:if>
                            </td>
                            <td><g:formatDate date="${item.dataInicio}" format="dd/MM/yyyy" /></td>
                            <td><g:if test="${item.dataConclusao}"><g:formatDate date="${item.dataConclusao}" format="dd/MM/yyyy" /></g:if><g:else><span class="task-muted">Não definida</span></g:else></td>
                            <td><span class="task-status ${item.status == 'Concluída' ? 'status-done' : (item.status == 'Em andamento' ? 'status-progress' : 'status-pending')}">${item.status}</span></td>
                            <td class="text-end text-nowrap">
                                <g:link action="show" resource="${item}" class="task-icon-button" title="Visualizar"><i class="bi bi-eye"></i></g:link>
                                <g:link action="edit" resource="${item}" class="task-icon-button" title="Editar"><i class="bi bi-pencil"></i></g:link>
                            </td>
                        </tr>
                    </g:each>
                    </tbody>
                </table>
            </div>
            <g:if test="${tarefaCount > (params.int('max') ?: 10)}">
                <div class="task-pagination"><g:paginate total="${tarefaCount ?: 0}" /></div>
            </g:if>
        </g:if>
        <g:else>
            <div class="task-empty-state">
                <div class="task-empty-icon"><i class="bi bi-clipboard-check"></i></div>
                <h3>Nenhuma tarefa cadastrada</h3>
                <p>Quando você adicionar uma tarefa, ela aparecerá aqui.</p>
                <g:link controller="tarefa" action="create" class="task-primary-button"><i class="bi bi-plus-lg"></i> Cadastrar primeira tarefa</g:link>
            </div>
        </g:else>
    </section>
    <div class="task-back-link"><g:link controller="aluno" action="painel"><i class="bi bi-arrow-left"></i> Voltar ao painel</g:link></div>
</div>
</body>
</html>

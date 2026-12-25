@{ model="agenda.alunos.Tarefa tarefa" }
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Detalhes da tarefa | Agenda Alunos</title>
</head>
<body>
<div class="task-page task-form-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-card-checklist"></i> SUA ORGANIZAÇÃO</span>
            <h1>Detalhes da tarefa</h1>
            <p>Confira as informações cadastradas.</p>
        </div>
        <g:link controller="tarefa" action="index" class="task-secondary-button"><i class="bi bi-arrow-left"></i> Voltar</g:link>
    </section>
    <section class="task-form-card task-detail-card">
        <div class="task-detail-title"><span class="task-heading-icon"><i class="bi bi-clipboard-check"></i></span><div><h2>${tarefa.titulo}</h2><span class="task-status ${tarefa.status == 'Concluída' ? 'status-done' : (tarefa.status == 'Em andamento' ? 'status-progress' : 'status-pending')}">${tarefa.status}</span></div></div>
        <dl class="task-detail-grid">
            <div><dt>Descrição</dt><dd><g:if test="${tarefa.descricao}">${tarefa.descricao}</g:if><g:else><span class="task-muted">Nenhuma descrição informada.</span></g:else></dd></div>
            <div><dt>Data de início</dt><dd><g:formatDate date="${tarefa.dataInicio}" format="dd/MM/yyyy" /></dd></div>
            <div><dt>Data de conclusão</dt><dd><g:if test="${tarefa.dataConclusao}"><g:formatDate date="${tarefa.dataConclusao}" format="dd/MM/yyyy" /></g:if><g:else><span class="task-muted">Não definida</span></g:else></dd></div>
            <g:if test="${tarefa.atividade}"><div><dt>Atividade relacionada</dt><dd>${tarefa.atividade}</dd></div></g:if>
        </dl>
        <div class="task-form-actions">
            <g:link controller="tarefa" action="edit" resource="${this.tarefa}" class="task-primary-button"><i class="bi bi-pencil"></i> Editar tarefa</g:link>
            <g:form resource="${this.tarefa}" controller="tarefa" method="DELETE" class="task-delete-form">
                <button class="task-danger-button" type="submit" onclick="return confirm('Tem certeza de que deseja excluir esta tarefa?');"><i class="bi bi-trash"></i> Excluir</button>
            </g:form>
        </div>
    </section>
</div>
</body>
</html>

@{ model="agenda.alunos.Tarefa tarefa" }
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Editar tarefa | Agenda Alunos</title>
</head>
<body>
<div class="page-content task-form-page">
    <div class="task-page-header">
        <div><span class="task-eyebrow">ORGANIZAÇÃO PESSOAL</span><h1>Editar tarefa</h1><p>Atualize as informações e o andamento desta tarefa.</p></div>
        <g:link class="btn btn-outline-secondary" action="index"><i class="bi bi-arrow-left"></i> Voltar</g:link>
    </div>
    <div class="task-form-card">
        <g:hasErrors bean="${this.tarefa}">
            <div class="alert alert-danger"><g:eachError bean="${this.tarefa}" var="error"><div><g:message error="${error}" /></div></g:eachError></div>
        </g:hasErrors>
        <g:form resource="${this.tarefa}" controller="tarefa" method="PUT" class="task-data-form">
            <g:hiddenField name="version" value="${this.tarefa?.version}" />
            <div class="task-form-intro"><h2>Dados da tarefa</h2><p>Faça as alterações necessárias.</p></div>
            <fieldset class="form">
                <f:all bean="tarefa" class="row g-3" requiredClass="mb-3 required" labelClass="col-sm-3 col-form-label" divClass="col-sm-9" widget-class="form-control" widget-invalidClass="is-invalid" widget-selectDateClass="form-select" widget-checkBoxClass="form-check-input" />
            </fieldset>
            <div class="task-form-actions">
                <g:link class="btn btn-outline-secondary" action="index">Cancelar</g:link>
                <button class="btn btn-success task-save-button" type="submit"><i class="bi bi-check-lg"></i> Salvar alterações</button>
            </div>
        </g:form>
    </div>
</div>
</body>
</html>

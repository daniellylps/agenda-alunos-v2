<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Nova tarefa | Agenda Alunos</title>
</head>
<body>
<div class="task-page task-form-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-plus-circle"></i> ORGANIZE SUA ROTINA</span>
            <h1>Nova tarefa</h1>
            <p>Preencha as informações para adicionar uma tarefa à sua agenda.</p>
        </div>
        <g:link controller="tarefa" action="index" class="task-secondary-button"><i class="bi bi-arrow-left"></i> Voltar</g:link>
    </section>

    <g:if test="${flash.message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${flash.message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Fechar"></button>
        </div>
    </g:if>

    <g:hasErrors bean="${this.tarefa}">
        <div class="alert alert-danger" role="alert">
            <strong>Confira os campos:</strong>
            <ul class="mb-0 mt-2">
                <g:eachError bean="${this.tarefa}" var="error">
                    <li><g:message error="${error}" /></li>
                </g:eachError>
            </ul>
        </div>
    </g:hasErrors>

    <section class="task-form-card">
        <div class="task-form-intro">
            <span class="task-heading-icon"><i class="bi bi-pencil-square"></i></span>
            <div>
                <h2>Informações da tarefa</h2>
                <p>Os campos obrigatórios devem ser preenchidos.</p>
            </div>
        </div>

        <g:form resource="${this.tarefa}" controller="tarefa" method="POST">
            <div class="row g-3 mt-1">
                <div class="col-12">
                    <label for="titulo" class="form-label fw-semibold">Título <span class="text-danger">*</span></label>
                    <g:textField name="titulo" value="${this.tarefa?.titulo}" class="form-control" placeholder="Ex: Estudar para a prova..." required="true" />
                </div>

                <div class="col-12">
                    <label for="descricao" class="form-label fw-semibold">Descrição</label>
                    <g:textArea name="descricao" value="${this.tarefa?.descricao}" class="form-control" rows="3" placeholder="Detalhes ou anotações sobre a tarefa..." />
                </div>

                <div class="col-md-6">
                    <label for="dataInicio" class="form-label fw-semibold">Data de início <span class="text-danger">*</span></label>
                    <input type="date" id="dataInicio" name="dataInicio" value="${this.tarefa?.dataInicio ? formatDate(date: this.tarefa.dataInicio, format: 'yyyy-MM-dd') : ''}" class="form-control" required />
                </div>

                <div class="col-md-6">
                    <label for="dataConclusao" class="form-label fw-semibold">Data de conclusão</label>
                    <input type="date" id="dataConclusao" name="dataConclusao" value="${this.tarefa?.dataConclusao ? formatDate(date: this.tarefa.dataConclusao, format: 'yyyy-MM-dd') : ''}" class="form-control" />
                </div>

                <div class="col-md-4">
                    <label for="status" class="form-label fw-semibold">Status</label>
                    <g:select name="status" from="${['Pendente', 'Em andamento', 'Concluída']}" value="${this.tarefa?.status ?: 'Pendente'}" class="form-select" />
                </div>

                <div class="col-md-4">
                    <label for="aluno" class="form-label fw-semibold">Aluno <span class="text-danger">*</span></label>
                    <g:select name="aluno.id" from="${agenda.alunos.Aluno.list()}" optionKey="id" value="${this.tarefa?.aluno?.id}" noSelection="['': 'Selecione um aluno...']" class="form-select" required="true" />
                </div>

                <div class="col-md-4">
                    <label for="atividade" class="form-label fw-semibold">Atividade relacionada</label>
                    <g:select name="atividade.id" from="${agenda.alunos.Atividade.list()}" optionKey="id" value="${this.tarefa?.atividade?.id}" noSelection="['': 'Nenhuma atividade vinculada']" class="form-select" />
                </div>
            </div>

            <div class="task-form-actions mt-4">
                <g:link controller="tarefa" action="index" class="task-secondary-button">Cancelar</g:link>
                <button class="task-primary-button" type="submit"><i class="bi bi-check2"></i> Salvar tarefa</button>
            </div>
        </g:form>
    </section>
</div>
</body>
</html>
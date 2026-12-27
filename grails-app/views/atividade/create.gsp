<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Nova atividade | Agenda Alunos</title>
</head>
<body>
<div class="task-page task-form-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-plus-circle"></i> ORGANIZE SUA ROTINA</span>
            <h1>Nova atividade</h1>
            <p>Preencha as informações para organizar sua atividade.</p>
        </div>
        <g:link controller="atividade" action="index" class="task-secondary-button"><i class="bi bi-arrow-left"></i> Voltar</g:link>
    </section>

    <g:if test="${flash.message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${flash.message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Fechar"></button>
        </div>
    </g:if>

    <g:hasErrors bean="${this.atividade}">
        <div class="alert alert-danger" role="alert">
            <strong>Confira os campos:</strong>
            <ul class="mb-0 mt-2">
                <g:eachError bean="${this.atividade}" var="error">
                    <li><g:message error="${error}" /></li>
                </g:eachError>
            </ul>
        </div>
    </g:hasErrors>

    <section class="task-form-card">
        <div class="task-form-intro">
            <span class="task-heading-icon"><i class="bi bi-calendar-plus"></i></span>
            <div>
                <h2>Informações da atividade</h2>
                <p>Os campos obrigatórios devem ser preenchidos.</p>
            </div>
        </div>

        <g:form resource="${this.atividade}" controller="atividade" method="POST">
            <div class="row g-3 mt-1">
                <div class="col-12">
                    <label for="titulo" class="form-label fw-semibold">Título da atividade <span class="text-danger">*</span></label>
                    <g:textField name="titulo" value="${this.atividade?.titulo}" class="form-control" placeholder="Ex: Lista de exercícios..." required="true" />
                </div>

                <div class="col-12">
                    <label for="descricao" class="form-label fw-semibold">Descrição</label>
                    <g:textArea name="descricao" value="${this.atividade?.descricao}" class="form-control" rows="3" placeholder="Detalhes ou orientações..." />
                </div>

                <div class="col-12">
                    <label for="disciplina" class="form-label fw-semibold">Disciplina</label>
                    <g:select name="disciplina.id" from="${agenda.alunos.Disciplina.list()}" optionKey="id" value="${this.atividade?.disciplina?.id ?: params['disciplina.id']}" noSelection="['': 'Selecione uma disciplina...']" class="form-select" />
                </div>

                <div class="col-md-4">
                    <label for="data" class="form-label fw-semibold">Data</label>
                    <input type="date" id="data" name="data" value="${this.atividade?.data ? formatDate(date: this.atividade.data, format: 'yyyy-MM-dd') : ''}" class="form-control" />
                </div>

                <div class="col-md-4">
                    <label for="horaInicio" class="form-label fw-semibold">Hora de início</label>
                    <input type="time" id="horaInicio" name="horaInicio" value="${this.atividade?.horaInicio ?: ''}" class="form-control" />
                </div>

                <div class="col-md-4">
                    <label for="horaFim" class="form-label fw-semibold">Hora de término</label>
                    <input type="time" id="horaFim" name="horaFim" value="${this.atividade?.horaFim ?: ''}" class="form-control" />
                </div>

                <div class="col-md-4">
                    <label for="categoria" class="form-label fw-semibold">Categoria</label>
                    <g:textField name="categoria" value="${this.atividade?.categoria}" class="form-control" placeholder="Ex: Prova, Trabalho..." />
                </div>

                <div class="col-md-4">
                    <label for="prioridade" class="form-label fw-semibold">Prioridade</label>
                    <g:select name="prioridade" from="${['Baixa', 'Média', 'Alta']}" value="${this.atividade?.prioridade}" noSelection="['': 'Selecione...']" class="form-select" />
                </div>

                <div class="col-md-4">
                    <label for="status" class="form-label fw-semibold">Status</label>
                    <g:select name="status" from="${['Pendente', 'Em andamento', 'Concluída']}" value="${this.atividade?.status}" noSelection="['': 'Selecione...']" class="form-select" />
                </div>
            </div>

            <div class="task-form-actions mt-4">
                <g:link controller="atividade" action="index" class="task-secondary-button">Cancelar</g:link>
                <button class="task-primary-button" type="submit"><i class="bi bi-check2"></i> Salvar atividade</button>
            </div>
        </g:form>
    </section>
</div>
</body>
</html>
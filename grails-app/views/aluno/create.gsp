<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Cadastrar aluno | Agenda Alunos</title>
</head>
<body>
<div class="task-page task-form-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-plus-circle"></i> GERENCIAMENTO ACADÊMICO</span>
            <h1>Novo aluno</h1>
            <p>Preencha as informações para cadastrar um novo aluno.</p>
        </div>
        <g:link controller="aluno" action="index" class="task-secondary-button"><i class="bi bi-arrow-left"></i> Voltar</g:link>
    </section>

    <g:if test="${flash.message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${flash.message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Fechar"></button>
        </div>
    </g:if>

    <g:hasErrors bean="${this.aluno}">
        <div class="alert alert-danger" role="alert">
            <strong>Confira os campos:</strong>
            <ul class="mb-0 mt-2">
                <g:eachError bean="${this.aluno}" var="error">
                    <li><g:message error="${error}" /></li>
                </g:eachError>
            </ul>
        </div>
    </g:hasErrors>

    <section class="task-form-card">
        <div class="task-form-intro">
            <span class="task-heading-icon"><i class="bi bi-person-plus"></i></span>
            <div>
                <h2>Informações do aluno</h2>
                <p>Os campos obrigatórios devem ser preenchidos.</p>
            </div>
        </div>

        <g:form resource="${this.aluno}" controller="aluno" method="POST">
            <div class="row g-3 mt-1">
                <div class="col-12">
                    <label for="nome" class="form-label fw-semibold">Nome completo <span class="text-danger">*</span></label>
                    <g:textField name="nome" value="${this.aluno?.nome}" class="form-control" placeholder="Ex: João da Silva" required="true" />
                </div>

                <div class="col-md-6">
                    <label for="email" class="form-label fw-semibold">E-mail <span class="text-danger">*</span></label>
                    <g:field type="email" name="email" value="${this.aluno?.email}" class="form-control" placeholder="aluno@escola.com" required="true" />
                </div>

                <div class="col-md-6">
                    <label for="cpf" class="form-label fw-semibold">CPF <span class="text-danger">*</span></label>
                    <g:textField name="cpf" value="${this.aluno?.cpf}" class="form-control" placeholder="000.000.000-00" required="true" />
                </div>

                <div class="col-md-4">
                    <label for="matricula" class="form-label fw-semibold">Matrícula <span class="text-danger">*</span></label>
                    <g:textField name="matricula" value="${this.aluno?.matricula}" class="form-control" placeholder="Ex: 2026001" required="true" />
                </div>

                <div class="col-md-4">
                    <label for="curso" class="form-label fw-semibold">Curso <span class="text-danger">*</span></label>
                    <g:textField name="curso" value="${this.aluno?.curso}" class="form-control" placeholder="Ex: Informática" required="true" />
                </div>

                <div class="col-md-4">
                    <label for="turma" class="form-label fw-semibold">Turma <span class="text-danger">*</span></label>
                    <g:textField name="turma" value="${this.aluno?.turma}" class="form-control" placeholder="Ex: 1º Ano A" required="true" />
                </div>

                <div class="col-12">
                    <label for="usuario" class="form-label fw-semibold">Usuário vinculado</label>
                    <g:select name="usuario.id" from="${agenda.alunos.Usuario.list()}" optionKey="id" optionValue="login" value="${this.aluno?.usuario?.id}" noSelection="['': 'Selecione um usuário (opcional)...']" class="form-select" />
                </div>
            </div>

            <div class="task-form-actions mt-4">
                <g:link controller="aluno" action="index" class="task-secondary-button">Cancelar</g:link>
                <button class="task-primary-button" type="submit"><i class="bi bi-check2"></i> Salvar aluno</button>
            </div>
        </g:form>
    </section>
</div>
</body>
</html>
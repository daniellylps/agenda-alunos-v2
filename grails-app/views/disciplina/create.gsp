<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Cadastrar disciplina | Agenda Alunos</title>
</head>
<body>
<div class="task-page task-form-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-plus-circle"></i> GERENCIAMENTO ACADÊMICO</span>
            <h1>Nova disciplina</h1>
            <p>Preencha as informações para cadastrar uma nova disciplina.</p>
        </div>
        <g:link controller="disciplina" action="index" class="task-secondary-button"><i class="bi bi-arrow-left"></i> Voltar</g:link>
    </section>

    <g:if test="${flash.message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${flash.message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Fechar"></button>
        </div>
    </g:if>

    <g:hasErrors bean="${this.disciplina}">
        <div class="alert alert-danger" role="alert">
            <strong>Confira os campos:</strong>
            <ul class="mb-0 mt-2">
                <g:eachError bean="${this.disciplina}" var="error">
                    <li><g:message error="${error}" /></li>
                </g:eachError>
            </ul>
        </div>
    </g:hasErrors>

    <section class="task-form-card">
        <div class="task-form-intro">
            <span class="task-heading-icon"><i class="bi bi-journal-plus"></i></span>
            <div>
                <h2>Informações da disciplina</h2>
                <p>Os campos obrigatórios devem ser preenchidos.</p>
            </div>
        </div>

        <g:form resource="${this.disciplina}" controller="disciplina" method="POST">
            <div class="row g-3 mt-1">
                <div class="col-12">
                    <label for="nome" class="form-label fw-semibold">Nome da disciplina <span class="text-danger">*</span></label>
                    <g:textField name="nome" value="${this.disciplina?.nome}" class="form-control" placeholder="Ex: Matemática, Programação Web..." required="true" />
                </div>

                <div class="col-md-6">
                    <label for="serie" class="form-label fw-semibold">Série <span class="text-danger">*</span></label>
                    <g:textField name="serie" value="${this.disciplina?.serie}" class="form-control" placeholder="Ex: 1º Ano" required="true" />
                </div>

                <div class="col-md-6">
                    <label for="curso" class="form-label fw-semibold">Curso <span class="text-danger">*</span></label>
                    <g:textField name="curso" value="${this.disciplina?.curso}" class="form-control" placeholder="Ex: Informática" required="true" />
                </div>

                <div class="col-12">
                    <label for="professor" class="form-label fw-semibold">Professor</label>
                    <g:select name="professor.id" from="${agenda.alunos.Professor.list()}" optionKey="id" value="${this.disciplina?.professor?.id}" noSelection="['': 'Selecione um professor...']" class="form-select" />
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold">Alunos</label>
                    <div class="border rounded-3 p-2" style="max-height: 220px; overflow-y: auto; background: #fbfdfb;">
                        <g:set var="listaAlunos" value="${agenda.alunos.Aluno.list()}" />
                        <g:if test="${listaAlunos}">
                            <g:each in="${listaAlunos}" var="aluno">
                                <label class="d-flex align-items-center gap-2 p-2 rounded mb-0" style="cursor: pointer;">
                                    <g:checkBox name="alunos" value="${aluno.id}" checked="${this.disciplina?.alunos?.contains(aluno)}" class="form-check-input m-0" />
                                    <span>${aluno}</span>
                                </label>
                            </g:each>
                        </g:if>
                        <g:else>
                            <div class="text-muted p-2 small">Nenhum aluno cadastrado ainda.</div>
                        </g:else>
                    </div>
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold">Atividades</label>
                    <div class="border rounded-3 p-3" style="background: #fbfdfb;">
                        <p class="text-muted small mb-2">Salve a disciplina primeiro para vincular atividades diretamente a ela, ou adicione uma nova agora:</p>
                        <g:link controller="atividade" action="create" class="task-secondary-button">
                            <i class="bi bi-plus-circle"></i> Adicionar Atividade
                        </g:link>
                    </div>
                </div>
            </div>

            <div class="task-form-actions mt-4">
                <g:link controller="disciplina" action="index" class="task-secondary-button">Cancelar</g:link>
                <button class="task-primary-button" type="submit"><i class="bi bi-check2"></i> Salvar disciplina</button>
            </div>
        </g:form>
    </section>
</div>
</body>
</html>
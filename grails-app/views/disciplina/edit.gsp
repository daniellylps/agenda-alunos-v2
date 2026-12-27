<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Editar disciplina | Agenda Alunos</title>
</head>
<body>
<div class="task-page task-form-page">
    <section class="task-heading">
        <div>
            <span class="task-eyebrow"><i class="bi bi-pencil-square"></i> ATUALIZE O REGISTRO</span>
            <h1>Editar disciplina</h1>
            <p>Altere os dados necessários e salve as mudanças.</p>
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
            <span class="task-heading-icon"><i class="bi bi-pencil-square"></i></span>
            <div>
                <h2>Informações da disciplina</h2>
                <p>Atualize os dados abaixo.</p>
            </div>
        </div>

        <g:form resource="${this.disciplina}" controller="disciplina" method="PUT">
            <g:hiddenField name="version" value="${this.disciplina?.version}" />
            <div class="row g-3 mt-1">
                <div class="col-12">
                    <label for="nome" class="form-label fw-semibold">Nome da disciplina <span class="text-danger">*</span></label>
                    <g:textField name="nome" value="${this.disciplina?.nome}" class="form-control" required="true" />
                </div>

                <div class="col-md-6">
                    <label for="serie" class="form-label fw-semibold">Série <span class="text-danger">*</span></label>
                    <g:textField name="serie" value="${this.disciplina?.serie}" class="form-control" required="true" />
                </div>

                <div class="col-md-6">
                    <label for="curso" class="form-label fw-semibold">Curso <span class="text-danger">*</span></label>
                    <g:textField name="curso" value="${this.disciplina?.curso}" class="form-control" required="true" />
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
                        <g:if test="${this.disciplina?.atividades}">
                            <ul class="list-group list-group-flush mb-3">
                                <g:each in="${this.disciplina.atividades}" var="atividade">
                                    <li class="list-group-item d-flex justify-content-between align-items-center bg-transparent px-0">
                                        <span>${atividade}</span>
                                        <g:link controller="atividade" action="show" id="${atividade.id}" class="task-icon-button" title="Visualizar"><i class="bi bi-eye"></i></g:link>
                                    </li>
                                </g:each>
                            </ul>
                        </g:if>
                        <g:else>
                            <p class="text-muted small mb-2">Nenhuma atividade vinculada a esta disciplina.</p>
                        </g:else>

                        <g:link controller="atividade" action="create" params="['disciplina.id': this.disciplina?.id]" class="task-secondary-button">
                            <i class="bi bi-plus-circle"></i> Adicionar Atividade
                        </g:link>
                    </div>
                </div>
            </div>

            <div class="task-form-actions mt-4">
                <g:link controller="disciplina" action="index" class="task-secondary-button">Cancelar</g:link>
                <button class="task-primary-button" type="submit"><i class="bi bi-check2"></i> Salvar alterações</button>
            </div>
        </g:form>
    </section>
</div>
</body>
</html>
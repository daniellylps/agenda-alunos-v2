
<!DOCTYPE html>
<html>
    <head>
        <meta name="layout" content="main" />
        <title>Editar Usuário</title>
    </head>
    <body>
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4 class="mb-0 text-dark fw-bold">
                            <i class="bi bi-pencil-square me-2 text-primary"></i>Editar Usuário
                        </h4>
                        <g:link class="btn btn-outline-secondary btn-sm" action="index">
                            <i class="bi bi-arrow-left me-1"></i> Voltar
                        </g:link>
                    </div>

                    <g:if test="${flash.message}">
                        <div class="alert alert-info" role="alert">${flash.message}</div>
                    </g:if>

                    <g:hasErrors bean="${this.usuario}">
                        <div class="alert alert-danger">
                            <g:eachError bean="${this.usuario}" var="error">
                                <div>
                                    <i class="bi bi-exclamation-triangle me-1"></i>
                                    <g:message error="${error}"/>
                                </div>
                            </g:eachError>
                        </div>
                    </g:hasErrors>

                    <g:form resource="${this.usuario}" method="PUT">
                        <g:hiddenField name="version" value="${this.usuario?.version}" />

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Login / Nome de Usuário</label>
                            <g:textField name="login" value="${this.usuario?.login}" class="form-control" />
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Nova Senha</label>
                            <g:passwordField name="senha" value="" class="form-control" autocomplete="new-password" />
                            <small class="text-muted">Deixe em branco se não desejar alterar a senha.</small>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary py-2 fw-semibold">
                                <i class="bi bi-check-lg me-1"></i> Atualizar Usuário
                            </button>
                        </div>
                    </g:form>
                </div>
            </div>
        </div>
    </body>
</html>

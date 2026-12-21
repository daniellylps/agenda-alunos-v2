
<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main" />
    <title>Minha Conta</title>
</head>
<body>

<div class="container py-4">

    <div class="mb-4">
        <h3 class="fw-bold mb-1">
            <i class="bi bi-person-circle me-2"></i>Minha Conta
        </h3>
        <p class="text-muted mb-0">
            Visualize e gerencie as informações da sua conta.
        </p>
    </div>

    <g:if test="${flash.message}">
        <div class="alert alert-success">
            ${flash.message}
        </div>
    </g:if>

    <div class="row g-4">

        <div class="col-lg-7">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body p-4">

                    <div class="d-flex align-items-center gap-3 mb-4">
                        <div class="rounded-circle bg-primary-subtle text-primary p-3">
                            <i class="bi bi-person-fill fs-2"></i>
                        </div>

                        <div>
                            <h5 class="fw-bold mb-1">Dados da conta</h5>
                            <span class="text-muted small">
                                Informações do usuário conectado
                            </span>
                        </div>
                    </div>

                    <div class="mb-3">
                        <small class="text-muted">Login</small>
                        <div class="fw-semibold">
                            ${this.usuario?.login}
                        </div>
                    </div>

                    <hr />

                    <div>
                        <small class="text-muted">Tipo de perfil</small>
                        <div class="mt-1">
                            <g:each in="${this.usuario?.authorities}" var="papel">
                                <g:if test="${papel.authority == 'ROLE_ALUNO'}">
                                    <span class="badge bg-success">Aluno</span>
                                </g:if>
                                <g:elseif test="${papel.authority == 'ROLE_PROFESSOR'}">
                                    <span class="badge bg-primary">Professor</span>
                                </g:elseif>
                            </g:each>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <div class="col-lg-5">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body p-4">

                    <h5 class="fw-bold mb-3">
                        <i class="bi bi-gear me-2"></i>Gerenciar conta
                    </h5>

                    <p class="text-muted small">
                        Escolha o que deseja fazer com sua conta.
                    </p>

                    <g:link
                        class="btn btn-outline-primary w-100 py-2 mb-3"
                        action="edit"
                        id="${this.usuario?.id}">
                        <i class="bi bi-pencil-square me-2"></i>
                        Editar meus dados
                    </g:link>

                    <div class="alert alert-light border mb-0">
                        <i class="bi bi-shield-lock me-2"></i>
                        <strong>Segurança</strong>
                        <p class="small text-muted mb-0 mt-1">
                            Você pode alterar sua senha na opção de edição dos dados.
                        </p>
                    </div>

                </div>
            </div>
        </div>

    </div>

    <div class="mt-4">
        <g:link controller="home" action="index"
                class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Voltar ao início
        </g:link>
    </div>

</div>

</body>
</html>

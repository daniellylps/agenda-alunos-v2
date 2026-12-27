
@{ model="agenda.alunos.Professor professor" }
<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Ficha do Professor | Agenda Alunos</title>
</head>
<body>

<div class="container-fluid py-4">

    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
        <div>
            <span class="text-primary fw-semibold small text-uppercase">
                Registro acadêmico
            </span>
            <h3 class="fw-bold text-dark mb-1">Ficha do professor</h3>
            <p class="text-muted mb-0">
                Informações pessoais e disciplinas vinculadas.
            </p>
        </div>

        <div class="d-flex gap-2">
            <g:link action="index" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left me-1"></i> Voltar
            </g:link>

            <g:link action="edit"
                    id="${this.professor?.id}"
                    class="btn btn-primary">
                <i class="bi bi-pencil me-1"></i> Editar
            </g:link>
        </div>
    </div>

    <div class="card border-0 shadow-sm mb-4">
        <div class="card-body p-4">
            <div class="d-flex align-items-center gap-3">
                <div class="rounded-circle bg-primary bg-opacity-10 p-3">
                    <i class="bi bi-person-workspace text-primary fs-2"></i>
                </div>

                <div>
                    <h4 class="fw-bold mb-1">
                        ${this.professor?.nome}
                    </h4>
                    <span class="text-muted">Professor cadastrado</span>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4">

        <div class="col-lg-6">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header bg-white py-3">
                    <h5 class="fw-bold mb-0">
                        <i class="bi bi-person-vcard text-primary me-2"></i>
                        Dados pessoais
                    </h5>
                </div>

                <div class="card-body">
                    <p>
                        <strong>Nome:</strong>
                        ${this.professor?.nome}
                    </p>

                    <p>
                        <strong>E-mail:</strong>
                        ${this.professor?.email}
                    </p>

                    <p>
                        <strong>CPF:</strong>
                        ${this.professor?.cpf}
                    </p>

                    <p class="mb-0">
                        <strong>Usuário vinculado:</strong>
                        ${this.professor?.usuario?.login ?: 'Não informado'}
                    </p>
                </div>
            </div>
        </div>

        <div class="col-lg-6">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header bg-white py-3">
                    <h5 class="fw-bold mb-0">
                        <i class="bi bi-journal-bookmark text-primary me-2"></i>
                        Disciplinas vinculadas
                    </h5>
                </div>

                <div class="card-body">
                    <h3 class="fw-bold text-primary">
                        ${this.professor?.disciplinas?.size() ?: 0}
                    </h3>

                    <p class="text-muted">
                        Disciplinas associadas ao professor.
                    </p>

                    <g:if test="${this.professor?.disciplinas}">
                        <ul class="list-group list-group-flush">
                            <g:each in="${this.professor.disciplinas}" var="disciplina">
                                <li class="list-group-item px-0">
                                    <i class="bi bi-book text-primary me-2"></i>
                                    ${disciplina.nome}
                                </li>
                            </g:each>
                        </ul>
                    </g:if>

                    <g:else>
                        <p class="text-muted mb-0">
                            Nenhuma disciplina vinculada.
                        </p>
                    </g:else>
                </div>
            </div>
        </div>

    </div>

</div>

</body>
</html>

<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Disciplinas | Agenda-Alunos</title>
</head>
<body>

<div class="container-fluid">

    <!-- CABEÇALHO -->
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">

        <div>
            <span class="text-success fw-semibold small text-uppercase">
                Gerenciamento acadêmico
            </span>

            <h2 class="fw-bold mt-1 mb-1">Disciplinas</h2>

            <p class="text-secondary mb-0">
                Consulte e gerencie as disciplinas cadastradas.
            </p>
        </div>

        <g:link action="create" class="btn btn-success px-4 py-2">
            <i class="bi bi-plus-lg me-2"></i>
            Nova disciplina
        </g:link>

    </div>

    <!-- MENSAGENS -->
    <g:if test="${flash.message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${flash.message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </g:if>

    <g:if test="${flash.error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${flash.error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </g:if>

    <!-- RESUMO -->
    <div class="row mb-4">

        <div class="col-md-6 col-xl-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body d-flex align-items-center gap-3 p-4">

                    <div class="rounded-3 bg-success bg-opacity-10 p-3">
                        <i class="bi bi-book-half text-success fs-3"></i>
                    </div>

                    <div>
                        <p class="text-secondary small mb-1">
                            Total de disciplinas
                        </p>
                        <h3 class="fw-bold mb-0">
                            ${disciplinaCount ?: 0}
                        </h3>
                    </div>

                </div>
            </div>
        </div>

    </div>

    <!-- LISTAGEM -->
    <div class="card border-0 shadow-sm">

        <div class="card-header bg-white border-0 px-4 pt-4 pb-3">

            <h5 class="fw-bold mb-1">Lista de disciplinas</h5>

            <p class="text-secondary small mb-0">
                Informações das disciplinas cadastradas no sistema.
            </p>

        </div>

        <div class="card-body px-4">

            <g:if test="${disciplinaList}">

                <div class="table-responsive">

                    <table class="table align-middle table-hover mb-0">

                        <thead>
                            <tr>
                                <th>DISCIPLINA</th>
                                <th>SÉRIE</th>
                                <th>CURSO</th>
                                <th class="text-end">AÇÕES</th>
                            </tr>
                        </thead>

                        <tbody>

                            <g:each in="${disciplinaList}" var="disciplina">

                                <tr>

                                    <td>
                                        <div class="d-flex align-items-center gap-2">

                                            <div class="rounded-3 bg-success bg-opacity-10 p-2">
                                                <i class="bi bi-book text-success"></i>
                                            </div>

                                            <span class="fw-semibold">
                                                <g:fieldValue bean="${disciplina}" field="nome"/>
                                            </span>

                                        </div>
                                    </td>

                                    <td>
                                        <span class="badge bg-light text-dark border">
                                            <g:fieldValue bean="${disciplina}" field="serie"/>
                                        </span>
                                    </td>

                                    <td>
                                        <span class="text-secondary">
                                            <g:fieldValue bean="${disciplina}" field="curso"/>
                                        </span>
                                    </td>

                                    <td class="text-end">

                                        <div class="d-inline-flex gap-2">

                                            <g:link action="show"
                                                    id="${disciplina.id}"
                                                    class="btn btn-sm btn-outline-success"
                                                    title="Visualizar">
                                                <i class="bi bi-eye"></i>
                                            </g:link>

                                            <g:link action="edit"
                                                    id="${disciplina.id}"
                                                    class="btn btn-sm btn-outline-primary"
                                                    title="Editar">
                                                <i class="bi bi-pencil"></i>
                                            </g:link>

                                        </div>

                                    </td>

                                </tr>

                            </g:each>

                        </tbody>

                    </table>

                </div>

            </g:if>

            <g:else>

                <div class="text-center py-5">

                    <i class="bi bi-journal-x text-secondary display-4"></i>

                    <h5 class="fw-semibold mt-3">
                        Nenhuma disciplina cadastrada
                    </h5>

                    <p class="text-secondary">
                        Comece adicionando uma nova disciplina ao sistema.
                    </p>

                    <g:link action="create" class="btn btn-success mt-2">
                        <i class="bi bi-plus-lg me-2"></i>
                        Cadastrar disciplina
                    </g:link>

                </div>

            </g:else>

        </div>

        <!-- PAGINAÇÃO -->
        <g:if test="${disciplinaCount > params.int('max', 10)}">

            <div class="card-footer bg-white border-0 px-4 py-3">

                <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">

                    <small class="text-secondary">
                        Total de ${disciplinaCount} disciplinas
                    </small>

                    <g:paginate
                        activeClass="active"
                        class="pagination mb-0"
                        total="${disciplinaCount ?: 0}"
                        max="${params.int('max', 10)}"
                    />

                </div>

            </div>

        </g:if>

    </div>

</div>

</body>
</html>

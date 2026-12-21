
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Painel do Professor | Agenda Alunos</title>
</head>

<body>
<div class="container-fluid py-4">

    <div class="mb-4">
        <h2 class="fw-bold">Bem-vindo(a), ${professor.nome}!</h2>
        <p class="text-muted">
            Este é seu espaço de acompanhamento acadêmico.
        </p>
    </div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-book fs-2 text-success"></i>
                    <h5 class="mt-3">Minhas Disciplinas</h5>
                    <p class="text-muted">Consulte e organize suas disciplinas.</p>
                    <g:link controller="disciplina" action="index" class="btn btn-outline-success">
                        Acessar
                    </g:link>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-journal-check fs-2 text-success"></i>
                    <h5 class="mt-3">Atividades</h5>
                    <p class="text-muted">Gerencie as atividades acadêmicas.</p>
                    <g:link controller="atividade" action="index" class="btn btn-outline-success">
                        Acessar
                    </g:link>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-people fs-2 text-success"></i>
                    <h5 class="mt-3">Alunos</h5>
                    <p class="text-muted">Consulte os alunos cadastrados.</p>
                    <g:link controller="aluno" action="index" class="btn btn-outline-success">
                        Acessar
                    </g:link>
                </div>
            </div>
        </div>

    </div>

    <div class="card shadow-sm mt-4">
        <div class="card-body">
            <h5 class="fw-bold">Meu perfil</h5>
            <p><strong>Nome:</strong> ${professor.nome}</p>
            <p><strong>E-mail:</strong> ${professor.email}</p>
            <p class="mb-0"><strong>CPF:</strong> ${professor.cpf}</p>
        </div>
    </div>

</div>
</body>
</html>

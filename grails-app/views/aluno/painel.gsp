
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta name="layout" content="main"/>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Painel do Aluno | Agenda Alunos</title>
</head>

<body>
<div class="container-fluid py-4">

    <div class="mb-4">
        <h2 class="fw-bold">Bem-vindo(a), ${aluno.nome}!</h2>
        <p class="text-muted">
            Este é seu espaço de organização acadêmica e pessoal.
        </p>
    </div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-calendar-week fs-2 text-success"></i>
                    <h5 class="mt-3">Minha Rotina</h5>
                    <p class="text-muted">Organize seus compromissos e horários.</p>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-journal-check fs-2 text-success"></i>
                    <h5 class="mt-3">Minhas Tarefas</h5>
                    <p class="text-muted">Acompanhe suas tarefas e atividades.</p>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-book fs-2 text-success"></i>
                    <h5 class="mt-3">Minhas Disciplinas</h5>
                    <p class="text-muted">Consulte suas disciplinas cadastradas.</p>
                </div>
            </div>
        </div>

    </div>

    <div class="card shadow-sm mt-4">
        <div class="card-body">
            <h5 class="fw-bold">Meu perfil</h5>
            <p><strong>Nome:</strong> ${aluno.nome}</p>
            <p><strong>Curso:</strong> ${aluno.curso}</p>
            <p><strong>Turma:</strong> ${aluno.turma}</p>
            <p class="mb-0"><strong>Matrícula:</strong> ${aluno.matricula}</p>
        </div>
    </div>

</div>
</body>
</html>

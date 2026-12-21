<!doctype html>
<html lang="pt-BR" class="no-js">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <title><g:layoutTitle default="Agenda Alunos"/></title>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    
    <!-- Bootstrap 5 CSS e Ícones -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    
    <!-- Estilos Customizados para App Moderno -->
    <style>
        body {
            background-color: #f4f6f9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar-brand {
            font-weight: 700;
            letter-spacing: 0.5px;
        }
        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .btn-primary {
            background-color: #4f46e5;
            border-color: #4f46e5;
            border-radius: 8px;
            font-weight: 500;
        }
        .btn-primary:hover {
            background-color: #4338ca;
            border-color: #4338ca;
        }
        .form-control, .form-select {
            border-radius: 8px;
            padding: 0.6rem 0.75rem;
            border: 1px solid #d1d5db;
        }
        .form-control:focus, .form-select:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 0.25rem rgba(79, 70, 229, 0.25);
        }
        .table {
            background: white;
            border-radius: 8px;
            overflow: hidden;
        }
        .table thead {
            background-color: #f8fafc;
            color: #475569;
            font-weight: 600;
        }
    </style>

    <g:layoutHead/>
</head>
<body>

    <!-- Menu Superior (Navbar) -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm mb-4">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center gap-2" href="${createLink(uri: '/')}">
                <i class="bi bi-journal-check text-primary"></i>
                <span>Agenda Alunos</span>
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="${createLink(controller: 'usuario')}"><i class="bi bi-people me-1"></i> Usuários</a></li>
                    <li class="nav-item"><a class="nav-link" href="${createLink(controller: 'aluno')}"><i class="bi bi-person-badge me-1"></i> Alunos</a></li>
                    <li class="nav-item"><a class="nav-link" href="${createLink(controller: 'professor')}"><i class="bi bi-person-workspace me-1"></i> Professores</a></li>
                    <li class="nav-item"><a class="nav-link" href="${createLink(controller: 'disciplina')}"><i class="bi bi-book me-1"></i> Disciplinas</a></li>
                    <li class="nav-item"><a class="nav-link" href="${createLink(controller: 'atividade')}"><i class="bi bi-calendar-event me-1"></i> Atividades</a></li>
                    <li class="nav-item"><a class="nav-link" href="${createLink(controller: 'tarefa')}"><i class="bi bi-check2-square me-1"></i> Tarefas</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Conteúdo Principal -->
    <div class="container py-2">
        <g:layoutBody/>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
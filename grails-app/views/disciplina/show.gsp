@{ model="agenda.alunos.Disciplina disciplina" }
<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main" />
    <title>Detalhes da disciplina | Agenda Alunos</title>
    <style>
        .disciplina-page{max-width:950px;margin:0 auto;padding-top:28px;padding-bottom:40px}
        .disciplina-card{background:#fff;border:1px solid #e3eae5;border-radius:16px;padding:28px;box-shadow:0 5px 18px rgba(22,61,50,.05)}
        .disciplina-heading h1{color:#163d32;font-size:28px;font-weight:700;margin:0 0 7px}
        .disciplina-heading p{color:#718078;margin:0}
        .disciplina-field{padding:15px 0;border-bottom:1px solid #edf1ee}
        .disciplina-field:last-child{border-bottom:0}
        .disciplina-field dt{font-size:11px;text-transform:uppercase;letter-spacing:.06em;color:#718078;margin-bottom:6px}
        .disciplina-field dd{font-size:16px;font-weight:600;color:#263b30;margin:0;overflow-wrap:anywhere}
        .disciplina-actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:24px;padding-top:20px;border-top:1px solid #edf1ee}
        .disciplina-actions .btn{border-radius:9px;padding:10px 17px;font-weight:600}
        .disciplina-primary{background:#21845b;border-color:#21845b;color:#fff}
        .disciplina-primary:hover{background:#163d32;border-color:#163d32;color:#fff}
    </style>
</head>
<body>
<div class="container disciplina-page">
    <g:link class="btn btn-light border mb-4" action="index"><i class="bi bi-arrow-left me-1"></i>Voltar para disciplinas</g:link>
    <div class="disciplina-heading mb-4"><span class="text-success small fw-semibold text-uppercase">Gerenciamento acadêmico</span><h1><i class="bi bi-book-half me-2"></i>Detalhes da disciplina</h1><p>Confira as informações cadastradas.</p></div>
    <g:flashMessages />
    <div class="disciplina-card">
        <h4 class="fw-bold text-dark mb-3"><g:fieldValue bean="${disciplina}" field="nome"/></h4>
        <dl class="row mb-0">
            <div class="col-12 disciplina-field"><dt>Nome da disciplina</dt><dd><g:fieldValue bean="${disciplina}" field="nome"/></dd></div>
            <div class="col-md-6 disciplina-field"><dt>Série</dt><dd><g:fieldValue bean="${disciplina}" field="serie"/></dd></div>
            <div class="col-md-6 disciplina-field"><dt>Curso</dt><dd><g:fieldValue bean="${disciplina}" field="curso"/></dd></div>
        </dl>
        <div class="disciplina-actions">
            <g:link class="btn disciplina-primary" action="edit" resource="${disciplina}"><i class="bi bi-pencil-square me-1"></i>Editar disciplina</g:link>
            <g:form resource="${disciplina}" controller="disciplina" method="DELETE" class="d-inline">
                <button class="btn btn-outline-danger" type="submit" onclick="return confirm('Tem certeza de que deseja excluir esta disciplina?');"><i class="bi bi-trash me-1"></i>Excluir</button>
            </g:form>
            <g:link class="btn btn-light border" action="index">Voltar</g:link>
        </div>
    </div>
</div>
</body>
</html>

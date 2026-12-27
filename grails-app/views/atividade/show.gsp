@{ model="agenda.alunos.Atividade atividade" }
<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main" />
    <title>Detalhes da atividade | Agenda Alunos</title>
    <style>
        .atividade-page{max-width:950px;margin:0 auto}
        .atividade-heading h1{color:#163d32;font-size:28px;font-weight:700;margin:12px 0 6px}
        .atividade-heading p{color:#718078}
        .atividade-detail-card{background:#fff;border:1px solid #e3eae5;border-radius:15px;padding:26px;box-shadow:0 5px 18px rgba(22,61,50,.05)}
        .atividade-detail-card dt{color:#718078;font-size:12px;text-transform:uppercase;letter-spacing:.4px;margin-bottom:5px}
        .atividade-detail-card dd{color:#26352d;font-weight:600;margin-bottom:20px;overflow-wrap:anywhere}
        .atividade-actions{display:flex;flex-wrap:wrap;gap:10px;margin-top:22px}
        .atividade-actions .btn{border-radius:9px;padding:10px 17px;font-weight:600}
        .atividade-primary{background:#21845b;border-color:#21845b;color:white}
        .atividade-primary:hover{background:#163d32;border-color:#163d32;color:white}
    </style>
</head>
<body>
<div class="container py-4 atividade-page">
    <g:link class="btn btn-light border" action="index"><i class="bi bi-arrow-left"></i> Voltar para atividades</g:link>
    <div class="atividade-heading mt-4">
        <h1><i class="bi bi-calendar-check"></i> Detalhes da atividade</h1>
        <p>Confira as informações cadastradas.</p>
    </div>
    <g:flashMessages />
    <div class="atividade-detail-card">
        <h4 class="mb-4">${fieldValue(bean: atividade, field: "titulo")}</h4>
        <dl class="row mb-0">
            <dt class="col-sm-3">Descrição</dt>
            <dd class="col-sm-9">${atividade.descricao ?: 'Não informada'}</dd>
            <dt class="col-sm-3">Disciplina</dt>
            <dd class="col-sm-9">${atividade.disciplina ?: 'Não informada'}</dd>
            <dt class="col-sm-3">Data</dt>
            <dd class="col-sm-9"><g:formatDate date="${atividade.data}" format="dd/MM/yyyy" /></dd>
            <dt class="col-sm-3">Horário</dt>
            <dd class="col-sm-9">${atividade.horaInicio ?: 'Não informado'}<g:if test="${atividade.horaFim}"> até ${atividade.horaFim}</g:if></dd>
            <dt class="col-sm-3">Categoria</dt>
            <dd class="col-sm-9">${atividade.categoria ?: 'Não informada'}</dd>
            <dt class="col-sm-3">Prioridade</dt>
            <dd class="col-sm-9">${atividade.prioridade ?: 'Não informada'}</dd>
            <dt class="col-sm-3">Status</dt>
            <dd class="col-sm-9">${atividade.status ?: 'Não informado'}</dd>
        </dl>
        <div class="atividade-actions">
            <g:link class="btn atividade-primary" action="edit" resource="${atividade}"><i class="bi bi-pencil-square"></i> Editar atividade</g:link>
            <g:form resource="${atividade}" controller="atividade" method="DELETE" class="d-inline">
                <button class="btn btn-outline-danger" type="submit" onclick="return confirm('Tem certeza de que deseja excluir esta atividade?');"><i class="bi bi-trash"></i> Excluir</button>
            </g:form>
            <g:link class="btn btn-light border" action="index">Voltar</g:link>
        </div>
    </div>
</div>
</body>
</html>

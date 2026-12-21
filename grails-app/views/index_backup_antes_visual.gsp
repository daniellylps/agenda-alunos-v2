
<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main" />
    <g:set var="entityName" value="${message(code: 'usuario.label', default: 'Usuario')}" />
    <title><g:message code="default.list.label" args="[entityName]" /></title>
</head>
<body>
<div id="content" role="main">
    <div class="container">
        <section class="row">
            <a href="#list-usuario" class="visually-hidden-focusable" tabindex="-1">
                <g:message code="default.link.skip.label" default="Skip to content&hellip;"/>
            </a>

            <nav class="navbar navbar-expand-lg bg-body-tertiary">
                <ul class="navbar-nav container-fluid">
                    <li class="nav-item">
                        <a class="nav-link btn" aria-label="Home" href="${createLink(uri: '/')}">
                            <i class="bi-house"></i>
                            <g:message code="default.home.label"/>
                        </a>
                    </li>
                    <li class="nav-item me-lg-auto">
                        <g:link class="nav-link btn" action="create">
                            <i class="bi-database-add"></i>
                            <g:message code="default.new.label" args="[entityName]" />
                        </g:link>
                    </li>
                </ul>
            </nav>
        </section>

        <section class="row">
            <div id="list-usuario" class="col-12 content scaffold-list" role="main">
                <h1>Usuario Listagem</h1>

                <g:flashMessages />

                <div class="table-responsive">
                    <table class="table table-striped table-sm">
                        <thead>
                            <tr>
                                <th>Login</th>
                                <th>Enabled</th>
                                <th>Account Expired</th>
                                <th>Account Locked</th>
                                <th>Password Expired</th>
                            </tr>
                        </thead>
                        <tbody>
                            <g:each in="${usuarioList}" var="usuario">
                                <tr>
                                    <td>
                                        <g:link action="show" id="${usuario.id}">
                                            ${usuario.login}
                                        </g:link>
                                    </td>
                                    <td>${usuario.enabled ? 'Sim' : 'Não'}</td>
                                    <td>${usuario.accountExpired ? 'Sim' : 'Não'}</td>
                                    <td>${usuario.accountLocked ? 'Sim' : 'Não'}</td>
                                    <td>${usuario.passwordExpired ? 'Sim' : 'Não'}</td>
                                </tr>
                            </g:each>
                        </tbody>
                    </table>
                </div>

                <g:if test="${usuarioCount > params.int('max')}">
                    <div class="btn-toolbar mb-3" role="toolbar">
                        <g:paginate activeClass="active" class="btn" total="${usuarioCount ?: 0}" />
                    </div>
                </g:if>
            </div>
        </section>
    </div>
</div>
</body>
</html>

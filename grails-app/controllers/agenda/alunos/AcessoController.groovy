package agenda.alunos

class AcessoController {

    def springSecurityService

    def index() {
        if (springSecurityService.isLoggedIn()) {
            def usuario = springSecurityService.currentUser
            def papeis = usuario.authorities*.authority

            if (papeis.contains('ROLE_ALUNO')) {
                redirect controller: 'aluno', action: 'painel'
                return
            }

            if (papeis.contains('ROLE_PROFESSOR')) {
                redirect controller: 'professor', action: 'painel'
                return
            }

            render status: 403, text: 'Sua conta não possui um perfil de acesso válido.'
            return
        }

        render view: '/acesso/perfil'
    }

    def opcoes() {
        String tipo = params.tipo?.toString()?.trim()?.toUpperCase()

        if (!(tipo in ['ALUNO', 'PROFESSOR'])) {
            flash.error = 'Selecione um perfil para continuar.'
            redirect action: 'index'
            return
        }

        render view: '/acesso/opcoes', model: [tipo: tipo]
    }
}

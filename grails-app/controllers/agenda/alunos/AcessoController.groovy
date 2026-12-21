
package agenda.alunos

class AcessoController {

    def springSecurityService

    def index() {
        if (springSecurityService.isLoggedIn()) {
            def usuario = springSecurityService.currentUser

            if (usuario.authorities*.authority.contains('ROLE_ALUNO')) {
                redirect controller: 'aluno', action: 'painel'
                return
            }

            if (usuario.authorities*.authority.contains('ROLE_PROFESSOR')) {
                redirect controller: 'professor', action: 'painel'
                return
            }
        }

        render view: '/acesso/perfil'
    }

    def opcoes() {
        String tipo = params.tipo?.toString()?.toUpperCase()

        if (!(tipo in ['ALUNO', 'PROFESSOR'])) {
            redirect action: 'index'
            return
        }

        render view: '/acesso/opcoes', model: [tipo: tipo]
    }
}

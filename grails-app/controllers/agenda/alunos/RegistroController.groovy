
package agenda.alunos

class RegistroController {

    RegistroService registroService

    def create() {
        [tipo: params.tipo]
    }

    def save() {

        String tipo = params.tipo?.toString()?.toUpperCase()
        String senha = params.senha?.toString()
        String confirmarSenha = params.confirmarSenha?.toString()

        // Verifica o perfil selecionado
        if (!(tipo in ['ALUNO', 'PROFESSOR'])) {
            flash.error = 'Selecione um perfil válido.'
            redirect controller: 'acesso', action: 'index'
            return
        }

        // Verifica se as senhas foram preenchidas
        if (!senha || !confirmarSenha) {
            flash.error = 'Preencha os campos de senha.'
            redirect action: 'create', params: [tipo: tipo]
            return
        }

        // Verifica se as senhas são iguais
        if (senha != confirmarSenha) {
            flash.error = 'As senhas não coincidem. Verifique e tente novamente.'
            redirect action: 'create', params: [tipo: tipo]
            return
        }

        try {

            // Realiza o cadastro conforme o perfil
            if (tipo == 'ALUNO') {
                registroService.registrarAluno(params)
            } else {
                registroService.registrarProfessor(params)
            }

            flash.message = 'Cadastro realizado com sucesso! Faça login para continuar.'

            redirect controller: 'login',
                     action: 'auth',
                     params: [tipo: tipo]

        } catch (Exception e) {

            log.error("ERRO AO REALIZAR CADASTRO: ", e)

            flash.error = 'Não foi possível realizar o cadastro. Verifique os dados informados.'

            redirect action: 'create', params: [tipo: tipo]
        }
    }
}

package agenda.alunos

class RegistroController {

    RegistroService registroService

    def create() {
        String tipo = params.tipo?.toString()?.trim()?.toUpperCase()
        if (!(tipo in ['ALUNO', 'PROFESSOR'])) {
            flash.error = 'Selecione se o cadastro será de aluno ou professor.'
            redirect controller: 'acesso', action: 'index'
            return
        }
        [tipo: tipo]
    }

    def save() {
        String tipo = params.tipo?.toString()?.trim()?.toUpperCase()
        String senha = params.senha?.toString()
        String confirmarSenha = params.confirmarSenha?.toString()

        if (!(tipo in ['ALUNO', 'PROFESSOR'])) {
            flash.error = 'Selecione um perfil válido.'
            redirect controller: 'acesso', action: 'index'
            return
        }

        if (!senha || senha.length() < 6) {
            flash.error = 'A senha deve ter pelo menos 6 caracteres.'
            redirect action: 'create', params: [tipo: tipo]
            return
        }

        if (!confirmarSenha || senha != confirmarSenha) {
            flash.error = 'As senhas não coincidem. Verifique e tente novamente.'
            redirect action: 'create', params: [tipo: tipo]
            return
        }

        try {
            if (tipo == 'ALUNO') {
                registroService.registrarAluno(params)
            } else {
                registroService.registrarProfessor(params)
            }

            flash.message = 'Cadastro realizado com sucesso! Faça login para continuar.'
            redirect controller: 'login', action: 'auth', params: [tipo: tipo]
        } catch (Exception e) {
            log.error('ERRO AO REALIZAR CADASTRO', e)
            flash.error = e instanceof IllegalArgumentException ? e.message :
                    'Não foi possível realizar o cadastro. Verifique se os dados já estão cadastrados.'
            redirect action: 'create', params: [tipo: tipo]
        }
    }
}

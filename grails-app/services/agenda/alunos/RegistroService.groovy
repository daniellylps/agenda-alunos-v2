
package agenda.alunos

import grails.gorm.transactions.Transactional

@Transactional
class RegistroService {

    def springSecurityService

    Usuario registrarAluno(Map dados) {

        Usuario usuario = criarUsuario(
            dados.login as String,
            dados.senha as String
        )

        Aluno aluno = new Aluno(
            nome: dados.nome?.toString()?.trim(),
            email: dados.email?.toString()?.trim(),
            matricula: dados.matricula?.toString()?.trim(),
            curso: dados.curso?.toString()?.trim(),
            turma: dados.turma?.toString()?.trim(),
            cpf: dados.cpf?.toString()?.trim(),
            usuario: usuario
        )

        aluno.save(failOnError: true)

        associarPapel(usuario, 'ROLE_ALUNO')

        return usuario
    }

    Usuario registrarProfessor(Map dados) {

        Usuario usuario = criarUsuario(
            dados.login as String,
            dados.senha as String
        )

        Professor professor = new Professor(
            nome: dados.nome?.toString()?.trim(),
            email: dados.email?.toString()?.trim(),
            cpf: dados.cpf?.toString()?.trim(),
            usuario: usuario
        )

        professor.save(failOnError: true)

        associarPapel(usuario, 'ROLE_PROFESSOR')

        return usuario
    }

    private Usuario criarUsuario(String login, String senha) {

        if (!login?.trim() || !senha?.trim()) {
            throw new IllegalArgumentException(
                'Login e senha são obrigatórios.'
            )
        }

        String loginLimpo = login.trim()

        if (Usuario.findByLogin(loginLimpo)) {
            throw new IllegalArgumentException(
                'Este login já está cadastrado.'
            )
        }

        Usuario usuario = new Usuario(
            login: loginLimpo,
            senha: springSecurityService.encodePassword(senha)
        )

        usuario.save(failOnError: true)

        return usuario
    }

    private void associarPapel(Usuario usuario, String autoridade) {

        Role papel = Role.findByAuthority(autoridade)

        if (!papel) {
            papel = new Role(authority: autoridade)
            papel.save(failOnError: true)
        }

        UsuarioRole associacao = new UsuarioRole(
            user: usuario,
            role: papel
        )

        associacao.save(failOnError: true)
    }
}

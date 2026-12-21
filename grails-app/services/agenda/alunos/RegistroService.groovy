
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
            nome: dados.nome,
            email: dados.email,
            matricula: dados.matricula,
            curso: dados.curso,
            turma: dados.turma,
            cpf: dados.cpf,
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
            nome: dados.nome,
            email: dados.email,
            cpf: dados.cpf,
            usuario: usuario
        )

        professor.save(failOnError: true)

        associarPapel(usuario, 'ROLE_PROFESSOR')

        return usuario
    }

    private Usuario criarUsuario(String login, String senha) {

        if (!login?.trim() || !senha) {
            throw new IllegalArgumentException('Login e senha são obrigatórios.')
        }

        Usuario usuario = new Usuario(
            login: login.trim(),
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

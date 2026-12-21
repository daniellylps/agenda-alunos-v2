
package agenda.alunos

class Usuario {

    String login
    String senha

    boolean enabled = true
    boolean accountExpired = false
    boolean accountLocked = false
    boolean passwordExpired = false

    static constraints = {
        login blank: false, unique: true
        senha blank: false
    }

    Set<Role> getAuthorities() {
        (UsuarioRole.findAllByUser(this) as List<UsuarioRole>)*.role as Set<Role>
    }

    String toString() {
        return login
    }
}

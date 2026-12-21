package agenda.alunos

class Role {

    String authority

    static constraints = {
        authority blank: false, unique: true
    }

    String toString() {
        return authority
    }
}
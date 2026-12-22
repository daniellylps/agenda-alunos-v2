
package agenda.alunos

class Professor {

    String nome
    String email
    String cpf

    static belongsTo = [usuario: Usuario]

    static hasMany = [
        disciplinas: Disciplina
    ]

    static constraints = {
        nome blank: false
        email email: true, blank: false
        cpf blank: false, unique: true
        usuario nullable: false, unique: true
    }

    String toString() {
        return nome
    }
}

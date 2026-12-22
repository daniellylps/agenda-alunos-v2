
package agenda.alunos

class Aluno {

    String nome
    String email
    String matricula
    String curso
    String turma
    String cpf

    static belongsTo = [usuario: Usuario]

    static hasMany = [
        disciplinas: Disciplina,
        tarefas: Tarefa
    ]

    static constraints = {
        nome blank: false
        email email: true, blank: false
        matricula blank: false, unique: true
        curso blank: false
        turma blank: false
        cpf blank: false, unique: true
        usuario nullable: false, unique: true
    }

    String toString() {
        return nome
    }
}

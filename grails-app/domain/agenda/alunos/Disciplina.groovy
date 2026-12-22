package agenda.alunos

class Disciplina {

    String nome
    String serie
    String curso

    static belongsTo = [professor: Professor, Aluno]
    static hasMany = [alunos: Aluno, atividades: Atividade]

    static constraints = {
        nome blank: false
        serie blank: false
        curso blank: false
        professor nullable: true
    }

    String toString() {
        return nome
    }
}
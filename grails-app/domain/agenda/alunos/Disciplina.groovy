package agenda.alunos

class Disciplina {

    String nome
    String serie
    String curso

    static hasMany = [professores: Professor, alunos: Aluno, atividades: Atividade]

    static constraints = {
        nome blank: false
        serie blank: false
        curso blank: false
    }
}
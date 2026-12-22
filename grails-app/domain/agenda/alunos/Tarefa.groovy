
package agenda.alunos

class Tarefa {

    String titulo
    String descricao
    String status
    Date dataInicio
    Date dataConclusao

    static belongsTo = [
        aluno: Aluno,
        atividade: Atividade
    ]

    static constraints = {
        titulo blank: false
        descricao nullable: true
        status inList: ["Pendente", "Em andamento", "Concluída"]
        dataInicio nullable: false
        dataConclusao nullable: true
        atividade nullable: true
    }
}

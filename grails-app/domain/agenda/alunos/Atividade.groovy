package agenda.alunos

class Atividade {

    String titulo
    String descricao
    Date data
    String categoria
    String horaInicio
    String horaFim
    String prioridade
    String status

    static belongsTo = [disciplina: Disciplina]
    static hasMany = [tarefas: Tarefa]

    static constraints = {
        titulo blank: false
        descricao nullable: true
        data nullable: false
        categoria nullable: true
        horaInicio nullable: true
        horaFim nullable: true
        prioridade inList: ["Baixa", "Média", "Alta"]
        status inList: ["Pendente", "Em andamento", "Concluída"]
    }
}
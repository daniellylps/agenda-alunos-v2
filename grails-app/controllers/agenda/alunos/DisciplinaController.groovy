package agenda.alunos

import grails.validation.ValidationException
import static org.springframework.http.HttpStatus.*

class DisciplinaController {

    DisciplinaService disciplinaService

    static allowedMethods = [save: "POST", update: "PUT", delete: "DELETE"]

    def index(Integer max) {
        params.max = Math.min(max ?: 10, 100)
        respond disciplinaService.list(params), model:[disciplinaCount: disciplinaService.count()]
    }

    def show(Serializable id) {
        respond disciplinaService.get(id)
    }

    def create() {
        respond new Disciplina(params)
    }

    def save(Disciplina disciplina) {
        if (disciplina == null) {
            notFound()
            return
        }

        // Vincula os alunos selecionados no cadastro
        def alunoIds = params.list('alunos')
        if (alunoIds) {
            alunoIds.each { id ->
                def aluno = Aluno.get(id)
                if (aluno) {
                    disciplina.addToAlunos(aluno)
                }
            }
        }

        // Vincula o professor selecionado
        def professorId = params.long('professor.id') ?: params.long('professor')
        if (professorId) {
            disciplina.professor = Professor.get(professorId)
        }

        try {
            disciplinaService.save(disciplina)
        } catch (ValidationException e) {
            respond disciplina.errors, view:'create'
            return
        }

        request.withFormat {
            form multipartForm {
                flash.message = message(code: 'default.created.message', args: [message(code: 'disciplina.label', default: 'Disciplina'), disciplina.id])
                redirect action: "show", id: disciplina.id, method: "GET"
            }
            '*' { respond disciplina, [status: CREATED] }
        }
    }

    def edit(Serializable id) {
        respond disciplinaService.get(id)
    }

    def update(Disciplina disciplina) {
        if (disciplina == null) {
            notFound()
            return
        }

        // Limpa os vínculos antigos e salva os alunos selecionados
        disciplina.alunos?.clear()
        def alunoIds = params.list('alunos')
        alunoIds.each { id ->
            def aluno = Aluno.get(id)
            if (aluno) {
                disciplina.addToAlunos(aluno)
            }
        }

        // Vincula o professor selecionado
        def professorId = params.long('professor.id') ?: params.long('professor')
        if (professorId) {
            disciplina.professor = Professor.get(professorId)
        }

        try {
            disciplinaService.save(disciplina)
        } catch (ValidationException e) {
            respond disciplina.errors, view:'edit'
            return
        }

        request.withFormat {
            form multipartForm {
                flash.message = message(code: 'default.updated.message', args: [message(code: 'disciplina.label', default: 'Disciplina'), disciplina.id])
                redirect action: "show", id: disciplina.id, method: "GET"
            }
            '*'{ respond disciplina, [status: OK] }
        }
    }

    def delete(Serializable id) {
        if (id == null) {
            notFound()
            return
        }

        disciplinaService.delete(id)

        request.withFormat {
            form multipartForm {
                flash.message = message(code: 'default.deleted.message', args: [message(code: 'disciplina.label', default: 'Disciplina'), id])
                redirect action:"index", method:"GET"
            }
            '*'{ render status: NO_CONTENT }
        }
    }

    protected void notFound() {
        request.withFormat {
            form multipartForm {
                flash.message = message(code: 'default.not.found.message', args: [message(code: 'disciplina.label', default: 'Disciplina'), params.id])
                redirect action: "index", method: "GET"
            }
            '*'{ render status: NOT_FOUND }
        }
    }
}

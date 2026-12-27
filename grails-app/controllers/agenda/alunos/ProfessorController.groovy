package agenda.alunos

import grails.validation.ValidationException
import static org.springframework.http.HttpStatus.*

class ProfessorController {

    ProfessorService professorService
    def springSecurityService

    static allowedMethods = [save: "POST", update: "PUT", delete: "DELETE"]

    def index(Integer max) {
        params.max = Math.min(max ?: 10, 100)
        respond professorService.list(params), model:[professorCount: professorService.count()]
    }

    def painel() {
        def usuario = springSecurityService.currentUser
        def professor = Professor.findByUsuario(usuario)

        if (!professor) {
            flash.message = "Perfil de professor não encontrado."
            redirect(uri: '/')
            return
        }

        // Busca direta pelo professor no banco
        def disciplinas = Disciplina.findAllByProfessor(professor, [sort: 'nome', order: 'asc'])
        def atividades = disciplinas ? Atividade.findAllByDisciplinaInList(disciplinas, [sort: 'data', order: 'asc']) : []
        def alunos = disciplinas ? disciplinas.collectMany { it.alunos ?: [] }.unique { it.id } : []

        // Debug no terminal para conferir os IDs e quantidades
        println "=== PAINEL PROFESSOR ==="
        println "Usuario: ${usuario?.id} | Professor: ${professor?.id} - ${professor?.nome}"
        println "Disciplinas: ${disciplinas?.size()} | Atividades: ${atividades?.size()} | Alunos: ${alunos?.size()}"

        render(view: 'painel', model: [
            professor: professor,
            disciplinas: disciplinas,
            atividades: atividades,
            alunos: alunos
        ])
    }

    def show(Serializable id) {
        respond professorService.get(id)
    }

    def create() {
        respond new Professor(params)
    }

    def save(Professor professor) {
        if (professor == null) {
            notFound()
            return
        }

        try {
            professorService.save(professor)
        } catch (ValidationException e) {
            respond professor.errors, view:'create'
            return
        }

        request.withFormat {
            form multipartForm {
                flash.message = message(code: 'default.created.message', args: [message(code: 'professor.label', default: 'Professor'), professor.id])
                redirect action: "show", id: professor.id, method: "GET"
            }
            '*' { respond professor, [status: CREATED] }
        }
    }

    def edit(Serializable id) {
        respond professorService.get(id)
    }

    def update(Professor professor) {
        if (professor == null) {
            notFound()
            return
        }

        try {
            professorService.save(professor)
        } catch (ValidationException e) {
            respond professor.errors, view:'edit'
            return
        }

        request.withFormat {
            form multipartForm {
                flash.message = message(code: 'default.updated.message', args: [message(code: 'professor.label', default: 'Professor'), professor.id])
                redirect action: "show", id: professor.id, method: "GET"
            }
            '*'{ respond professor, [status: OK] }
        }
    }

    def delete(Serializable id) {
        if (id == null) {
            notFound()
            return
        }

        professorService.delete(id)

        request.withFormat {
            form multipartForm {
                flash.message = message(code: 'default.deleted.message', args: [message(code: 'professor.label', default: 'Professor'), id])
                redirect action:"index", method:"GET"
            }
            '*'{ render status: NO_CONTENT }
        }
    }

    protected void notFound() {
        request.withFormat {
            form multipartForm {
                flash.message = message(code: 'default.not.found.message', args: [message(code: 'professor.label', default: 'Professor'), params.id])
                redirect action: "index", method: "GET"
            }
            '*'{ render status: NOT_FOUND }
        }
    }
}
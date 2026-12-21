
package agenda.alunos

import grails.validation.ValidationException
import static org.springframework.http.HttpStatus.*

class UsuarioController {

    UsuarioService usuarioService
    def springSecurityService

    static allowedMethods = [update: "PUT"]

    def index() {
        Usuario usuario = usuarioAtual()

        redirect action: "edit", id: usuario.id
    }

    def show(Serializable id) {
        Usuario usuario = usuarioAtual()

        if (!usuario || id?.toString() != usuario.id?.toString()) {
            render status: FORBIDDEN, text: "Acesso não permitido."
            return
        }

        respond usuario
    }

    def create() {
        render status: FORBIDDEN, text: "Utilize a página de cadastro."
    }

    def save() {
        render status: FORBIDDEN, text: "Utilize a página de cadastro."
    }

    def edit(Serializable id) {
        Usuario usuario = usuarioAtual()

        if (!usuario || id?.toString() != usuario.id?.toString()) {
            render status: FORBIDDEN, text: "Acesso não permitido."
            return
        }

        respond usuario
    }

    def update(Serializable id) {
        Usuario usuario = usuarioAtual()

        if (!usuario || id?.toString() != usuario.id?.toString()) {
            render status: FORBIDDEN, text: "Acesso não permitido."
            return
        }

        usuario.login = params.login?.trim()

        if (params.senha?.trim()) {
            usuario.senha = springSecurityService.encodePassword(params.senha)
        }

        try {
            usuarioService.save(usuario)
        } catch (ValidationException e) {
            respond usuario.errors, view: 'edit', model: [usuario: usuario], status: UNPROCESSABLE_ENTITY
            return
        }

        request.withFormat {
            form multipartForm {
                flash.message = "Sua conta foi atualizada com sucesso."
                redirect action: "edit", id: usuario.id, method: "GET"
            }
            '*' {
                respond usuario, [status: OK]
            }
        }
    }

    def delete(Serializable id) {
        render status: FORBIDDEN, text: "A exclusão de contas não está disponível."
    }

    private Usuario usuarioAtual() {
        springSecurityService.currentUser as Usuario
    }
}

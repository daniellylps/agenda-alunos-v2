package agenda.alunos

class UrlMappings {
    static mappings = {
       "/"(controller: "login", action: "auth")
        "/$controller/$action?/$id?"()
        "500"(view: '/error')
        "404"(view: '/notFound')
    }
}
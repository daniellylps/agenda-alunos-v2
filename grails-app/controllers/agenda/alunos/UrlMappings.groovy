package agenda.alunos

class UrlMappings {
    static mappings = {
        "/"(controller: "acesso", action: "index")
        "/$controller/$action?/$id?"()
        "500"(view: '/error')
        "404"(view: '/notFound')
    }
}

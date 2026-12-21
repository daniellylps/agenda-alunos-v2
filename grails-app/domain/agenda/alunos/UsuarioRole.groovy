
package agenda.alunos

import grails.gorm.DetachedCriteria
import org.codehaus.groovy.util.HashCodeHelper
import grails.compiler.GrailsCompileStatic
import groovy.transform.ToString

@GrailsCompileStatic
@ToString(cache=true, includeNames=true, includePackage=false)
class UsuarioRole implements Serializable {

    private static final long serialVersionUID = 1

    Usuario user
    Role role

    @Override
    boolean equals(Object other) {
        if (other instanceof UsuarioRole) {
            return other.userId == user?.id && other.roleId == role?.id
        }
        return false
    }

    @Override
    int hashCode() {
        int hashCode = HashCodeHelper.initHash()

        if (user) {
            hashCode = HashCodeHelper.updateHash(hashCode, user.id)
        }

        if (role) {
            hashCode = HashCodeHelper.updateHash(hashCode, role.id)
        }

        return hashCode
    }

    static UsuarioRole get(long userId, long roleId) {
        return criteriaFor(userId, roleId).get() as UsuarioRole
    }

    static boolean exists(long userId, long roleId) {
        return criteriaFor(userId, roleId).count() > 0
    }

    private static DetachedCriteria criteriaFor(long userId, long roleId) {
        UsuarioRole.where {
            user == Usuario.load(userId) &&
            role == Role.load(roleId)
        }
    }

    static UsuarioRole create(Usuario user, Role role, boolean flush = false) {
        def instance = new UsuarioRole(user: user, role: role)
        instance.save(flush: flush)
        return instance
    }

    static boolean remove(Usuario user, Role role) {
        if (user != null && role != null) {
            return criteriaFor(user.id, role.id).deleteAll() > 0
        }

        return false
    }

    static mapping = {
        id composite: ['user', 'role']
        version false
    }
}

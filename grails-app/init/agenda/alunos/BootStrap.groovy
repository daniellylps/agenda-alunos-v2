package agenda.alunos

import groovy.sql.Sql
import javax.sql.DataSource

class BootStrap {

    DataSource dataSource

    def init = {

        Sql sql = new Sql(dataSource)

        try {
            sql.withTransaction {
                sql.executeUpdate(
                    'UPDATE usuario SET enabled = TRUE WHERE enabled IS NULL'
                )

                sql.executeUpdate(
                    'UPDATE usuario SET account_expired = FALSE WHERE account_expired IS NULL'
                )

                sql.executeUpdate(
                    'UPDATE usuario SET account_locked = FALSE WHERE account_locked IS NULL'
                )

                sql.executeUpdate(
                    'UPDATE usuario SET password_expired = FALSE WHERE password_expired IS NULL'
                )
            }
        } finally {
            sql.close()
        }
    }

    def destroy = {
    }
}
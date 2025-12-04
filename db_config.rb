# db_config.rb
require 'sequel'
require 'pg' # Adaptador para PostgreSQL

# ==========================================================
# 1. CONEXIÓN A LA BASE DE DATOS
# ==========================================================


DB = Sequel.connect('postgres://postgres:143727@localhost/ruby_api')

# ==========================================================
# 2. DEFINICIÓN DEL MODELO
# ==========================================================


class User < Sequel::Model(:users)
    # Aquí puedes añadir validaciones, relaciones, o métodos específicos
end



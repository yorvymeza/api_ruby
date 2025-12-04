# create_table.rb
require 'sequel'

# Configuración de la Conexión (¡Asegúrate que estas credenciales sean correctas!)
# SINTAXIS: 'postgres://USUARIO:CONTRASEÑA@HOST/NOMBRE_DE_LA_DB'
DB = Sequel.connect('postgres://postgres:143727@localhost/ruby_api')




# Lógica de la Migración: Crea la tabla 'users'
DB.create_table? :users do
    primary_key :id     
    String :name, null: false 
    String :email, unique: true 
    Integer :posts, default: 0 
end

puts "🎉 La tabla 'users' ha sido creada (o ya existía) en la base de datos."
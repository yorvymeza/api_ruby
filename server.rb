# server.rb
require 'sinatra'
require 'json'

# db_config.rb
require_relative 'db_config' 

# ==========================================================
# CONFIGURACIÓN DE SINATRA
# ==========================================================
# Configura Content-Type: application/json para todas las rutas que comiencen con /users
before '/users*' do
  content_type :json
end

# ==========================================================
# 1. RUTA PRINCIPAL (HTML)
# ==========================================================
# Esto nos va permitir es mostrar un index principal de nuestra pagina
get '/' do
    content_type :html
    File.read('public/index.html')
end 


# ==========================================================
# 2. ENDPOINT: GET /users (Listar todos los usuarios - READ)
# ==========================================================
get '/users' do
  User.all.map { |user| user.values }.to_json
end                                                                                                                      

# ==========================================================
# 3. ENDPOINT: GET /users/:id (Buscar un usuario específico - READ)
# ==========================================================
get '/users/:id' do
  # Consulta a la DB: SELECT * FROM users WHERE id = :id
  user = User[params[:id].to_i] 
  
  if user
    # Se usa .values para convertir el único objeto encontrado a Hash
    user.values.to_json
  else
    status 404
    { error: "Usuario con ID #{params[:id]} no encontrado." }.to_json
  end
end

# ==========================================================
# 4. ENDPOINT: POST /users (Crear un nuevo usuario - CREATE)
# ==========================================================
post '/users' do
  # 1. Leer y parsear el cuerpo de la petición (JSON)
  request.body.rewind # Asegura que la lectura comience desde el principio
  data = JSON.parse(request.body.read)
  
  begin
    new_user = User.create(
      name: data['name'],
      email: data['email'],
      posts: data['posts'] ||
    )
    

    status 201
    # Se usa .values para que la respuesta JSON muestre los datos y no el objeto Ruby
    new_user.values.to_json
    
  rescue Sequel::ValidationFailed => e
    # 4. Manejar errores de validación de la DB (ej: email duplicado)
    status 400 # Código HTTP 400 Bad Request
    { error: "Error de validación: #{e.message}" }.to_json
  end
end
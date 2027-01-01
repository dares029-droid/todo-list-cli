require 'json'



#LÓGICA DE NEGOICIOS


def normalize_task(task)  #convertir a minúscula
  task.strip.downcase
end

def add_task(new_task, arr)
  new_task = normalize_task(new_task)

  if arr.include?(new_task)
    puts "La tarea ya existe ..operación cancelada"
    return arr
  end

  unless new_task.length >= 3  
    puts "La tarea debe tener al menos 3 caracteoption"
    return arr   
  end

  arr + [new_task ]
end

def delete_task(task_to_delete,arr)
  task_to_delete = normalize_task(task_to_delete)

  unless arr.include?(task_to_delete)
    puts "No existe la tarea"
    return arr
  end

  arr.reject do |t| t.downcase == task_to_delete end
end

def edit_task(current_task, new_task, arr)

  current_task = normalize_task(current_task)
  new_task = normalize_task(new_task)

  unless arr.include?(current_task)
    puts "La tarea que quieres editar no existe"
    return arr
  end

  if current_task == new_task
  puts "No has realizado ningún cambio"
  return arr
  end

  if arr.include?(new_task)
    puts "El nuevo valor que quieres asignar ya existe en otra tarea"
    return arr
  end

  unless new_task.length >= 3
    puts "El nuevo valor debe tener mínimo 3 caracteres"
    return arr
  end

  arr.map do |t|
    t.downcase == current_task ? new_task : t
  end
end




# PERSISTENCIA


def save_data(data, file = 'data.json')
  File.write(file, JSON.pretty_generate(data))
end

def load_data(file = 'data.json')
  if File.exist?(file)
    JSON.parse(File.read(file))
  else
    []
  end
end




# RENDERIZADO


def show_tasks(arr)
  if arr.empty?
    puts "No hay tareas registradas aún"
    return
  end

  puts "Total de tareas: #{arr.length}"
  puts "-" * 32

  arr.each_with_index do |t, index|
    puts "#{index + 1}. #{t.capitalize}"
  end

  puts "=" * 32
end

def show_title
  system("clear") || system("cls")  #limpiar la pantalla

  puts "=" * 40
  puts "           TASK MANAGER"
  puts "       GESTOR DE TAREAS"
  puts "=" * 40
end

def show_menu
  puts "\n============== MENÚ =============="
  puts "[1] Ver tareas"
  puts "[2] Agregar tarea"
  puts "[3] Eliminar tarea"
  puts "[4] Editar tarea"
  puts "[5] Salir"
  puts "=================================="
end




#EJECUCIÓN


tasks = load_data

show_title()
show_menu()

loop do
  print "Elige una operación: "
  option = gets.chomp.strip

  case option
    when "1"
      show_tasks(tasks)
    when "2"
      print "Nombre de la nueva tarea: "
      new_task = gets.chomp.strip

      tasks = add_task(new_task, tasks)
      save_data(tasks)
    when "3"
      print "¿Qué tarea eliminarás? "
      task_to_delete = gets.chomp.strip

      tasks = delete_task(task_to_delete, tasks)
      save_data(tasks)
    when "4"
      print "¿Qué tarea editarás? "
      current_task = gets.chomp.strip
      print "Nuevo valor: "
      new_task = gets.chomp.strip

      tasks = edit_task(current_task, new_task, tasks)
      save_data(tasks)
    when "5"
      puts "Adios"
      break
    else 
      puts "Opción inválida"
  end 
end

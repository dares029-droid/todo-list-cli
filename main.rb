
tasks = ["ir donde mi papá","programar","jugar","fumar"]



#LÓGICA DE NEGOICIOS



def add_task(new_task, arr)
  if new_task.length > 3
      arr.push(new_task)
  else
    puts "Valor inválido"
  end
end

def delette_task(clear_task,arr)
  is_task = arr.any? do |t|
    t == clear_task
  end

  if is_task
    arr.filter do |t| t != clear_task end
  else
    puts "No existe la tarea"
    arr
  end
end

def edit_task(old_task, new_task, arr)
  is_task = arr.any? do |t|
    t == old_task
  end

  if !is_task
        puts "La tarea que quieres editar no existe"
  elsif new_task.length < 3
        puts "El nuevo valor debe tener al menos 3 caracteres"
  else
    arr.map do |t|
      t == old_task ? new_task : t
    end
  end 
end



# RENDERIZADO

def show_tasks(arr)
  arr.each do |t| puts t end
end

def show_title
  puts "Lista de tareas"
end

def show_menu
  puts "==========================="
  puts "1.Ver tareas"
  puts "2.Agregar tarea"
  puts "3.Eliminar tarea"
  puts "4.Editar tarea"
  puts "5.Salir"
  puts "==========================="
end



#EJECUCIÓN



show_title()
show_menu()

loop do

  print "Elige una operación: "
  res = gets.chomp

case res
  when "1"
    show_tasks(tasks)
  when "2"
    print "Nombre de la nueva tarea: "
    new_t = gets.chomp
    add_task(new_t, tasks)
  when "3"
    print "¿Qué tarea eliminarás? "
    clear_t = gets.chomp
    tasks = delette_task(clear_t, tasks)
  when "4"
    print "¿Qué tarea editarás? "
    old_t = gets.chomp
    print "Nuevo valor: "
    new_t = gets.chomp
    tasks = edit_task(old_t, new_t, tasks)
  when "5"
    puts "Adios"
    break
  else 
    puts "Opción inválida"
end 
end

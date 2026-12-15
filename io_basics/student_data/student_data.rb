require 'json'

def load_student_data
  if File.exist?('students.json')
    File.open('students.json', 'r') do |file|
      JSON.parse(file.read)
    end
  else
    []
  end
end

def add_student(id, name, cgpa)
  students = load_student_data

  student = {
    student_id: id,
    student_name: name,
    student_cgpa: cgpa
  }

  students.push(student)

  File.open('students.json', 'w') do |file|
    file.write(JSON.pretty_generate(students))
  end
end

def display_students
  students = load_student_data

  if students.empty?
    puts 'No student data available'
    return
  end

  students.each do |student|
    puts "Student ID: #{student['student_id']}\nName: #{student['student_name']}\nCGPA: #{student['student_cgpa']}\n"
  end
end

def search_student(id)
  students = load_student_data

  student_details_exists = students.find do |student|
    student['student_id'] == id
  end

  if student_details_exists
    puts 'Match found'
    puts "Name: #{student_details_exists['student_name']}\nCGPA: #{student_details_exists['student_cgpa']}"
  else
    puts 'ID not found'
  end
end

def delete_student_details(id)
  students = load_student_data

  deleted = false

  students.each_with_index do |student, index|
    next unless student['student_id'] == id

    students.delete_at(index)
    deleted = true
    puts "#{student['student_name']}'s Data deleted"
    File.open('students.json', 'w') do |file|
      file.write(JSON.pretty_generate(students))
    end
  end

  puts 'Student not found' unless deleted
end

data_manipulation = true

while data_manipulation
  puts "Choose action:\n1 for adding student\n2 for display all students\n3 for searching a student\n4 for deleting student details\ne to exit"
  choice = gets.chomp

  case choice
  when '1'
    puts 'Enter student id'
    id = gets.chomp
    puts 'Enter name'
    name = gets.chomp
    puts 'Enter CGPA'
    cgpa = gets.chomp.to_f
    add_student(id, name, cgpa)
  when '2'
    display_students
  when '3'
    puts 'Enter ID'
    search_id = gets.chomp
    search_student(search_id)
  when '4'
    puts 'Enter ID'
    delete_id = gets.chomp
    delete_student_details(delete_id)

  when 'e'
    data_manipulation = false
  end

end

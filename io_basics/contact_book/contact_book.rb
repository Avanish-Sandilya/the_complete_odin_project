require "json"

def load_contacts
  if File.exist?("contacts.json")
    File.open("contacts.json","r") do |file|
      JSON.parse(File.read(file))
    end
  else
    []
  end
end



def add_contact(name,number)
 contacts = load_contacts
  user = {
    contact_name: name,
    contact_number: number
  }
  contacts.push(user)
  File.open("contacts.json","w") do |file|
    file.write(JSON.pretty_generate(contacts))
  end

end

def display_contacts
  contacts=load_contacts
  if contacts.empty?
    puts "No contacts available"
    return
  end

  contacts.each {|contact| puts "Name: #{contact["contact_name"]}, Contact: #{contact["contact_number"]}"}

end

def search_contact(name)
  contacts=load_contacts
  found = false

  contacts.each do |contact|
    if contact["contact_name"].downcase == name.downcase
      puts "Match found\nName: #{name}\nNumber: #{contact["contact_number"]}"
      found = true
      break
    end
  end
  puts "Contact not found" unless found
end

def delete_contact(name)
  contacts = load_contacts
  deleted=false
  contacts.each_with_index do |contact,index|
    if name.downcase==contact["contact_name"].downcase
      contacts.delete_at(index)
      deleted=true
      puts "#{name}'s contact deleted"
      File.open("contacts.json","w") do |file|
       file.write(JSON.pretty_generate(contacts))
      end
      break
    end
  end
  puts "Contact not found" unless deleted
end

delete_contact("Soham")
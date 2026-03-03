Tagging.destroy_all
Task.destroy_all
Project.destroy_all

perso = Tag.find_or_create_by!(name: "Perso")
pro = Tag.find_or_create_by!(name: "Pro")
website = Tag.find_or_create_by!(name: "Site Web")

project = Project.find_or_create_by!(name: "Refonte du site")
project.tags = [ pro, website ]

demenagement = Project.find_or_create_by!(name: "Déménagement")
demenagement.tags = [ perso ]

Task.create!(title: "Faire les courses", status: :todo, priority: :low, due_on: 3.days.from_now, tags: [ perso ])
Task.create!(title: "Préparer la réunion", status: :in_progress, priority: :high, due_on: Date.tomorrow, tags: [ pro ])
Task.create!(title: "Répondre aux emails", status: :done, priority: :medium, due_on: Date.yesterday, tags: [ pro ])
Task.create!(title: "Corriger le bug #42", status: :todo, priority: :high, due_on: Date.yesterday, project: project, tags: [ pro, website ])
Task.create!(title: "Mettre à jour la doc", status: :in_progress, priority: :low, due_on: 1.week.from_now, project: project, tags: [ pro, website ])
Task.create!(title: "Déployer en production", status: :todo, priority: :high, due_on: Date.current, project: project, tags: [ pro, website ])
Task.create!(title: "Ranger le bureau", status: :done, priority: :low, tags: [ perso ])
Task.create!(title: "Appeler le client", status: :todo, priority: :medium, tags: [ pro ])
Task.create!(title: "Trouver un carton", status: :todo, priority: :low, project: demenagement, tags: [ perso ])

puts "#{Task.count} tâches créées"
puts "#{Project.count} projets créés"
puts "#{Tag.count} tags créés"

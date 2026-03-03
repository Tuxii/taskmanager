Task.destroy_all

project = Project.find_or_create_by!(name: "Refonte du site")
Task.create!(title: "Faire les courses", status: :todo, priority: :low, due_on: 3.days.from_now)
Task.create!(title: "Préparer la réunion", status: :in_progress, priority: :high, due_on: Date.tomorrow)
Task.create!(title: "Répondre aux emails", status: :done, priority: :medium, due_on: Date.yesterday)
Task.create!(title: "Corriger le bug #42", status: :todo, priority: :high, due_on: Date.yesterday, project: project)
Task.create!(title: "Mettre à jour la doc", status: :in_progress, priority: :low, due_on: 1.week.from_now, project: project)
Task.create!(title: "Déployer en production", status: :todo, priority: :high, due_on: Date.current, project: project)
Task.create!(title: "Ranger le bureau", status: :done, priority: :low)
Task.create!(title: "Appeler le client", status: :todo, priority: :medium, due_on: 2.days.ago)


puts "#{Task.count} tâches créées"

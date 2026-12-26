# Command-line demo for ARA 4366 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4366"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4366.summary(lang)
puts Ara4366.privacy_note(lang)
puts
puts "== Ideas =="
Ara4366::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4366.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4366.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4366.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4366::Task.new("venue", true), Ara4366::Task.new("cake")]
guests = [Ara4366::Guest.new("Ana", 1, true), Ara4366::Guest.new("Bob", 1)]
moments = [Ara4366::Moment.new("19:00", "arrival"), Ara4366::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4366.tasks_done(tasks)}/#{tasks.size} (#{Ara4366.progress(Ara4366.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4366.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4366.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4366.budget_share(195.5, guests.size)}"
puts Ara4366.retrospective(moments, lang)
puts Ara4366.welcome("Allyson", lang)

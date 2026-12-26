# Command-line demo for ARA 4454 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4454"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4454.summary(lang)
puts Ara4454.privacy_note(lang)
puts
puts "== Ideas =="
Ara4454::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4454.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4454.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4454.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4454::Task.new("venue", true), Ara4454::Task.new("cake")]
guests = [Ara4454::Guest.new("Ana", 1, true), Ara4454::Guest.new("Bob", 1)]
moments = [Ara4454::Moment.new("19:00", "arrival"), Ara4454::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4454.tasks_done(tasks)}/#{tasks.size} (#{Ara4454.progress(Ara4454.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4454.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4454.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4454.budget_share(195.5, guests.size)}"
puts Ara4454.retrospective(moments, lang)
puts Ara4454.welcome("Allyson", lang)

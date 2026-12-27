# Command-line demo for ARA 5233 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5233"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5233.summary(lang)
puts Ara5233.privacy_note(lang)
puts
puts "== Ideas =="
Ara5233::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5233.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5233.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5233.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5233::Task.new("venue", true), Ara5233::Task.new("cake")]
guests = [Ara5233::Guest.new("Ana", 1, true), Ara5233::Guest.new("Bob", 1)]
moments = [Ara5233::Moment.new("19:00", "arrival"), Ara5233::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5233.tasks_done(tasks)}/#{tasks.size} (#{Ara5233.progress(Ara5233.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5233.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5233.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5233.budget_share(195.5, guests.size)}"
puts Ara5233.retrospective(moments, lang)
puts Ara5233.welcome("Allyson", lang)

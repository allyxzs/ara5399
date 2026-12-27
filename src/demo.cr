# Command-line demo for ARA 5399 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5399"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5399.summary(lang)
puts Ara5399.privacy_note(lang)
puts
puts "== Ideas =="
Ara5399::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5399.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5399.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5399.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5399::Task.new("venue", true), Ara5399::Task.new("cake")]
guests = [Ara5399::Guest.new("Ana", 1, true), Ara5399::Guest.new("Bob", 1)]
moments = [Ara5399::Moment.new("19:00", "arrival"), Ara5399::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5399.tasks_done(tasks)}/#{tasks.size} (#{Ara5399.progress(Ara5399.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5399.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5399.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5399.budget_share(195.5, guests.size)}"
puts Ara5399.retrospective(moments, lang)
puts Ara5399.welcome("Allyson", lang)

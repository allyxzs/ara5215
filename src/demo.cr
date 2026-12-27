# Command-line demo for ARA 5215 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5215"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5215.summary(lang)
puts Ara5215.privacy_note(lang)
puts
puts "== Ideas =="
Ara5215::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5215.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5215.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5215.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5215::Task.new("venue", true), Ara5215::Task.new("cake")]
guests = [Ara5215::Guest.new("Ana", 1, true), Ara5215::Guest.new("Bob", 1)]
moments = [Ara5215::Moment.new("19:00", "arrival"), Ara5215::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5215.tasks_done(tasks)}/#{tasks.size} (#{Ara5215.progress(Ara5215.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5215.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5215.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5215.budget_share(195.5, guests.size)}"
puts Ara5215.retrospective(moments, lang)
puts Ara5215.welcome("Allyson", lang)

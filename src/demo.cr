# Command-line demo for ARA 5523 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5523"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5523.summary(lang)
puts Ara5523.privacy_note(lang)
puts
puts "== Ideas =="
Ara5523::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5523.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5523.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5523.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5523::Task.new("venue", true), Ara5523::Task.new("cake")]
guests = [Ara5523::Guest.new("Ana", 1, true), Ara5523::Guest.new("Bob", 1)]
moments = [Ara5523::Moment.new("19:00", "arrival"), Ara5523::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5523.tasks_done(tasks)}/#{tasks.size} (#{Ara5523.progress(Ara5523.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5523.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5523.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5523.budget_share(195.5, guests.size)}"
puts Ara5523.retrospective(moments, lang)
puts Ara5523.welcome("Allyson", lang)

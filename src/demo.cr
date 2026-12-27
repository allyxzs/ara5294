# Command-line demo for ARA 5294 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5294"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5294.summary(lang)
puts Ara5294.privacy_note(lang)
puts
puts "== Ideas =="
Ara5294::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5294.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5294.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5294.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5294::Task.new("venue", true), Ara5294::Task.new("cake")]
guests = [Ara5294::Guest.new("Ana", 1, true), Ara5294::Guest.new("Bob", 1)]
moments = [Ara5294::Moment.new("19:00", "arrival"), Ara5294::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5294.tasks_done(tasks)}/#{tasks.size} (#{Ara5294.progress(Ara5294.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5294.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5294.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5294.budget_share(195.5, guests.size)}"
puts Ara5294.retrospective(moments, lang)
puts Ara5294.welcome("Allyson", lang)

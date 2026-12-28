# Command-line demo for ARA 5645 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5645"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5645.summary(lang)
puts Ara5645.privacy_note(lang)
puts
puts "== Ideas =="
Ara5645::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5645.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5645.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5645.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5645::Task.new("venue", true), Ara5645::Task.new("cake")]
guests = [Ara5645::Guest.new("Ana", 1, true), Ara5645::Guest.new("Bob", 1)]
moments = [Ara5645::Moment.new("19:00", "arrival"), Ara5645::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5645.tasks_done(tasks)}/#{tasks.size} (#{Ara5645.progress(Ara5645.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5645.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5645.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5645.budget_share(195.5, guests.size)}"
puts Ara5645.retrospective(moments, lang)
puts Ara5645.welcome("Allyson", lang)

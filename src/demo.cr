# Command-line demo for ARA 5525 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5525"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5525.summary(lang)
puts Ara5525.privacy_note(lang)
puts
puts "== Ideas =="
Ara5525::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5525.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5525.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5525.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5525::Task.new("venue", true), Ara5525::Task.new("cake")]
guests = [Ara5525::Guest.new("Ana", 1, true), Ara5525::Guest.new("Bob", 1)]
moments = [Ara5525::Moment.new("19:00", "arrival"), Ara5525::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5525.tasks_done(tasks)}/#{tasks.size} (#{Ara5525.progress(Ara5525.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5525.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5525.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5525.budget_share(195.5, guests.size)}"
puts Ara5525.retrospective(moments, lang)
puts Ara5525.welcome("Allyson", lang)

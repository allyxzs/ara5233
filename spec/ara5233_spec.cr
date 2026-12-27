require "spec"
require "../src/ara5233"

describe Ara5233 do
  it "identifies itself in three languages" do
    Ara5233.summary("en").should contain("ARA 5233")
    Ara5233.summary("pt").should contain("ARA 5233")
    Ara5233.summary("es").should contain("ARA 5233")
  end

  it "has ideas in EN, PT and ES" do
    Ara5233::IDEAS.size.should eq(4)
    Ara5233::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5233.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5233::Task.new("a", true), Ara5233::Task.new("b")]
    Ara5233.tasks_done(tasks).should eq(1)
    guests = [Ara5233::Guest.new("Ana", 1, true), Ara5233::Guest.new("Bob", 2)]
    Ara5233.confirmed_count(guests).should eq(1)
    Ara5233.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5233.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5233::Moment.new("20:00", "toast"), Ara5233::Moment.new("19:00", "arrival")]
    Ara5233.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5233.search_ideas("", "en").size.should eq(4)
    Ara5233.privacy_note("en").should contain("device")
    Ara5233.privacy_note("pt").should contain("aparelho")
    Ara5233.privacy_note("es").should contain("dispositivo")
  end
end

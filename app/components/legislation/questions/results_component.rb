class Legislation::Questions::ResultsComponent < ApplicationComponent
  attr_reader :question, :title_url
  delegate :number_to_stats_percentage, to: :helpers

  def initialize(question, title_url: nil)
    @question = question
    @title_url = title_url
  end

  def option_styles(option)
    "win" if most_voted_option?(option)
  end

  def most_voted_option?(option)
    max_answers.positive? && option.answers_count == max_answers
  end

  def percentage(option)
    return 0.0 if total_answers.zero?

    (option.answers_count.to_f / total_answers) * 100
  end

  def formatted_percentage(option)
    number_to_stats_percentage(percentage(option))
  end

  def total_answers
    question.answers_count.to_i
  end

  private

    def max_answers
      @max_answers ||= question.question_options.map(&:answers_count).max.to_i
    end
end

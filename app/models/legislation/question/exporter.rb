require "csv"

class Legislation::Question::Exporter
  attr_reader :records

  def initialize(questions)
    @records = questions
  end

  def to_csv
    CSV.generate(headers: true) do |csv|
      csv << headers

      records.includes(:question_options).each do |question|
        comments_count = question.comments.count

        if question.question_options.any?
          question.question_options.each_with_index do |option, index|
            csv << csv_values(question, comments_count, option, include_question: index.zero?)
          end
        else
          csv << csv_values(question, comments_count, nil, include_question: true)
        end
      end
    end
  end

  private

    def headers
      [
        I18n.t("admin.legislation.questions.table.title"),
        I18n.t("admin.legislation.questions.table.answers_count"),
        I18n.t("admin.legislation.questions.table.comments_count"),
        I18n.t("admin.legislation.questions.table.question_options"),
        "Option Answers Count"
      ]
    end

    def csv_values(question, comments_count, option, include_question:)
      question_values = if include_question
                          [question.title, question.answers_count, comments_count]
                        else
                          [nil, nil, nil]
                        end

      option_values = if option
                        [option.value, option.answers_count]
                      else
                        [nil, nil]
                      end

      question_values + option_values
    end
end

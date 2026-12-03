class Legislation::Question::CommentsExporter
  include CsvExporter

  attr_reader :records

  def initialize(questions)
    @records = questions
  end

  private

    def model_headers
      [
        I18n.t("admin.legislation.questions.table.title")
      ]
    end

    def record_csv_values(question)
      [
        question.title
      ]
    end
end

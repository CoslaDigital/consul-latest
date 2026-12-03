class Admin::Legislation::QuestionsController < Admin::Legislation::BaseController
  include Translatable

  load_and_authorize_resource :process, class: "Legislation::Process"
  load_and_authorize_resource :question, class: "Legislation::Question", through: :process

  def index
    @questions = @process.questions

    respond_to do |format|
      format.html
      format.csv do
        send_data generate_csv(@questions),
                  filename: "#{@process.title.parameterize}-questions-#{Date.today}.csv",
                  type: "text/csv; charset=utf-8"
      end
    end
  end

  def new
  end

  def create
    @question.author = current_user
    if @question.save
      notice = t("admin.legislation.questions.create.notice", link: question_path)
      redirect_to admin_legislation_process_questions_path, notice: notice
    else
      flash.now[:error] = t("admin.legislation.questions.create.error")
      render :new
    end
  end

  def update
    if @question.update(question_params)
      notice = t("admin.legislation.questions.update.notice", link: question_path)
      redirect_to edit_admin_legislation_process_question_path(@process, @question), notice: notice
    else
      flash.now[:error] = t("admin.legislation.questions.update.error")
      render :edit
    end
  end

  def destroy
    @question.destroy!
    notice = t("admin.legislation.questions.destroy.notice")
    redirect_to admin_legislation_process_questions_path, notice: notice
  end

  private

    def question_path
      legislation_process_question_path(@process, @question)
    end

    def question_params
      params.require(:legislation_question).permit(allowed_params)
    end

    def allowed_params
      [
        translation_params(::Legislation::Question),
        question_options_attributes: [:id, :_destroy,
                                      translation_params(::Legislation::QuestionOption)]
      ]
    end

    def generate_csv(questions)
      CSV.generate(headers: true) do |csv|
        csv << [
          t("admin.legislation.questions.table.title"),
          "Total Question Answers",
          "Total Question Comments",
          t("admin.legislation.questions.table.question_options"),
          "Option Answers Count"
        ]

        questions.includes(:question_options).each do |question|
          comments_count = question.comments.count

          if question.question_options.any?
            question.question_options.each_with_index do |option, index|
              csv << [
                index.zero? ? question.title : nil,
                index.zero? ? question.answers_count : nil,
                index.zero? ? comments_count : nil,
                option.value,
                option.answers_count
              ]
            end
          else
            csv << [
              question.title,
              question.answers_count,
              comments_count,
              nil,
              nil
            ]
          end
        end
      end
    end
end

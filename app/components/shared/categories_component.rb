class Shared::CategoriesComponent < ApplicationComponent
  attr_reader :taggable_type, :taggable_ids, :current_search, :url_method, :url_params

  def initialize(taggable_type:, current_search:, url_method:, url_params: {}, taggable_ids: nil)
    @taggable_type = taggable_type
    @taggable_ids = taggable_ids
    @current_search = current_search
    @url_method = url_method
    @url_params = url_params.compact
  end

  def render?
    categories.any?
  end

  def categories
    @categories ||= begin
                      scope = Tag.category.order(:name)
                                 .joins(:taggings)
                                 .where(taggings: { taggable_type: taggable_type })

                      scope = scope.where(taggings: { taggable_id: taggable_ids }) if taggable_ids.present?
                      scope.distinct
                    end
  end

  private

    def active?(category)
      current_search == category.name
    end

    def category_url(category_name)
      helpers.send(url_method, url_params.merge(search: category_name))
    end
end

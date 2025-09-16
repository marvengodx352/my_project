class Event < ApplicationRecord
  belongs_to :category
  def editable?
    date >= Date.today
  end
end
class Vacancy < ApplicationRecord
  belongs_to :company
  has_many :applicants

  validates :title, presence: true
  validates :location, presence: true
  validates :description, presence: true, lenght: { minimum: 3, maximum: 1000 }
  validates :requirements, presence: true
  validates :salary, presence: true
  validates :available, presence: true
end

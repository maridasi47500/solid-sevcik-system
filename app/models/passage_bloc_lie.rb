# app/models/passage_bloc_lie.rb
class PassageBlocLie < ApplicationRecord
  self.table_name = "passage_blocs_lies"

  belongs_to :passage, class_name: "OeuvrePassage", foreign_key: :passage_id
  belongs_to :bloc, class_name: "CatalogueBloc", foreign_key: :bloc_id

  validates :ordre, numericality: { only_integer: true, greater_than_or_equal_to: 1 }
  validates :bloc_id, uniqueness: { scope: :passage_id }
  
   attr_accessor :scansevcikbook
end

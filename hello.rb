rails g scaffold WorkCategory name:string
rails g scaffold Opus opus_id:string:uniq title:string work_category:references publication_status:string publication_year_start:integer publication_year_end:integer original_publisher:string notes:text
rails g scaffold Book opus:references book_number:integer title:string publication_year:integer publisher:string
rails g scaffold ItemsAndStudy opus:references book:references item_number:integer name:string technical_focus:string dedication:string
rails g scaffold TranscriptionsAndArrangement opus:references instrument:string arranger:string publication_year:integer publisher:string
rails db:migrate

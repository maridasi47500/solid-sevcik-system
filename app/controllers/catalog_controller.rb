require 'yaml'

class CatalogController < ApplicationController
  BEFORE_ACTION :load_catalog

  def index
    # Affiche la racine du catalogue
  end

  def navigate
    # Permet de cibler dynamiquement une section ou un exercice précis via des paramètres (ex: op, livre, etude)
    @path_params = params[:path] || []
    @current_data = find_node(@catalog, @path_params)
  end

  def update_node
    # 1. Localiser l'élément dans le YAML en fonction du chemin
    path = params[:path] # ex: ["Op. 6", "volume_2", "study_11"]
    node = find_node(@catalog, path)

    # 2. Mettre à jour les clés demandées
    node['time_signature'] = params[:time_signature] if params[:time_signature].present?
    node['key_signature'] = params[:key_signature] if params[:key_signature].present?

    # 3. Réécrire le fichier YAML proprement
    File.write(Rails.root.join('config', 'catalog.yml'), @catalog.to_yaml)

    # 4. Générer le fichier LilyPond automatiquement
    filename = generate_lilypond_file(node, path)

    redirect_to navigate_catalog_path(path: path), notice: "YAML mis à jour et fichier LilyPond généré : #{filename}"
  end

  private

  def load_catalog
    file_path = Rails.root.join('config', 'catalog.yml')
    @catalog = YAML.load_file(file_path) if File.exist?(file_path)
  end

  def find_node(data, keys)
    # Fonction récursive pour descendre dans le hash YAML selon les clés
    current = data
    keys.each do |key|
      current = current.is_a?(Hash) ? current[key] : current[key.to_i]
    end
    current
  end

  def generate_lilypond_file(node, path)
    # Convention de nommage aléatoire ou structurée
    unique_name = "sevick_#{path.join('_')}_#{SecureRandom.hex(4)}.ly"
    output_dir = Rails.root.join('public', 'lilypond_files')
    FileUtils.mkdir_p(output_dir)

    file_path = output_dir.join(unique_name)

    # Contenu LilyPond de base basé sur les données renseignées
    content = <<~LILYPOND
      \\version "2.24.0"
      \\header {
        title = "#{node['title'] || 'Exercice Ševčík'}"
      }
      \\score {
        \\new Staff \\relative c' {
          \\time #{node['time_signature'] || '4/4'}
          \\key #{node['key_signature'] || 'c \\major'}
          #{node['codelilypond'] || 'c4 d e f'}
        }
      }
    LILYPOND

    File.write(file_path, content)
    
    # Optionnel : Lancer Frescobaldi automatiquement sur le poste de développement (si Rails tourne en local)
    # system("frescobaldi #{file_path} &")

    unique_name
  end
end

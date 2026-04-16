class PatchNotesController < ApplicationController
  layout false # To match the ratings page style of being self-contained

  def index
    @patch_notes = PatchNote.includes(:patch_changes).order(release_date: :desc)
    
    # Respond to JSON if requested
    respond_to do |format|
      format.html
      format.json { render json: @patch_notes.to_json(include: :patch_changes) }
    end
  end
end

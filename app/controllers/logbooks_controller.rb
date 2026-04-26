class LogbooksController < ApplicationController
  def index
    today = Time.zone.today
    yesterday = today - 1.day

    @today_cups = Logbook.cups.where(created_at: today.all_day).sum(:amount)
    @yesterday_cups = Logbook.cups.where(created_at: yesterday.all_day).sum(:amount)
    @last_package_at = Logbook.packages.order(created_at: :desc).pick(:created_at)
  end

  def show
    @logbook = Logbook.find(params[:id])
  end

  def new
    @logbook = Logbook.new
    @package_definitions = EntryDefinition.active.packages.ordered
  end

  def create
    @logbook = Logbook.new(logbook_params)
    apply_entry_definition(@logbook)


    retroactive = params.dig(:logbook, :retroactive) == "1"
    opened_on = params.dig(:logbook, :opened_on)

    if retroactive && opened_on.present?
      begin
        opened_date = Date.iso8601(opened_on)
        if opened_date > Time.zone.today
          @logbook.errors.add(:base, "Datum darf nicht in der Zukunft liegen.")
        else
          timestamp = Time.zone.local(opened_date.year, opened_date.month, opened_date.day, 9, 0)
          @logbook.created_at = timestamp
          @logbook.updated_at = timestamp
        end
      rescue ArgumentError
        @logbook.errors.add(:base, "Datum ist ungueltig.")
      end
    end

    if @logbook.save
      if params[:quick_add] == "1"
        today = Time.zone.today
        @today_cups = Logbook.cups.where(created_at: today.all_day).sum(:amount)
      end
      respond_to do |format|
      if params[:quick_add] == "1"
        format.turbo_stream
        format.html { redirect_to root_path, notice: "Ein Kaffee hinzugefügt." }
      else
        format.html { redirect_to root_path, notice: "Eintrag erfolgreich erstellt." }
      end
    end
    else
      respond_to do |format|
        if params[:quick_add] == "1"
          format.turbo_stream { render "logbooks/create_error", status: :unprocessable_entity }
        else
          @package_definitions = EntryDefinition.active.packages.ordered
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end
  end

  private
  def logbook_params
    params.require(:logbook).permit(
      # :entry_kind,
      :entry_definition_id,
      :amount,
      # :package_size_grams,
      :opened_on,
      :retroactive
    )
  end

  def apply_entry_definition(logbook)
  definition = logbook.entry_definition || default_coffee_definition

  logbook.entry_definition = definition
  logbook.entry_kind = legacy_entry_kind(definition)
  logbook.package_size_grams = definition.package_size_grams
  end

  def default_coffee_definition
    EntryDefinition.active.cups.ordered.find_by!(name: "Coffee")
  end

  def legacy_entry_kind(definition)
    return "Plauen Gold Package" if definition.name == "Plauen Gold"
    return "Probe Package" if definition.name == "Probe Paket"

    "Coffee"
  end
end

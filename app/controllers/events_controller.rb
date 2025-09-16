class EventsController < ApplicationController
    def index
        @events= Event.all
        if params[:search].present?
          query = params[:search]
          @events = @events.where("name LIKE ? OR name = ?", "#{query}%", query)
        end
    end

    def create
      @event = current_user.events.new(event_params)
      if @event.save
        redirect_to dashboard_show_path,notice: "Event has sucesfully created"
      else 
        render :new
      end
    end
    def new
       @event = Event.new     
    end

    def show
    @event = Event.find(params[:id])
    cache_key = "weather_minsk"

    
    weather = Rails.cache.fetch(cache_key, expires_in: 10.minutes) do
      response = AmbeeService.weather(53.9, 27.5667)

      if response.code == 200 && response.parsed_response["data"]
        response.parsed_response["data"]
      else
        nil
      end
    end

    if weather
      @temperature = ((weather["temperature"] - 32) * 5.0 / 9.0).round(1) 
      @humidity    = weather["humidity"]
      @summary     = weather["summary"]
      @weather_error = nil
    else
      @weather_error = "Не удалось получить данные о погоде"
    end
  end


  


    def update 
    @event = Event.find(params[:id])
    @event.update(event_params)
    redirect_to event_path,notice: "Changes saved"
    end

    def edit
    @event = Event.find(params[:id])
    redirect_to events_path, alert: "Events in past cannot edit" unless @event.editable?
    end

    def destroy
        @event = Event.find(params[:id])
        @event.destroy
        redirect_to dashboard_show_path,notice: 'Event has sucessfully deleted'
    end




private
def event_params
params.require(:event).permit(:date, :name ,:description, :category_id)
    end
end

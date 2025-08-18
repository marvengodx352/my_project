class EventsController < ApplicationController
    def index
        @events= Event.all
    end

    def create
      @event = Event.new(event_params)
    end
    def new
       @event = Event.new     
    end

    def show
    
    end

    def update 
    @event.update
    end

    def edit

    end

    def destroy
        @event.destroy
    end




private
def event_params
params.require(:event).permit(:date, :name ,:description,:category)
    end
end

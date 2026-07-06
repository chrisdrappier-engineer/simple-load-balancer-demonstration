class StatusController < ActionController::API
  def show
    render plain: "served by #{worker_name} from #{hostname}"
  end

  def health
    render plain: "ok"
  end

  private

  def worker_name
    ENV.fetch("WORKER_NAME", "unknown-worker")
  end

  def hostname
    Socket.gethostname
  end
end

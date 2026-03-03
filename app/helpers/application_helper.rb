module ApplicationHelper
  def status_badge(status)
    css =
      case status
      when "todo"
        "badge bg-secondary"
      when "in_progress"
        "badge bg-primary"
      when "done"
        "badge bg-success"
      else
        "badge bg-light"
      end
    content_tag(:span, status.humanize, class: css)
  end

  def priority_badge(priority)
    css =
      case priority
      when "low"
        "badge bg-info"
      when "medium"
        "badge bg-warning"
      when "high"
        "badge bg-danger"
      else
        "badge bg-light"
      end
    content_tag(:span, priority.humanize, class: css)
  end
end

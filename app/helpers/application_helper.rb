module ApplicationHelper
    def status_badge_color(status)
  case status
  when 'ativo' then 'success'
  when 'vencido' then 'danger'
  when 'pendente' then 'warning'
  else 'secondary'
  end
end
end

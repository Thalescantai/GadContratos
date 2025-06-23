module ApplicationHelper
  include Pagy::Frontend

def format_date(date)
  date.strftime("%d/%m/%Y") if date.present?
end

def formatar_dinheiro(valor)
  number_to_currency(valor, unit: "R$", separator: ",", delimiter: ".")
end

def badge_status(status)
  case status
  when "ativo"
    content_tag(:span, "Ativo", class: "badge bg-success")
  when "inativo"
    content_tag(:span, "Inativo", class: "badge bg-danger")
  else
    content_tag(:span, status.titleize, class: "badge bg-secondary")
  end
end

def periodo_vigencia(contrato)
  "#{format_date(contrato.data_inicio)} a #{format_date(contrato.data_vencimento)}"
end
def format_cnpj(cnpj)
  return '-' if cnpj.blank?

  cnpj.gsub(/\D/, '').sub(/^(\d{2})(\d{3})(\d{3})(\d{4})(\d{2})$/, '\1.\2.\3/\4-\5')
end

end

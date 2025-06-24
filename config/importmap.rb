# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"
pin "jquery", to: "jquery.min.js", preload: true
pin "jquery_ujs", to: "jquery_ujs.js", preload: true
pin "@nathanvda/cocoon", to: "@nathanvda--cocoon.js" # @1.2.14
pin "imask", to: "https://ga.jspm.io/npm:imask@7.6.1/esm/index.js"
pin "chartkick", to: "https://ga.jspm.io/npm:chartkick@5.1.0/dist/chartkick.js"
pin "Chart.bundle", to: "https://ga.jspm.io/npm:chart.js@4.4.1/dist/chart.umd.js"


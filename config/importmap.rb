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
pin "@kurkle/color", to: "@kurkle--color.js" # @0.3.4

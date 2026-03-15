import app from "ags/gtk4/app"
import Bar from "./widget/Bar.js"

app.start({
    // css: ".style.css",

    main() {
        Bar(0)
    },
})

import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk } from "ags/gtk4"
import { execAsync } from "ags/process"
import { createPoll } from "ags/time"

const time = createPoll("", 1000, "date")

export default function Bar(gdkmonitor: Gdk.Monitor) {
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor

  return (
    <window
      visible
      name="bar"
      class="Bar"
      gdkmonitor={gdkmonitor}
      application={app}
    >
    	<box>
        {time}
        <MyButton />
      </box>
    </window>
  )
}

function MyButton() {
  return (  
    <button onClicked={(self) => console.log(self, "clicked")}>
      <label label={time} />
    </button>
  )
}

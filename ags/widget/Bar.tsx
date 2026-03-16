// imports
import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk} from "ags/gtk4"
import { createPoll } from "ags/time"
import { createState, createBinding } from "ags"
import Hyprland from "gi://AstalHyprland"

const hyprland = Hyprland.get_default()

for (const client of hyprland.get_clients()) {
    print(client.title)
}

function Time() {
    // create our external function calls, one every 60000ms
    // and one every 1000ms
      const date = createPoll("", 60000, "date '+%d-%m-%Y'")
      const time = createPoll("", 1000, "date '+%H:%M:%S'")
      return (
        // box object
        <box halign={Gtk.Align.Center} $type="center">
        <menubutton>
          <label label={time} />
        </menubutton>
        <menubutton>
          <label label={date} />
          <popover>
            <Gtk.Calendar />
          </popover>
        </menubutton>
        </box>
      )
}


function hyprWorkspaces() {

}



export default function Bar(gdkmonitor: Gdk.Monitor) {
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor
  // Battery percentage logic
  return (
    <window
      visible
      name="bar"
      class="Bar"
      gdkmonitor={gdkmonitor}
      exclusivity={Astal.Exclusivity.EXCLUSIVE}
      anchor={TOP | LEFT | RIGHT}
      application={app}>
      <centerbox cssName="centerbox">
        <Time/>
      </centerbox>
    </window>
  )
}

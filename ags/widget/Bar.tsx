// imports
import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk} from "ags/gtk4"
import { createPoll } from "ags/time"
import { createState, createBinding } from "ags"
import Hyprland from "gi://AstalHyprland"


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


function HyprWorkspaces() {
// add an event listener to check if a monitor is added or not
    const hyprland = Hyprland.get_default()
    
    const monitorsList = [];
    const monitors = app.get_monitors(); 
    console.log(monitors); 

    const monitor = hyprland.get_monitor(0)
    print(monitor.get_id())

    const workspaces = hyprland.get_workspaces();
    const workspacesList = []
    workspaces.forEach((workspace) => {
        workspacesList.push(workspace.name);
    });

    workspacesList.sort((a, b) => a - b);
    print("sorted workspaces", workspacesList)
    
        return (
            <box halign={Gtk.Align.Start} $type="start">
                {workspacesList.map((wksp) => (
                    <menubutton>
                    <label label={wksp} />
                    </menubutton>
                ))}
            </box>
        )
}



export default function Bar(gdkmonitor: Gdk.Monitor) {
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor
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
        <HyprWorkspaces />
      </centerbox>
    </window>
  )
}

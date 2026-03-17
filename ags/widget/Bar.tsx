// imports
import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk} from "ags/gtk4"
import { createPoll } from "ags/time"
import { createState, createBinding } from "ags"
import Hyprland from "gi://AstalHyprland"
import Battery from "gi://AstalBattery"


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
// add function to the buttons created, maybe change them into actual buttons instead of menubuttons idk
    const hyprland = Hyprland.get_default()
    
    // const monitorsList = [];
    // const monitors = app.get_monitors(); 
    // console.log(monitors); 
    //
    // const monitor = hyprland.get_monitor(0)
    // print(monitor.get_id())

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

function Batteryhek() {
    const battery = Battery.get_default()

    print(battery.charging)
    print(battery.state)
};

export default function Bar(gdkmonitor: Gdk.Monitor) {
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor
  Batteryhek()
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
